#!/usr/bin/env python3
"""The power-capped ("before") baseline of node 14 for the no-cap comparison campaign.

    PYTHONPATH=$PWD/src .venv/bin/python analysis/nocap/extract_baseline.py

Writes, next to this script:

* ``baseline_launches.csv`` -- one row per launch (and, for ``firstwindow``, per window group);
* ``baseline.csv``          -- one row per configuration: median, min and max over its launches;
* ``platform_october.json`` -- the October/November node state with the file each field came from;
* ``docs_crosscheck.csv``   -- every docs value checked against the re-derived one.

Everything is re-derived from ``data/raw`` and ``data/processed/measurements.csv`` with the repo's
own functions (``hwbench.uncore``, ``hwbench.report``, ``hwbench.bandwidth_search``).  Where a
repo function does not return a quantity (socket-1 and thermal columns of ``uncore.kernel_phase``,
per-socket controller bytes and core clock of the bandwidth search), the minimal code below adds it
on the *same* intervals/windows the repo function used and asserts that the shared quantities agree.
"""

from __future__ import annotations

import gzip
import json
import math
import re
import statistics as st
from pathlib import Path

import numpy as np
import pandas as pd

from hwbench import bandwidth_search, report, uncore
from hwbench.analysis import ROOT

OUT = Path(__file__).resolve().parent
RAW = ROOT / "data/raw"

E6 = "flat-streamgap_e6-20261019T212743Z"
E7C = "flat-streamgap_e7c-20261101T103151Z"
USTREAMS = "flat-ustreams-20261019T205225Z"
ULOADED = "flat-uloaded-20261019T211812Z"
UIDLE = "flat-uidle-20261031T200539Z"
UIDLE_PROBE = "flat-uidle-20261031T180522Z"
UDUAL = "flat-udual-20261031T182202Z"
SEARCH = "flat-bandwidth-search-20261101T112108Z"

QUANTITIES = [
    "kernel_gbs", "gops", "ctrl_gbs", "ctrl_tier_gbs", "ctrl_node_gbs", "ctrl_read_gbs", "ctrl_write_gbs",
    "uncore_ghz_s0", "uncore_ghz_s1", "core_ghz",
    "pkg_w_s0", "pkg_w_s1", "dram_w", "dram_w_s1", "node_rapl_w", "wall_w",
    "pcu_power_clip_pct", "pcu_power_clip_pct_s1", "pcu_thermal_clip_pct", "pkg_temp_c",
    "latency_ns", "lines_in_flight", "lines_per_core", "lines_per_core_nb06",
    "ctrl_gbs_per_uncore_ghz",
]
KEYS = ["block", "config", "tier", "kernel", "cores", "init"]


def upper_median(values):
    """The median ``uncore.kernel_phase`` uses (upper middle element), so the added columns match it."""

    values = sorted(v for v in values if v is not None)
    return values[len(values) // 2] if values else None


def fmed(series: pd.Series) -> float:
    series = pd.to_numeric(series, errors="coerce").dropna()
    return float(series.median()) if len(series) else math.nan


# ---------------------------------------------------------------- E6 / E7c: perf session per launch
def phase_extended(parsed: dict, tier: str, write_cap: float | None) -> dict:
    """``uncore.kernel_phase`` plus the columns it does not return, on the same intervals.

    The interval selection is copied from ``kernel_phase`` (socket 0, bound tier, floor 0.8, edges
    dropped); the shared columns are asserted equal to ``kernel_phase``'s own output.
    """

    base = uncore.kernel_phase(parsed, tier, write_cap=write_cap)
    if not base:
        return {}
    times = parsed["times"]
    counts = parsed["counts"]
    c0 = counts.get("0", {})
    cas = uncore.DDR_CAS_BYTES if tier == "ddr" else uncore.HBM_CAS_BYTES
    none = [None] * len(times)
    rows = []
    for j in range(1, len(times)):
        seconds = times[j] - times[j - 1]
        rd, wr = c0.get(f"{tier}_cas_rd", none)[j], c0.get(f"{tier}_cas_wr", none)[j]
        if rd is None or wr is None or seconds <= 0:
            continue
        rows.append(dict(j=j, seconds=seconds, read=rd * cas / seconds / 1e9, write=wr * cas / seconds / 1e9))
    top = max(r["read"] for r in rows)
    phase = [r for r in rows if r["read"] >= 0.8 * top and (write_cap is None or r["write"] <= write_cap * r["read"])][1:-1]

    def col(socket: str, name: str, j: int):
        return (counts.get(socket, {}).get(name) or none)[j]

    def rate(socket: str, name: str, scale: float = 1.0):
        return upper_median(col(socket, name, r["j"]) * scale / r["seconds"] for r in phase if col(socket, name, r["j"]) is not None)

    def frac(socket: str, name: str):
        return upper_median(col(socket, name, r["j"]) / col(socket, "pcu_clockticks", r["j"]) for r in phase
                            if col(socket, name, r["j"]) is not None and col(socket, "pcu_clockticks", r["j"]))

    def ctrl_all(socket: str, j: int):
        names = ("ddr_cas_rd", "ddr_cas_wr", "hbm_cas_rd", "hbm_cas_wr")
        values = [col(socket, n, j) for n in names]
        if None in values:
            return None
        return (values[0] + values[1]) * uncore.DDR_CAS_BYTES + (values[2] + values[3]) * uncore.HBM_CAS_BYTES

    out = dict(
        intervals=len(phase),
        ctrl_tier_gbs=base["ctrl_gbs"], ctrl_read_gbs=base["read_gbs"], ctrl_write_gbs=base["write_gbs"],
        ctrl_gbs=upper_median(ctrl_all("0", r["j"]) / r["seconds"] / 1e9 for r in phase if ctrl_all("0", r["j"]) is not None),
        ctrl_node_gbs=upper_median((ctrl_all("0", r["j"]) + ctrl_all("1", r["j"])) / r["seconds"] / 1e9 for r in phase
                                   if ctrl_all("0", r["j"]) is not None and ctrl_all("1", r["j"]) is not None),
        pkg_w_s0=base["pkg_w"], pkg_w_s1=rate("1", "energy_pkg_j"),
        dram_w=base["ram_w"], dram_w_s1=rate("1", "energy_ram_j"),
        uncore_ghz_s0=base["uncore_ghz"], uncore_ghz_s1=rate("1", "cha_clockticks", 1e-9),
        pcu_power_clip_pct=100 * base["power_limited"], pcu_power_clip_pct_s1=100 * frac("1", "pcu_power_limit_cycles"),
        pcu_thermal_clip_pct=100 * frac("0", "pcu_thermal_limit_cycles"),
    )
    # The shared columns, recomputed on the copied selection, must equal kernel_phase's.
    check = dict(pkg_w=rate("0", "energy_pkg_j"), uncore_ghz=rate("0", "cha_clockticks", 1e-9),
                 power_limited=frac("0", "pcu_power_limit_cycles"), intervals=len(phase))
    for key, value in check.items():
        assert math.isclose(value, base[key], rel_tol=1e-12), (key, value, base[key])
    n0 = upper_median((col("0", "energy_pkg_j", r["j"]) + col("0", "energy_ram_j", r["j"])
                       + col("1", "energy_pkg_j", r["j"]) + col("1", "energy_ram_j", r["j"])) / r["seconds"] for r in phase)
    out["node_rapl_w"] = n0
    return out


def streamgap_launches(campaign: str, pattern: str, write_cap) -> list[dict]:
    rows = []
    for path in sorted((RAW / "streamgap" / campaign / "records").glob(pattern)):
        text = path.read_text().strip()
        perf = path.with_name(path.stem + ".perf.csv.gz")
        if not text or not perf.exists():
            continue
        d = json.loads(text)
        parsed = uncore.parse(gzip.decompress(perf.read_bytes()).decode(), uncore.BASE_EVENTS, started=True)
        rate = [d["bytes_per_iter"] / 1e9 / t for t in d["times_s"]]
        tier = re.match(r"e\d+c?_(?:read_)?(hbm|ddr)_", d["label"]).group(1)
        ph = phase_extended(parsed, tier, write_cap)
        rows.append(dict(label=d["label"], tier=tier, record=d, source=str(path.relative_to(ROOT)),
                         kernel_gbs=st.median(rate[1:]), wrong=d.get("wrong"), **ph))
    return rows


def e6_rows() -> list[dict]:
    out = []
    for r in streamgap_launches(E6, "e6_*.json", 0.05):
        tier, init, rep = re.match(r"e6_read_(hbm|ddr)_(\w+)_r(\d+)$", r["label"]).groups()
        out.append(dict(block="e6", config=f"e6_read_{tier}_{init}", tier=tier, kernel="read", cores=56, init=init,
                        campaign_id=E6, launch=int(rep), source=r["source"], core_ghz_kind="not recorded",
                        **{k: v for k, v in r.items() if k in QUANTITIES or k in ("intervals", "wrong")}))
    # Check against the repo's own E6 table function.
    ref = report.data_pattern_counters(E6).set_index(["memory_target", "init", "repeat"])
    for row in out:
        x = ref.loc[(row["tier"], row["init"], row["launch"])]
        assert math.isclose(x.gbs, row["kernel_gbs"]) and math.isclose(x.ctrl_gbs, row["ctrl_tier_gbs"])
        assert math.isclose(x.uncore_ghz, row["uncore_ghz_s0"]) and math.isclose(x.pkg_w, row["pkg_w_s0"])
    return out


E7C_KERNEL = {"reads_1": ("copy", "Copy (1 read per write), 8 lines/iter, zmm, NT stores"),
              "reads_4": ("mix_r4", "4 reads per write, 8 lines/iter, zmm, NT stores"),
              "read_const": ("read", "read-only kernel (E6 kernel), constants"),
              "store_reg_u8": ("triad", "Triad 8 lines/iter, zmm, ordinary stores"),
              "width256_u8": ("triad", "Triad 8 lines/iter, ymm, NT stores"),
              "pad_67": ("triad", "Triad 8 lines/iter, zmm, NT, 67-line array stagger"),
              "data_varied_u8": ("triad", "Triad 8 lines/iter, zmm, NT, thesis (varied) data"),
              "ref_u8": ("triad", "Triad reference: 8 lines/iter (--unroll 8), zmm, NT stores, constants")}


def e7c_rows() -> list[dict]:
    out = []
    for r in streamgap_launches(E7C, "e7c_*.json", None):
        tier, name, rep = re.match(r"e7c_(hbm|ddr)_(.+)_r(\d+)$", r["label"]).groups()
        cores = int(name.split("_")[1]) if name.startswith("cores_") else 56
        kernel, note = E7C_KERNEL.get(name, ("triad", f"Triad 8 lines/iter, zmm, NT, constants, {cores} cores (OMP close)"))
        init = "varied" if "varied" in name else "const"
        out.append(dict(block="e7c", config=f"e7c_{tier}_{name}", tier=tier, kernel=kernel, cores=cores, init=init,
                        campaign_id=E7C, launch=int(rep), source=r["source"], core_ghz_kind="not recorded", notes=note,
                        **{k: v for k, v in r.items() if k in QUANTITIES or k in ("intervals", "wrong")}))
    return out


# ---------------------------------------------------------------- u* campaigns: measurements.csv
def _sample_frame(d: pd.DataFrame) -> pd.DataFrame:
    """Per-window columns in this file's names, from ``measurements.csv`` rows (``sample_fields`` columns)."""

    d = d.copy()
    e = d.elapsed_seconds
    tier_bytes = np.where(d.memory_target.eq("hbm"), d.ctrl_hbm_read_bytes + d.ctrl_hbm_write_bytes,
                          d.ctrl_ddr_read_bytes + d.ctrl_ddr_write_bytes)
    rd = np.where(d.memory_target.eq("hbm"), d.ctrl_hbm_read_bytes, d.ctrl_ddr_read_bytes)
    wr = np.where(d.memory_target.eq("hbm"), d.ctrl_hbm_write_bytes, d.ctrl_ddr_write_bytes)
    return pd.DataFrame(dict(
        iteration=d.iteration, kernel_gbs=d.bandwidth_gbs, gops=d.performance_gops,
        ctrl_gbs=d.ctrl_bytes_memory_socket / e / 1e9,
        ctrl_tier_gbs=tier_bytes / e / 1e9, ctrl_read_gbs=rd / e / 1e9, ctrl_write_gbs=wr / e / 1e9,
        ctrl_node_gbs=d.ctrl_bandwidth_gbs,
        uncore_ghz_s0=d.uncore_ghz_s0, uncore_ghz_s1=d.uncore_ghz_s1, core_ghz=d.ghz_effective,
        pkg_w_s0=d.pkg_power_w_s0, pkg_w_s1=d.pkg_power_w_s1, dram_w=d.ram_power_w_s0, dram_w_s1=d.ram_power_w_s1,
        node_rapl_w=d.node_power_w, wall_w=d.ipmi_sys_power_w,
        pcu_power_clip_pct=100 * d.pcu_power_limit_frac, pcu_power_clip_pct_s1=100 * d.pcu_power_limit_frac_s1,
        pcu_thermal_clip_pct=100 * d.pcu_thermal_limit_frac, pkg_temp_c=d.ts_pkg_temp_c,
        latency_ns=d.latency_ns, bzy_ghz_s0=d.ts_bzy_mhz_s0 / 1e3,
    ), index=d.index)


def _launch_medians(d: pd.DataFrame) -> dict:
    s = _sample_frame(d)
    out = {k: fmed(s[k]) for k in s.columns if k not in ("iteration",)}
    out["n_windows"] = len(d)
    out["window_s"] = fmed(d.elapsed_seconds)
    return out


def ustreams_rows(unc: pd.DataFrame) -> tuple[list[dict], list[dict]]:
    d = unc[unc.campaign_id.eq(USTREAMS)]
    out, fw = [], []
    for source, g in d.groupby("source_file"):
        notes = g.notes.iloc[0]
        tier = g.memory_target.iloc[0]
        threads = int(g.threads.iloc[0])
        m = _launch_medians(g)
        row = dict(block="ustreams", tier=tier, cores=threads, init="varied (hardware.cpp pattern)", campaign_id=USTREAMS,
                   launch=1, source=f"data/raw/{source}", core_ghz_kind="effective (cycles/(threads x elapsed))", **m)
        if notes in report.U1_STREAMS:
            kernel = report.U1_STREAMS[notes]
            row.update(config=f"{notes}_{tier}_t{threads}", kernel=kernel,
                       notes=f"hardware --kind {kernel}, 8 GiB, 5 x 1 s windows; medians over all 5 windows (report.power_table/controller_table convention)")
        elif notes.endswith("_control"):
            kernel = report.U1_STREAMS[notes.removesuffix("_control")]
            for k in QUANTITIES:
                if k not in ("kernel_gbs", "core_ghz"):
                    row[k] = math.nan
            row.update(config=f"{notes}_{tier}_t{threads}", kernel=kernel,
                       notes="56-core control without the perf session (uncounted)")
        elif notes == "u1_isa":
            bench, dtype = g.benchmark.iloc[0], g["dtype"].iloc[0]
            row.update(config=f"u1_isa_{bench}_{dtype}_t{threads}", kernel=f"{bench}/{dtype}", tier="registers",
                       init="", kernel_gbs=math.nan,
                       notes="ISA register peak, gops = Gop/s (performance_gops), 5 x 1 s windows")
            row["ctrl_gbs_per_uncore_ghz"] = math.nan
        else:
            continue
        out.append(row)
        # First counted window against window 2 and windows 3-5 (report.first_window_counters convention).
        if notes in report.U1_STREAMS and threads == 56:
            g = g.sort_values("iteration")
            s = _sample_frame(g)
            for part, sel in (("w1", s.iteration.eq(0)), ("w2", s.iteration.eq(1)), ("w3to5", s.iteration.ge(2))):
                vals = {k: fmed(s.loc[sel, k]) for k in s.columns if k != "iteration"}
                fw.append(dict(block="firstwindow", config=f"fw_{notes}_{tier}_t56_{part}", tier=tier,
                               kernel=report.U1_STREAMS[notes], cores=56, init="varied (hardware.cpp pattern)",
                               campaign_id=USTREAMS, launch=1, source=f"data/raw/{source}", n_windows=int(sel.sum()),
                               window_s=fmed(g.elapsed_seconds[sel.values]), core_ghz_kind="effective (cycles/(threads x elapsed))",
                               notes={"w1": "first 1 s window after the idle setup",
                                      "w2": "second window",
                                      "w3to5": "median of windows 3-5 ('rest' of report.first_window_counters)"}[part],
                               **vals))
    return out, fw


def uloaded_rows(unc: pd.DataFrame) -> list[dict]:
    d = unc[unc.campaign_id.eq(ULOADED)]
    out = []
    for tier in ("hbm", "ddr"):
        for n in (0, 1, 4, 14, 28, 55):
            chase = d[d.memory_target.eq(tier) & d.notes.eq("u_loaded_latency_idle" if n == 0 else f"u_loaded_latency_n{n}")]
            m = _launch_medians(chase)
            row = dict(block="uloaded", config=f"uloaded_{tier}_n{n}", tier=tier, kernel="chase+read", cores=n,
                       init="varied (hardware.cpp pattern)", campaign_id=ULOADED, launch=1,
                       source=f"data/raw/{chase.source_file.iloc[0]}", **m)
            row["chase_core_ghz"] = m["core_ghz"]
            if n:
                stream = d[d.memory_target.eq(tier) & d.notes.eq(f"u_loaded_stream_n{n}")]
                row["kernel_gbs"] = fmed(stream.bandwidth_gbs)
                row["core_ghz"] = fmed(stream.ghz_effective)
                row["core_ghz_kind"] = "effective clock of the streaming cores (cycles/(threads x elapsed))"
                row["source"] += ";data/raw/" + stream.source_file.iloc[0]
            else:
                row["kernel_gbs"] = math.nan
                row["core_ghz_kind"] = "effective clock of the chasing core"
            # Little's law, bytes = the bound tier's controllers (read+write, both sockets), as report.loaded_concurrency.
            row["lines_in_flight"] = row["ctrl_tier_gbs"] * row["latency_ns"] / report.CACHE_LINE_BYTES
            row["lines_per_core"] = row["lines_in_flight"] / n if n else math.nan
            row["lines_per_core_nb06"] = row["lines_in_flight"] / (n + 1) if n else math.nan
            row["stream_cores"] = n
            row["notes"] = (f"1-core 1 GiB pointer chase beside {n} cores reading 8 GiB of the same tier; 5 synchronized windows; "
                            "kernel_gbs = streaming cores' useful (modeled) bytes, ctrl_* and clocks from the chase record's perf session")
            out.append(row)
    # Check against report.loaded_concurrency.
    lc = report.loaded_concurrency(unc[unc.campaign_id.eq(ULOADED)]).set_index(["memory_target", "streaming_cores"])
    for row in out:
        x = lc.loc[(row["tier"], row["stream_cores"])]
        assert math.isclose(x.latency_ns, row["latency_ns"]) and math.isclose(x.tier_gbs, row["ctrl_tier_gbs"])
        assert math.isclose(x.lines_in_flight, row["lines_in_flight"])
    return out


def uidle_rows(unc: pd.DataFrame, probe: pd.DataFrame) -> list[dict]:
    out = []
    for campaign, frame, tag in ((UIDLE, unc, ""), (UIDLE_PROBE, probe, "_probe")):
        d = frame[frame.campaign_id.eq(campaign)]
        for source, g in d.groupby("source_file"):
            notes = g.notes.iloc[0]
            m = _launch_medians(g)
            idle = report.is_idle_note(g.notes).all()
            name = "idle" if idle else notes.removeprefix("u_idle_load_") + "_read_t14"
            launch = int(notes.rsplit("_r", 1)[1]) + 1 if re.search(r"_r\d+$", notes) else 1
            row = dict(block="uidle", config=f"uidle_{name}{tag}", tier="none" if idle else g.memory_target.iloc[0],
                       kernel="idle" if idle else "read", cores=0 if idle else int(g.threads.iloc[0]),
                       init="" if idle else "varied (hardware.cpp pattern)", campaign_id=campaign, launch=launch,
                       source=f"data/raw/{source}", **m)
            row["core_ghz"] = m["bzy_ghz_s0"] if idle else m["core_ghz"]
            row["core_ghz_kind"] = ("turbostat Bzy_MHz of CPU 0 (busy clock)" if idle
                                    else "effective (cycles/(threads x elapsed)); turbostat Bzy of CPU 0 in bzy_ghz_s0")
            row["notes"] = ("node at rest, 5 x 60 s windows, nothing running" if idle else "14-core 8 GiB read below the power limit, 5 x 30 s windows")
            if tag:
                row["notes"] += "; session-probe campaign (configs/analysis.json session_probe_campaigns), not in the repo's uncore selection"
            if idle:
                row["ctrl_gbs_per_uncore_ghz"] = math.nan
            out.append(row)
    return out


def udual_rows(unc: pd.DataFrame) -> list[dict]:
    d = unc[unc.campaign_id.eq(UDUAL) & unc.notes.str.match(r"u5_dual_read_(hbm|ddr)(_control)?$")]
    out = []
    for (notes, scope, socket), g in d.groupby(["notes", "socket_scope", d.socket.fillna(-1)]):
        tier = g.memory_target.iloc[0]
        m = _launch_medians(g)
        if scope == "dual":
            # Both sockets serve their own memory: controller bytes of both sockets.
            s0 = g.ctrl_bytes_s0 / g.elapsed_seconds / 1e9
            s1 = g.ctrl_bytes_s1 / g.elapsed_seconds / 1e9
            m["ctrl_gbs"] = fmed(s0 + s1)
            m["ctrl_gbs_s0"], m["ctrl_gbs_s1"] = fmed(s0), fmed(s1)
            config, cores, note = f"udual_read_{tier}_s01", 112, "two 56-core processes, one per socket on its own memory, synchronized 10 s windows; ctrl_gbs = both sockets"
        elif scope == "dual_component":
            config, cores = f"udual_read_{tier}_s01_component_s{int(socket)}", 56
            note = ("one socket's process inside the dual launch: useful bytes and its effective clock; ctrl_gbs = its own socket's "
                    "controllers and uncore_ghz_s* both sockets, from the dual session; power/clip columns are in the _s01 row")
            sess = d[d.notes.eq(notes) & d.socket_scope.eq("dual")]
            own = int(socket)
            m = dict(kernel_gbs=m["kernel_gbs"], core_ghz=m["core_ghz"], n_windows=m["n_windows"], window_s=m["window_s"],
                     ctrl_gbs=fmed(sess[f"ctrl_bytes_s{own}"] / sess.elapsed_seconds / 1e9),
                     uncore_ghz_s0=fmed(sess.uncore_ghz_s0), uncore_ghz_s1=fmed(sess.uncore_ghz_s1))
            m["ctrl_gbs_per_uncore_ghz"] = m["ctrl_gbs"] / m[f"uncore_ghz_s{own}"]
        else:
            config, cores, note = f"udual_read_{tier}_s0_control", 56, "socket 0 alone, same campaign (control)"
        row = dict(block="udual", config=config, tier=tier, kernel="read", cores=cores, init="varied (hardware.cpp pattern)",
                   campaign_id=UDUAL, launch=1, source=";".join(f"data/raw/{s}" for s in g.source_file.iloc[0].split(";")),
                   core_ghz_kind="effective (cycles/(threads x elapsed))", notes=note, **m)
        if g.ipmi_record_sys_power_w.notna().any():
            row["wall_w"] = fmed(g.ipmi_record_sys_power_w)
            row["notes"] += "; wall_w = BMC Sys Power over the record's whole span (ipmi_record_sys_power_w)"
        if scope == "dual":
            row["ctrl_gbs_per_uncore_ghz"] = math.nan
        out.append(row)
    return out


# ---------------------------------------------------------------- bandwidth search
SEARCH_CONFIGS = (
    [f"{s}_legacy_{t}" for s in ("s0", "s1", "s01") for t in ("hbm", "ddr")]
    + [f"{s}_split_h{h}" for s in ("s0", "s1", "s01") for h in ("56", "00")]
    + [f"{s}_hbm_cores{c}" for s in ("s0", "s1", "s01") for c in ("14", "28", "42", "48", "52")]
    + [f"{s}_ddr_cores{c}" for s in ("s0", "s1", "s01") for c in ("08", "14", "28")]
)


def search_extra(record: dict) -> dict:
    """Columns ``bandwidth_search.summarize_record`` does not keep, on the same windows (1..5) and samples."""

    res0 = record["results"][0]
    fields = [uncore.sample_fields(w, s["elapsed_seconds"], 0, None)
              for w, s in zip(uncore.windows(record["uncore"], res0), res0["samples"])][1:]
    els = [s["elapsed_seconds"] for s in res0["samples"]][1:]
    pick = lambda key: [f[key] for f in fields if f.get(key) is not None]  # noqa: E731
    out = dict(
        ctrl_gbs_s0=st.median(f["ctrl_bytes_s0"] / e / 1e9 for f, e in zip(fields, els) if f.get("ctrl_bytes_s0") is not None),
        ctrl_gbs_s1=st.median(f["ctrl_bytes_s1"] / e / 1e9 for f, e in zip(fields, els) if f.get("ctrl_bytes_s1") is not None),
        dram_w=st.median(pick("ram_power_w_s0")), dram_w_s1=st.median(pick("ram_power_w_s1")),
        pcu_thermal_clip_pct=100 * st.median(pick("pcu_thermal_limit_frac")),
    )
    hbm = [((f["ctrl_hbm_read_bytes"] + f["ctrl_hbm_write_bytes"]) / e / 1e9) for f, e in zip(fields, els) if "ctrl_hbm_read_bytes" in f]
    ddr = [((f["ctrl_ddr_read_bytes"] + f["ctrl_ddr_write_bytes"]) / e / 1e9) for f, e in zip(fields, els) if "ctrl_ddr_read_bytes" in f]
    out["ctrl_hbm_gbs"], out["ctrl_ddr_gbs"] = st.median(hbm), st.median(ddr)
    # Effective core clock over all participating threads (cycles / (threads x elapsed)), windows 1..5.
    ghz = []
    for i in range(1, len(res0["samples"])):
        cyc = sum(r["samples"][i].get("cycles") or 0 for r in record["results"])
        thr_s = sum(r["threads"] * r["samples"][i]["elapsed_seconds"] for r in record["results"])
        if cyc:
            ghz.append(cyc / thr_s / 1e9)
    out["core_ghz"] = st.median(ghz) if ghz else math.nan
    return out


def search_rows() -> list[dict]:
    rows, audit = bandwidth_search.load_study(ROOT)
    committed = pd.read_csv(ROOT / "data/processed/bandwidth_search/launches.csv")
    merged = rows.merge(committed[["name", "launch", "gbs"]], on=["name", "launch"], suffixes=("", "_committed"))
    assert len(merged) == len(rows) and np.allclose(merged.gbs, merged.gbs_committed, rtol=1e-9)
    out = []
    for r in rows[rows.name.isin(SEARCH_CONFIGS)].itertuples():
        record = json.loads((ROOT / r.source).read_text())
        extra = search_extra(record)
        sockets = r.socket_set
        tier = "hbm" if "hbm" in r.name or r.name.endswith("h56") else "ddr"
        cores = sum(len(m["cpus"]) for m in record["case"]["members"])
        if "," in sockets:
            ctrl = extra["ctrl_gbs_s0"] + extra["ctrl_gbs_s1"]
        else:
            ctrl = extra[f"ctrl_gbs_s{sockets}"]
        kernel = "read (legacy loop)" if "legacy" in r.name else "read (chunked loop)"
        row = dict(block="search", config=f"search_{r.name}", tier=tier, kernel=kernel, cores=cores, init="hardware.cpp pattern",
                   campaign_id=SEARCH, launch=int(r.launch), source=r.source,
                   kernel_gbs=r.gbs, ctrl_gbs=ctrl, ctrl_node_gbs=r.ctrl_bandwidth_gbs,
                   ctrl_tier_gbs=extra["ctrl_hbm_gbs"] if tier == "hbm" else extra["ctrl_ddr_gbs"],
                   uncore_ghz_s0=r.uncore_ghz_s0, uncore_ghz_s1=r.uncore_ghz_s1, core_ghz=extra["core_ghz"],
                   core_ghz_kind="effective (cycles/(threads x elapsed)), all participating threads",
                   pkg_w_s0=r.pkg_power_w_s0, pkg_w_s1=r.pkg_power_w_s1, dram_w=extra["dram_w"], dram_w_s1=extra["dram_w_s1"],
                   node_rapl_w=r.system_power_w,
                   pcu_power_clip_pct=100 * r.pcu_power_limit_frac_s0, pcu_power_clip_pct_s1=100 * r.pcu_power_limit_frac_s1,
                   pcu_thermal_clip_pct=extra["pcu_thermal_clip_pct"], ctrl_gbs_s0=extra["ctrl_gbs_s0"], ctrl_gbs_s1=extra["ctrl_gbs_s1"],
                   n_windows=int(r.windows), window_s=2.0, sockets=sockets,
                   notes=f"exclusive Slurm job 5621185, sockets {sockets}; 6 x 2 s windows, first discarded; "
                         "medians over windows 2-6 (bandwidth_search.summarize_record)")
        if "," in sockets:
            row["ctrl_gbs_per_uncore_ghz"] = math.nan
        else:
            u = r.uncore_ghz_s0 if sockets == "0" else r.uncore_ghz_s1
            row["ctrl_gbs_per_uncore_ghz"] = ctrl / u
            if sockets == "1":
                row["notes"] += "; socket 1 computes: its clip fraction is pcu_power_clip_pct_s1, thermal clip not recorded for s1"
        out.append(row)
    return out


# ---------------------------------------------------------------- assemble
def finish_launch_row(row: dict) -> dict:
    if "ctrl_gbs_per_uncore_ghz" not in row:
        # Memory socket's controllers over the memory socket's uncore clock (socket 0 for every single-socket case here).
        row["ctrl_gbs_per_uncore_ghz"] = (row.get("ctrl_gbs") or math.nan) / (row.get("uncore_ghz_s0") or math.nan)
    return row


def aggregate(launches: pd.DataFrame) -> pd.DataFrame:
    groups = []
    for key, g in launches.groupby(KEYS, dropna=False, sort=False):
        row = dict(zip(KEYS, key))
        row["n_launches"] = int(g.launch.nunique())
        for q in QUANTITIES:
            v = pd.to_numeric(g[q], errors="coerce").dropna() if q in g else pd.Series(dtype=float)
            row[q] = float(v.median()) if len(v) else math.nan
            row[f"{q}_min"] = float(v.min()) if len(v) else math.nan
            row[f"{q}_max"] = float(v.max()) if len(v) else math.nan
        row["core_ghz_kind"] = g.core_ghz_kind.iloc[0]
        row["n_windows_per_launch"] = fmed(g.n_windows) if "n_windows" in g else math.nan
        row["campaign_id"] = ";".join(sorted(g.campaign_id.unique()))
        row["notes"] = g.notes.dropna().iloc[0] if g.notes.notna().any() else ""
        if (g.get("wrong", pd.Series(dtype=float)).fillna(0) != 0).any():
            row["notes"] += "; VERIFICATION FAILURE in a launch"
        groups.append(row)
    return pd.DataFrame(groups)


# ---------------------------------------------------------------- docs cross-check
# (item, config, column, docs value, where the docs state it).  Values quoted by the caller and the
# docs tables; the derived value is the configuration median of baseline.csv.
DOCS = [
    ("HBM read harness, useful", "u1_read_hbm_t56", "kernel_gbs", 543, "FINAL_RESEARCH_SUMMARY.md:15, STREAMGAP.md:127/153"),
    ("HBM read harness, controller-counted", "u1_read_hbm_t56", "ctrl_gbs", 553, "FINAL_RESEARCH_SUMMARY.md:15, SCIENTIFIC_CLAIMS.md:8"),
    ("E6 HBM random, kernel", "e6_read_hbm_random", "kernel_gbs", 526, "STREAMGAP.md E6 table"),
    ("E6 HBM varied, kernel", "e6_read_hbm_varied", "kernel_gbs", 528, "STREAMGAP.md E6 table"),
    ("E6 HBM const, kernel", "e6_read_hbm_const", "kernel_gbs", 572, "STREAMGAP.md E6 table"),
    ("E6 HBM zero, kernel", "e6_read_hbm_zero", "kernel_gbs", 587, "STREAMGAP.md E6 table"),
    ("E6 HBM random, controller", "e6_read_hbm_random", "ctrl_tier_gbs", 531, "STREAMGAP.md E6 table"),
    ("E6 HBM varied, controller", "e6_read_hbm_varied", "ctrl_tier_gbs", 532, "STREAMGAP.md E6 table"),
    ("E6 HBM const, controller", "e6_read_hbm_const", "ctrl_tier_gbs", 579, "STREAMGAP.md E6 table"),
    ("E6 HBM zero, controller", "e6_read_hbm_zero", "ctrl_tier_gbs", 583, "STREAMGAP.md E6 table"),
    ("E6 HBM random, uncore", "e6_read_hbm_random", "uncore_ghz_s0", 1.53, "STREAMGAP.md E6 table"),
    ("E6 HBM varied, uncore", "e6_read_hbm_varied", "uncore_ghz_s0", 1.53, "STREAMGAP.md E6 table"),
    ("E6 HBM const, uncore", "e6_read_hbm_const", "uncore_ghz_s0", 1.64, "STREAMGAP.md E6 table"),
    ("E6 HBM zero, uncore", "e6_read_hbm_zero", "uncore_ghz_s0", 1.66, "STREAMGAP.md E6 table"),
    ("E6 HBM random, package", "e6_read_hbm_random", "pkg_w_s0", 352, "STREAMGAP.md E6 table (350-353 W)"),
    ("E6 HBM varied, package", "e6_read_hbm_varied", "pkg_w_s0", 353, "STREAMGAP.md E6 table"),
    ("E6 HBM const, package", "e6_read_hbm_const", "pkg_w_s0", 352, "STREAMGAP.md E6 table"),
    ("E6 HBM zero, package", "e6_read_hbm_zero", "pkg_w_s0", 350, "STREAMGAP.md E6 table"),
    ("E6 DDR varied, kernel", "e6_read_ddr_varied", "kernel_gbs", 261, "STREAMGAP.md E6 table (261.2-261.4)"),
    ("E6 DDR varied, uncore", "e6_read_ddr_varied", "uncore_ghz_s0", 2.0, "STREAMGAP.md E6 table (1.99-2.02)"),
    ("U1 DDR read 56c, kernel", "u1_read_ddr_t56", "kernel_gbs", 261, "FINAL_RESEARCH_SUMMARY.md:15 (262)"),
    ("U1 HBM read 14c, core clock", "u1_read_hbm_t14", "core_ghz", 2.57, "FINAL_RESEARCH_SUMMARY.md:16"),
    ("U1 HBM read 56c, core clock", "u1_read_hbm_t56", "core_ghz", 1.68, "FINAL_RESEARCH_SUMMARY.md:16"),
    ("U1 HBM read 14c, uncore", "u1_read_hbm_t14", "uncore_ghz_s0", 2.50, "FINAL_RESEARCH_SUMMARY.md:16"),
    ("U1 HBM read 56c, uncore", "u1_read_hbm_t56", "uncore_ghz_s0", 1.54, "FINAL_RESEARCH_SUMMARY.md:16"),
    ("U1 HBM read 56c, package", "u1_read_hbm_t56", "pkg_w_s0", 350, "FINAL_RESEARCH_SUMMARY.md:16"),
    ("First HBM read window, package", "fw_u1_read_hbm_t56_w1", "pkg_w_s0", 377, "FINAL_RESEARCH_SUMMARY.md:16"),
    ("E7c Triad ref (const), kernel", "e7c_hbm_ref_u8", "kernel_gbs", 641, "STREAMGAP.md E7c table"),
    ("E7c Copy, kernel", "e7c_hbm_reads_1", "kernel_gbs", 657, "STREAMGAP.md E7c table"),
    ("E7c Triad thesis data, kernel", "e7c_hbm_data_varied_u8", "kernel_gbs", 576, "STREAMGAP.md E7c table"),
    ("E7c Triad 4 reads, kernel", "e7c_hbm_reads_4", "kernel_gbs", 602, "STREAMGAP.md E7c table"),
    ("E7c ymm, kernel", "e7c_hbm_width256_u8", "kernel_gbs", 635, "STREAMGAP.md E7c table"),
    ("E7c ordinary stores, kernel", "e7c_hbm_store_reg_u8", "kernel_gbs", 637, "STREAMGAP.md E7c table"),
    ("E7c read const, kernel", "e7c_hbm_read_const", "kernel_gbs", 580, "STREAMGAP.md E7c table"),
    ("E7c Copy, ctrl", "e7c_hbm_reads_1", "ctrl_tier_gbs", 640, "STREAMGAP.md E7c table"),
    ("E7c Triad ref, ctrl", "e7c_hbm_ref_u8", "ctrl_tier_gbs", 621, "STREAMGAP.md E7c table"),
    ("E7c ordinary stores, ctrl", "e7c_hbm_store_reg_u8", "ctrl_tier_gbs", 590, "STREAMGAP.md E7c table"),
    ("E7c Triad ref, ctrl/GHz", "e7c_hbm_ref_u8", "ctrl_gbs_per_uncore_ghz", 370, "STREAMGAP.md E7c table"),
    ("E7c Copy, ctrl/GHz", "e7c_hbm_reads_1", "ctrl_gbs_per_uncore_ghz", 368, "STREAMGAP.md E7c table"),
    ("E7c 52 cores, ctrl/GHz", "e7c_hbm_cores_52", "ctrl_gbs_per_uncore_ghz", 349, "STREAMGAP.md E7c (349-376 at 52-56 cores)"),
    ("E7c pad 67 (max of 52-56c range), ctrl/GHz", "e7c_hbm_pad_67", "ctrl_gbs_per_uncore_ghz", 376, "STREAMGAP.md E7c (349-376)"),
    *[(f"E7c Triad {c} cores, kernel", f"e7c_hbm_cores_{c}", "kernel_gbs", v, "STREAMGAP.md E7c table")
      for c, v in ((28, 452), (36, 525), (42, 597), (48, 618), (52, 638))],
    *[(f"E7c Triad {c} cores, uncore", f"e7c_hbm_cores_{c}", "uncore_ghz_s0", v, "STREAMGAP.md E7c table")
      for c, v in ((28, 2.17), (36, 2.02), (42, 1.91), (48, 1.83), (52, 1.76))],
    *[(f"E7c Triad {c} cores, ctrl", f"e7c_hbm_cores_{c}", "ctrl_tier_gbs", v, "STREAMGAP.md E7c table")
      for c, v in ((28, 440), (36, 503), (42, 549), (48, 595), (52, 616))],
    ("E7c DDR 28 cores, ctrl", "e7c_ddr_cores_28", "ctrl_tier_gbs", 233, "STREAMGAP.md E7c DDR control"),
    ("E7c DDR ref, ctrl", "e7c_ddr_ref_u8", "ctrl_tier_gbs", 231, "STREAMGAP.md E7c DDR control"),
    ("E7c DDR 28 cores, uncore", "e7c_ddr_cores_28", "uncore_ghz_s0", 2.45, "STREAMGAP.md E7c DDR control"),
    ("E7c DDR ref, uncore", "e7c_ddr_ref_u8", "uncore_ghz_s0", 2.13, "STREAMGAP.md E7c DDR control"),
    ("E7c DDR 28 cores, clip %", "e7c_ddr_cores_28", "pcu_power_clip_pct", 17, "STREAMGAP.md E7c DDR control"),
    ("Loaded latency, 55 HBM streamers", "uloaded_hbm_n55", "latency_ns", 209, "SCIENTIFIC_CLAIMS.md:11"),
    ("Loaded latency rate, 55 HBM streamers", "uloaded_hbm_n55", "ctrl_tier_gbs", 549, "SCIENTIFIC_CLAIMS.md:11 / FINAL_RESEARCH_SUMMARY.md:17"),
    ("Outstanding lines per streaming core", "uloaded_hbm_n55", "lines_per_core", 33, "FINAL_RESEARCH_SUMMARY.md:17 (about 33)"),
    ("Loaded latency, 55 DDR streamers", "uloaded_ddr_n55", "latency_ns", 373, "SCIENTIFIC_CLAIMS.md:11"),
    ("Loaded latency rate, 55 DDR streamers", "uloaded_ddr_n55", "kernel_gbs", 262, "SCIENTIFIC_CLAIMS.md:11"),
    ("Two sockets HBM, counted read campaign", "udual_read_hbm_s01", "kernel_gbs", 1104, "BANDWIDTH_CONFIGURATION_STUDY.md:9"),
    ("Two sockets HBM, search legacy loop", "search_s01_legacy_hbm", "kernel_gbs", 1159, "BANDWIDTH_CONFIGURATION_STUDY.md:56"),
    ("Search s0 HBM legacy", "search_s0_legacy_hbm", "kernel_gbs", 572, "BANDWIDTH_CONFIGURATION_STUDY.md:56"),
    ("Search s1 HBM legacy", "search_s1_legacy_hbm", "kernel_gbs", 587, "BANDWIDTH_CONFIGURATION_STUDY.md:56"),
    ("Search two sockets HBM, package s0", "search_s01_legacy_hbm", "pkg_w_s0", 363, "BANDWIDTH_CONFIGURATION_STUDY.md:56 (362-363 W)"),
    ("Search two sockets HBM, package s1", "search_s01_legacy_hbm", "pkg_w_s1", 363, "BANDWIDTH_CONFIGURATION_STUDY.md:56 (362-363 W)"),
    ("One-socket HBM control in counted read campaign", "udual_read_hbm_s0_control", "kernel_gbs", 534, "BANDWIDTH_CONFIGURATION_STUDY.md:9"),
    ("Idle node RAPL", "uidle_idle", "node_rapl_w", 310, "06_COUNTERS.md node at rest"),
    ("Idle uncore s0", "uidle_idle", "uncore_ghz_s0", 0.8, "06_COUNTERS.md node at rest"),
    ("Idle uncore s1", "uidle_idle", "uncore_ghz_s1", 0.8, "06_COUNTERS.md node at rest"),
    ("Idle wall", "uidle_idle", "wall_w", 400, "06_COUNTERS.md node at rest"),
    ("Idle package s0", "uidle_idle", "pkg_w_s0", 136, "06_COUNTERS.md node at rest"),
    ("Idle package s1", "uidle_idle", "pkg_w_s1", 134, "06_COUNTERS.md node at rest"),
    ("Idle DRAM s0", "uidle_idle", "dram_w", 21, "06_COUNTERS.md node at rest"),
]


def crosscheck(base: pd.DataFrame, launches: pd.DataFrame) -> pd.DataFrame:
    b = base.set_index("config")
    rows = []
    for item, config, column, docs, where in DOCS:
        derived = float(b.loc[config, column])
        diff = 100 * (derived / docs - 1)
        rows.append(dict(item=item, config=config, column=column, docs_value=docs, derived=derived,
                         derived_min=float(b.loc[config, f"{column}_min"]), derived_max=float(b.loc[config, f"{column}_max"]),
                         diff_pct=diff, over_1pct=abs(diff) > 1, docs_source=where))
    # Ratios of the first counted HBM window over windows 3-5 (report.first_window_counters).
    w1, rest = b.loc["fw_u1_read_hbm_t56_w1"], b.loc["fw_u1_read_hbm_t56_w3to5"]
    for item, column, docs in (("First HBM window ctrl gain", "ctrl_gbs", 13), ("First HBM window uncore gain", "uncore_ghz_s0", 11)):
        derived = 100 * (w1[column] / rest[column] - 1)
        rows.append(dict(item=item + " (%)", config="fw_u1_read_hbm_t56_w1 / _w3to5", column=column, docs_value=docs,
                         derived=derived, derived_min=math.nan, derived_max=math.nan, diff_pct=derived - docs,
                         over_1pct=abs(derived - docs) > 1, docs_source="FINAL_RESEARCH_SUMMARY.md:16 (diff in points)"))
    return pd.DataFrame(rows)


# ---------------------------------------------------------------- the October node state
def platform_october() -> dict:
    """The node-state record of the capped campaigns, each field with the file it came from."""

    camps = {"ustreams": f"flat/{USTREAMS}", "uloaded": f"flat/{ULOADED}", "uidle": f"flat/{UIDLE}",
             "uidle_probe": f"flat/{UIDLE_PROBE}", "udual": f"flat/{UDUAL}"}
    plat = {k: json.loads((RAW / v / "system/platform.json").read_text()) for k, v in camps.items()}
    ref = plat["ustreams"]
    src = lambda k, f="system/platform.json": f"data/raw/{camps[k]}/{f}"  # noqa: E731
    same = lambda get: all(get(p) == get(ref) for p in plat.values())  # noqa: E731
    topo = json.loads((RAW / camps["ustreams"] / "system/topology.json").read_text())
    stopo = json.loads((RAW / "bandwidth_search" / SEARCH / "topology.json").read_text())
    e0 = (RAW / "streamgap/flat-streamgap-20261016T132035Z/system/node_state.txt").read_text()
    sysinfo = (RAW / camps["udual"] / "system/system.txt").read_text()
    site = (RAW / camps["udual"] / "system/site.txt").read_text()
    theory = (ROOT / "configs/theory.toml").read_text()
    grab = lambda pat, text: (re.search(pat, text, re.M).group(1).strip() if re.search(pat, text, re.M) else None)  # noqa: E731
    nodes = [dict(node=n["node"], tier=n["memory_tier"], socket=n["socket"], cpus=n["cpulist"] or None,
                  memory_gib=round(n["memory_gib"], 2), distances=n["distances"]) for n in topo["numa_nodes"]]
    proc, kp = ref["processor"], ref["kernel_policy"]
    uncore_lines = re.findall(r"uncore (package_\d+_die_\d+) min_khz (\d+) max_khz (\d+)", e0)
    minmax = grab(r"^cpufreq_min_max_khz (.+)$", e0)

    def field(value, source, note=None):
        out = dict(value=value, source=source)
        if note:
            out["note"] = note
        return out

    record = dict(
        description=("Node state of cresco8-hbm14 (Flat mode) during the power-capped baseline campaigns of 2026-10-16..2026-11-01, "
                     "for diffing against the reconfigured node. Each field gives its value and the committed file it was read from."),
        generated_by="analysis/nocap/extract_baseline.py",
        platform_flat_json=field(None, "data/processed/platform_flat.json",
                                 "Does not exist at commit 3865c21 (no file named platform_flat.json anywhere in the repo); "
                                 "the per-campaign system/platform.json files (hwbench.platform_record) are used instead."),
        campaigns_read=dict(**{k: f"data/raw/{v}/system" for k, v in camps.items()},
                            e6="data/raw/streamgap/" + E6 + "/system (perf_events.txt only)",
                            e7c="data/raw/streamgap/" + E7C + "/system (perf_events.txt only)",
                            e0_node_state="data/raw/streamgap/flat-streamgap-20261016T132035Z/system/node_state.txt",
                            bandwidth_search=f"data/raw/bandwidth_search/{SEARCH} (campaign.json, topology.json, build/build_metadata.json; no system/ dir)"),
        platform_json_consistent_across_u_campaigns=dict(
            processor=same(lambda p: p["processor"]), kernel_policy=same(lambda p: p["kernel_policy"]), os=same(lambda p: p["os"]),
            hmat_access=same(lambda p: p["hmat_access"])),
        hostname=field(ref["hostname"], src("ustreams"),
                       f"same in every campaign; bandwidth search topology.json: {stopo['hostname']}"),
        cpu_model=field(proc["model_name"], src("ustreams")),
        numa_nodes=field(nodes, f"data/raw/{camps['ustreams']}/system/topology.json",
                         "identical in bandwidth-search topology.json" if [n["distances"] for n in stopo["numa_nodes"]] == [n["distances"] for n in topo["numa_nodes"]] else "DIFFERS in bandwidth-search topology.json"),
        numa_distances=field({n["node"]: n["distances"] for n in topo["numa_nodes"]}, f"data/raw/{camps['ustreams']}/system/topology.json"),
        tier_per_socket=field({s["socket"]: dict(ddr_nodes=s["ddr_nodes"], hbm_nodes=s["hbm_nodes"], cpus=f"{s['logical_cpus'][0]}-{s['logical_cpus'][-1]}")
                               for s in topo["sockets"]}, f"data/raw/{camps['ustreams']}/system/topology.json"),
        hmat_access=field(ref["hmat_access"], src("ustreams"), "MB/s and ns as reported by the HMAT"),
        smt=field(dict(smt_active=proc["smt_active"], smt_control=proc["smt_control"], threads_per_core=topo["threads_per_core"]),
                  src("ustreams"), "SMT control 'on' but no siblings online (1 thread per core)"),
        scaling_driver=field(proc["scaling_driver"], src("ustreams")),
        scaling_governor=field(proc["scaling_governor"], src("ustreams"), "cpu0; E0 node_state.txt agrees"),
        scaling_min_max_khz=field(minmax, "data/raw/streamgap/flat-streamgap-20261016T132035Z/system/node_state.txt",
                                  "cpu0 scaling_min_freq/scaling_max_freq on 2026-10-16; not recorded by the u* campaigns"),
        cpuinfo_min_max_khz=field([proc["cpuinfo_min_khz"], proc["cpuinfo_max_khz"]], src("ustreams"),
                                  "acpi-cpufreq reports 1901000 kHz = base 1.9 GHz + 1 MHz turbo marker; effective clocks up to 2.59 GHz were measured"),
        frequency_boost=field(grab(r"^Frequency boost:\s+(.+)$", sysinfo), f"data/raw/{camps['udual']}/system/system.txt", "lscpu"),
        scaling_available_frequencies=field(None, None, "not recorded by any campaign"),
        intel_pstate=field("disabled via kernel cmdline (intel_pstate=disable); intel_pstate status/no_turbo files absent (null)",
                           src("ustreams"), f"intel_pstate_status={proc['intel_pstate_status']}, intel_pstate_no_turbo={proc['intel_pstate_no_turbo']}"),
        cpuidle_driver=field(proc["cpuidle_driver"], src("ustreams")),
        kernel_cmdline=field(kp["kernel_cmdline"], src("ustreams")),
        kernel_version=field(ref["os"]["kernel"], src("ustreams"), ref["os"]["pretty_name"]),
        microcode=field(proc["microcode"], src("ustreams")),
        uncore_frequency_limits_khz=field({p: dict(min=int(lo), max=int(hi), initial_min=None, initial_max=None) for p, lo, hi in uncore_lines},
                                          "data/raw/streamgap/flat-streamgap-20261016T132035Z/system/node_state.txt",
                                          "intel_uncore_frequency min/max on 2026-10-16; initial_min/max_freq_khz were not recorded for hbm14 "
                                          "(the Cache node hbm13 probe data/probes/uncore-cache-20261020/node.txt shows init_max=2500000). "
                                          "configs/theory.toml [power] states 0.8-2.5 GHz read on 2026-10-19."),
        power_limits=field(dict(pl1_w=350, pl1_window_s=0.999, pl2_w=420, pl2_window_s=0.0117,
                                in_theory_toml=bool(re.search(r"pl1_w = 350", theory))),
                           "configs/theory.toml [power]",
                           "Hand-entered: theory.toml says 'read on 2026-10-19 from /sys/class/powercap/intel-rapl:0' (socket 0 package only) but no "
                           "raw readback file for hbm14 is committed. The only raw powercap readbacks in the repo are for the Cache node hbm13 "
                           "(data/probes/uncore-cache-20261020/node.txt, uncore-cache-20261031/node.txt: constraint_0 350000000 uW / 999424 us, "
                           "constraint_1 420000000 uW / 11712 us). intel-rapl:1 (socket 1) never recorded. The bandwidth search (2026-11-01, "
                           "Slurm job 5621185) has no PL readback at all, and its package medians reach 363 W."),
        tdp_w=field(350, "configs/theory.toml [power] comment", "Intel ARK value quoted in a comment, not a node readback"),
        tjmax_c=field(None, None, "absent: no campaign or probe recorded TjMax / temperature targets"),
        package_temperature=field("turbostat PkgTmp of the computing package only (ts_pkg_temp_c) in uidle/udual/usmoke; BMC CPU temps not in ipmi.log",
                                  "measurements.csv ts_pkg_temp_c"),
        transparent_hugepage=field(dict(enabled=kp["transparent_hugepage"], defrag=kp["transparent_hugepage_defrag"]), src("ustreams"),
                                   "E0 node_state.txt: enabled [always], defrag [madvise]"),
        numa_balancing=field(kp["numa_balancing"], src("ustreams")),
        zone_reclaim_mode=field(kp["zone_reclaim_mode"], src("ustreams")),
        perf_event_paranoid=field(kp["perf_event_paranoid"], src("ustreams")),
        gcc_version=field(grab(r"^(gcc \(GCC\) .+)$", sysinfo), f"data/raw/{camps['udual']}/system/system.txt",
                          "same in E0 gcc_version.txt and bandwidth-search build_metadata.json"),
        perf_version=field(grab(r"^perf version (.+)$", sysinfo), f"data/raw/{camps['udual']}/system/system.txt"),
        turbostat_version=field("2023.11.07", "docs/06_COUNTERS.md (turbostat session)", "not in a raw file"),
        slurm_node=field(dict(boot_time=grab(r"BootTime=(\S+)", site), current_watts=grab(r"CurrentWatts=(\d+)", site),
                              ave_watts=grab(r"AveWatts=(\d+)", site)),
                         f"data/raw/{camps['udual']}/system/site.txt", "BootTime 2026-10-12T11:57:4x in every u* campaign"),
        os=field(ref["os"]["pretty_name"], src("ustreams")),
    )
    return record


def main() -> None:
    unc = report.load_uncore(mode="flat")
    probe = report.load_session_probe()
    probe = probe[probe.memory_mode.eq("flat")]
    us, fw = ustreams_rows(unc)
    launches = [*e6_rows(), *us, *e7c_rows(), *uloaded_rows(unc), *uidle_rows(unc, probe), *udual_rows(unc), *search_rows(), *fw]
    launches = pd.DataFrame([finish_launch_row(r) for r in launches])
    for column in ("notes", "core_ghz_kind"):
        launches[column] = launches[column].fillna("")
    lead = ["block", "config", "tier", "kernel", "cores", "init", "campaign_id", "launch", "n_windows", "window_s", "intervals"]
    rest = [c for c in launches.columns if c not in lead and c not in ("notes", "source")]
    launches = launches[lead + rest + ["notes", "source"]]
    launches.to_csv(OUT / "baseline_launches.csv", index=False, float_format="%.6g")
    base = aggregate(launches)
    cols = KEYS + ["n_launches"] + [c for q in QUANTITIES for c in (q, f"{q}_min", f"{q}_max")] + \
        ["core_ghz_kind", "n_windows_per_launch", "campaign_id", "notes"]
    base[cols].to_csv(OUT / "baseline.csv", index=False, float_format="%.6g")
    cc = crosscheck(base, launches)
    cc.to_csv(OUT / "docs_crosscheck.csv", index=False, float_format="%.6g")
    (OUT / "platform_october.json").write_text(json.dumps(platform_october(), indent=1, default=str) + "\n")
    print(f"{len(launches)} launch rows, {len(base)} configurations")
    with pd.option_context("display.width", 250, "display.max_rows", 200):
        print(cc.round(3).to_string())


if __name__ == "__main__":
    main()
