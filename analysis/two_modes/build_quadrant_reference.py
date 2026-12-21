#!/usr/bin/env python3
"""Quadrant reference values for the SNC4 launch list of the two-mode campaign.

Regenerates, deterministically and without touching any raw data or the cluster:

    analysis/two_modes/quadrant_reference.csv      one row per launchable SNC4 case (153 rows)
    analysis/two_modes/quadrant_node_states.csv    one row per Quadrant campaign the reference cites

Run from the repository root (any directory works):

    PYTHONPATH=src .venv/bin/python analysis/two_modes/build_quadrant_reference.py

Where the values come from.  Every number is recomputed from raw records with the repository's own loaders
wherever the repository has one:

* ``flat-bandwidth-search-20261101T112108Z`` (Slurm exclusive, 2 s shared windows, 3 launches):
  ``hwbench.bandwidth_search.load_study`` over ``data/raw/bandwidth_search``; cross-checked against
  ``data/processed/bandwidth_search/launches.csv``.
* E6, E7c, ``uloaded``, ``ustreams``, ``udual``, ``uidle``: the row builders of ``analysis/nocap/extract_baseline.py``
  (raw ``data/raw/streamgap`` and the counted ``data/raw/flat`` records); cross-checked against the committed
  ``analysis/nocap/baseline.csv``.
* The October thesis-selection and extended campaigns (``flat-thesis-*``, ``flat-bandwidth2-*``,
  ``flat-remotehbm-*``, ``flat-loadedlat-*``, ``flat-copy-*``, ``flat-usweep-*``, ``flat-uremote-*``) come from
  ``data/processed/measurements.csv`` (the repository's loader output of the raw records, steady and accepted
  windows only; the thesis selection of ``configs/analysis.json`` is applied through
  ``hwbench.analysis.select_measurements`` where a thesis campaign is cited).
* The 9 December ``nocap`` blocks are read from ``data/raw/nocap`` with the same reduction as
  ``analysis/nocap/e6_compare.py`` (kernel GB/s = bytes per iteration over the median iteration time).

Labels: every value is **measured** (a median of launch or window medians, never an interpolation).  Useful GB/s
(kernel bytes) are never mixed with controller (CAS) GB/s: ``quadrant_metric`` names which one a value is, and the
controller figure of the same cell, where one exists, is an extra column.
"""
from __future__ import annotations

import csv
import importlib.util
import json
import math
import re
import statistics as st
import sys
from pathlib import Path

import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT / "src")]

from hwbench import analysis, bandwidth_search, report, two_modes as tm  # noqa: E402
from hwbench.topology import discover  # noqa: E402

OUT = Path(__file__).resolve().parent
RAW = ROOT / "data/raw"
FIXTURES = ROOT / "tests/fixtures/topology"

# ----------------------------------------------------------------------------------------------- campaigns
SEARCH = "flat-bandwidth-search-20261101T112108Z"
THESIS = "flat-thesis-20261011T182357Z"
THESIS_SUP = "flat-thesis-20261011T183750Z"
BW2 = "flat-bandwidth2-20261011T230637Z"
REMOTEHBM = "flat-remotehbm-20261012T215047Z"
LOADEDLAT = "flat-loadedlat-20261016T124007Z"
COPYC = "flat-copy-20261015T201337Z"
USWEEP = "flat-usweep-20261020T210357Z"
UREMOTE = "flat-uremote-20261019T205814Z"
USTREAMS = "flat-ustreams-20261019T205225Z"
ULOADED = "flat-uloaded-20261019T211812Z"
UIDLE = "flat-uidle-20261031T200539Z"
UDUAL = "flat-udual-20261031T182202Z"
E6 = "flat-streamgap_e6-20261019T212743Z"
E7C = "flat-streamgap_e7c-20261101T103151Z"
NC_SMOKE = "flat-nocap_smoke-20261209T120159Z"
NC_E6 = "flat-nocap_e6-20261209T121515Z"
NC_PROBE = "flat-nocap_probe-20261209T111816Z"

#: Where a campaign's raw directory lives.
CAMPAIGN_DIR = {
    SEARCH: RAW / "bandwidth_search" / SEARCH, E6: RAW / "streamgap" / E6, E7C: RAW / "streamgap" / E7C,
    NC_SMOKE: RAW / "nocap" / NC_SMOKE, NC_E6: RAW / "nocap" / NC_E6, NC_PROBE: RAW / "nocap" / NC_PROBE,
}
for _c in (THESIS, THESIS_SUP, BW2, REMOTEHBM, LOADEDLAT, COPYC, USWEEP, UREMOTE, USTREAMS, ULOADED, UIDLE, UDUAL):
    CAMPAIGN_DIR[_c] = RAW / "flat" / _c

MEASUREMENTS = "data/processed/measurements.csv"
ANCHOR_BASE = "data/processed/bandwidth_search/launches.csv"


def rel(path: Path) -> str:
    return str(path.relative_to(ROOT))


def date_of(campaign: str) -> str:
    m = re.search(r"(\d{8})T(\d{6})Z$", campaign)
    return f"{m.group(1)[:4]}-{m.group(1)[4:6]}-{m.group(1)[6:]}" if m else ""


def num(value, digits: int = 2) -> str:
    if value is None or (isinstance(value, float) and math.isnan(value)):
        return ""
    return f"{float(value):.{digits}f}"


def ranges(cpus) -> str:
    return tm.cpu_ranges(sorted(cpus)) if cpus else ""


def contiguous_start(cpus: frozenset) -> int | None:
    s = sorted(cpus)
    return s[0] if s and s[-1] - s[0] + 1 == len(s) else None


# ----------------------------------------------------------------------------------------------- loading
def load_inputs() -> dict:
    """Everything read from the repository: measurements, baseline rows (recomputed), search launches."""

    spec = importlib.util.spec_from_file_location("extract_baseline", ROOT / "analysis/nocap/extract_baseline.py")
    eb = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(eb)

    m = analysis.load_measurements(ROOT / MEASUREMENTS)
    m = m[m.phase.eq("steady") & m.accepted & m.memory_mode.eq("flat")].copy()

    unc = report.load_uncore(mode="flat")
    probe = report.load_session_probe()
    probe = probe[probe.memory_mode.eq("flat")]
    us, fw = eb.ustreams_rows(unc)
    launches = [*eb.e6_rows(), *us, *eb.e7c_rows(), *eb.uloaded_rows(unc), *eb.uidle_rows(unc, probe),
                *eb.udual_rows(unc), *eb.search_rows(), *fw]
    frame = pd.DataFrame([eb.finish_launch_row(r) for r in launches])
    for column in ("notes", "core_ghz_kind"):
        frame[column] = frame[column].fillna("")
    base = eb.aggregate(frame).set_index("config")

    committed = pd.read_csv(ROOT / "analysis/nocap/baseline.csv").set_index("config")
    drift = []
    for config, row in base.iterrows():
        if config in committed.index:
            for col in ("kernel_gbs", "ctrl_gbs", "latency_ns", "uncore_ghz_s0", "pkg_w_s0"):
                a, b = row[col], committed.loc[config, col]
                if pd.notna(a) and pd.notna(b) and not math.isclose(a, b, rel_tol=2e-4, abs_tol=1e-3):
                    drift.append((config, col, a, b))
    if drift:
        raise SystemExit(f"recomputed baseline differs from analysis/nocap/baseline.csv: {drift[:5]}")

    study, _audit = bandwidth_search.load_study(ROOT)
    launches_csv = pd.read_csv(ROOT / ANCHOR_BASE)
    merged = study.merge(launches_csv[["name", "launch", "gbs"]], on=["name", "launch"], suffixes=("", "_c"))
    if len(merged) != len(study) or not np.allclose(merged.gbs, merged.gbs_c, rtol=1e-9):
        raise SystemExit("bandwidth_search.load_study disagrees with data/processed/bandwidth_search/launches.csv")
    return dict(m=m, base=base, study=study, eb=eb)


# ----------------------------------------------------------------------------------------------- cells
class Cell(dict):
    """One measured Quadrant configuration.  Keys used by the matcher are listed in ``make_cell``."""


def make_cell(**kw) -> Cell:
    base = dict(
        id="", campaign="", kernel="", tier="", locality="local", cpus=frozenset(), procs=1, ws_gib=8.0,
        pattern="default", window_s=1.0, window_desc="", sync=False, n_launches=1, n_windows=5,
        chunked=False, variant="hardware", launch_method="", node="cresco8-hbm14", metric="useful_GBs",
        value=math.nan, vmin=math.nan, vmax=math.nan, wlo=math.nan, whi=math.nan, ctrl=math.nan, unc=math.nan,
        pkg=math.nan, clip=math.nan, spread_kind="", source="", prio=9, label="measured", note="", same_socket=0,
        neighbours=frozenset(), dec=False)
    base.update(kw)
    c = Cell(base)
    c["date"] = date_of(c["campaign"])
    return c


def parse_cpus(text) -> frozenset:
    out = set()
    for part in str(text).replace(";", ",").split(","):
        part = part.strip()
        if not part or part == "nan":
            continue
        if "-" in part:
            a, b = part.split("-")
            out.update(range(int(a), int(b) + 1))
        else:
            out.add(int(part))
    return frozenset(out)


def meas_cell(inp, campaign, kernel, tier, threads, *, locality="local", socket=0, scope="single",
              benchmark=None, notes=None, metric="useful_GBs", prio=5, cell_id=None, extra=None) -> Cell | None:
    m = inp["m"]
    d = m[m.campaign_id.eq(campaign) & m.kernel.eq(kernel) & m.memory_target.eq(tier) & m.threads.eq(threads)
          & m.locality.eq(locality) & m.socket_scope.eq(scope)]
    if scope == "single":
        d = d[d.socket.eq(socket)]
    if benchmark:
        d = d[d.benchmark.eq(benchmark)]
    if notes:
        d = d[d.notes.eq(notes)]
    if d.empty:
        return None
    col = "latency_ns" if kernel == "latency" else "bandwidth_gbs"
    vals = d[col].astype(float)
    cpus = parse_cpus(d.cpu_bind.iloc[0])
    dual = scope == "dual"
    sec = float(d.elapsed_seconds.median())
    sync = bool(d.synchronized.iloc[0])
    cell = make_cell(
        id=cell_id or f"{campaign}:{kernel}:{tier}:{locality}:t{threads}:{scope}", campaign=campaign, kernel=kernel,
        tier=tier, locality=locality, cpus=cpus, procs=2 if dual else 1, ws_gib=float(d.working_set_gib.iloc[0]),
        pattern="default", window_s=round(sec), window_desc=f"{len(d)} x {sec:.1f} s " + ("shared" if sync else "unsynchronised"),
        sync=sync, n_launches=1, n_windows=len(d), launch_method=str(d.launch_method.iloc[0]),
        node=str(d.node.iloc[0]), metric=metric, value=float(vals.median()), vmin=float(vals.min()),
        vmax=float(vals.max()), wlo=float(vals.min()), whi=float(vals.max()),
        spread_kind="min-max of the steady windows of the single launch",
        source=f"{MEASUREMENTS} (campaign_id={campaign}, kernel={kernel}, memory_target={tier}, threads={threads}, "
               f"locality={locality}, socket_scope={scope}); raw {d.source_file.iloc[0]}",
        prio=prio, same_socket=socket)
    for col_name, key in (("ctrl_bytes_memory_socket", None),):
        pass
    if "uncore_ghz_s0" in d and d.uncore_ghz_s0.notna().any():
        cell["unc"] = float(d.uncore_ghz_s0.median())
        cell["pkg"] = float(d.pkg_power_w_s0.median())
        cell["clip"] = float(100 * d.pcu_power_limit_frac_s0.median())
        cell["ctrl"] = float((d.ctrl_bytes_memory_socket / d.elapsed_seconds / 1e9).median())
    if extra:
        cell.update(extra)
    return cell


def base_cell(inp, config, *, cpus, kernel, tier, locality="local", procs=1, ws_gib=8.0, pattern, window_s, window_desc,
              sync, chunked=False, variant="hardware", launch_method, spread_kind, prio, metric="useful_GBs",
              campaign=None, note="", neighbours=frozenset(), source_extra="") -> Cell | None:
    base = inp["base"]
    if config not in base.index:
        return None
    r = base.loc[config]
    col = "latency_ns" if metric == "latency_ns" else "kernel_gbs"
    s0 = r.get("pkg_w_s0")
    cell = make_cell(
        id=config, campaign=campaign or str(r.campaign_id).split(";")[0], kernel=kernel, tier=tier, locality=locality,
        cpus=frozenset(cpus), procs=procs, ws_gib=ws_gib, pattern=pattern, window_s=window_s,
        window_desc=window_desc, sync=sync, n_launches=int(r.n_launches), n_windows=int(r.n_windows_per_launch)
        if pd.notna(r.n_windows_per_launch) else 0, chunked=chunked, variant=variant,
        launch_method=launch_method, metric=metric, value=float(r[col]), vmin=float(r[col + "_min"]),
        vmax=float(r[col + "_max"]), wlo=float(r[col + "_min"]), whi=float(r[col + "_max"]),
        ctrl=float(r.ctrl_gbs) if pd.notna(r.ctrl_gbs) else math.nan,
        unc=float(r.uncore_ghz_s0) if pd.notna(r.uncore_ghz_s0) else math.nan,
        pkg=float(s0) if pd.notna(s0) else math.nan,
        clip=float(r.pcu_power_clip_pct) if pd.notna(r.pcu_power_clip_pct) else math.nan,
        spread_kind=spread_kind, prio=prio, note=note, neighbours=frozenset(neighbours),
        source=f"analysis/nocap/extract_baseline.py config {config} (recomputed from raw; committed copy analysis/nocap/baseline.csv)"
               + source_extra)
    return cell


def search_cell(inp, name, *, socket=0, kernel="read", tier="hbm", prio=1, locality="local") -> Cell | None:
    s = inp["study"]
    d = s[s.name.eq(name)]
    if d.empty:
        return None
    path = ROOT / d.source.iloc[0]
    record = json.loads(path.read_text())
    members = record["case"]["members"]
    cpus = frozenset(c for mem in members for c in mem["cpus"])
    gbs = d.gbs.astype(float)
    sk = "s0" if socket == 0 else ("s1" if socket == 1 else "s0")
    pkg_col = "pkg_power_w_s1" if socket == 1 else "pkg_power_w_s0"
    unc_col = "uncore_ghz_s1" if socket == 1 else "uncore_ghz_s0"
    clip_col = "pcu_power_limit_frac_s1" if socket == 1 else "pcu_power_limit_frac_s0"
    ws = float(d.working_set_gib.median())
    cell = make_cell(
        id=f"{SEARCH}:{name}", campaign=SEARCH, kernel=kernel, tier=tier, locality=locality, cpus=cpus,
        procs=len(members), ws_gib=ws, pattern="default", window_s=2,
        window_desc=f"{int(d.windows.iloc[0])} x 2 s shared (1 more discarded)", sync=True,
        n_launches=int(d.launch.nunique()), n_windows=int(d.windows.iloc[0]), chunked="legacy" not in name,
        launch_method="slurm_exclusive", value=float(gbs.median()), vmin=float(gbs.min()), vmax=float(gbs.max()),
        wlo=float(d.low.min()), whi=float(d.high.max()),
        ctrl=float(d.ctrl_bandwidth_gbs.median()), unc=float(d[unc_col].median()), pkg=float(d[pkg_col].median()),
        clip=float(100 * d[clip_col].median()),
        spread_kind="min-max of the 3 launch medians (window extremes in the notes)",
        source=f"bandwidth_search.load_study over data/raw/bandwidth_search/{SEARCH}/records/{name}_r1..r3.json "
               f"(= {ANCHOR_BASE})", prio=prio, same_socket=socket,
        note=f"window extremes over all launches {d.low.min():.1f}-{d.high.max():.1f} GB/s; controller figure is the node "
             "total (both sockets) from the same perf session")
    return cell


def dec_cells() -> list[Cell]:
    """9 December ``nocap`` blocks (Slurm exclusive, no cpufreq driver, C1-only idle, PL1 350 W still enforced)."""

    out = []
    # E6 replica: kernel GB/s = bytes per iteration over the median iteration time (analysis/nocap/e6_compare.py).
    for tier in ("hbm", "ddr"):
        for init in ("random", "varied", "const", "zero"):
            vals = []
            for r in (1, 2, 3):
                d = json.loads((RAW / "nocap" / NC_E6 / "records" / f"e6_read_{tier}_{init}_r{r}.json").read_text())
                vals.append(d["bytes_per_iter"] / st.median(d["times_s"]) / 1e9)
            out.append(make_cell(
                id=f"{NC_E6}:e6_read_{tier}_{init}", campaign=NC_E6, kernel="read", tier=tier, cpus=parse_cpus("0-55"),
                procs=1, ws_gib=8.0, pattern={"varied": "default"}.get(init, init), window_s=10,
                window_desc="600 (HBM) / 300 (DDR) iterations, about 10 s; median iteration after the first",
                sync=False, n_launches=3, n_windows=0, variant="stream_gap", launch_method="slurm_exclusive",
                value=st.median(vals), vmin=min(vals), vmax=max(vals), wlo=min(vals), whi=max(vals),
                spread_kind="min-max of the 3 launch medians", prio=3, dec=True,
                source=f"data/raw/nocap/{NC_E6}/records/e6_read_{tier}_{init}_r1..r3.json (as analysis/nocap/e6_compare.py)",
                note="docs/NODE14_NOCAP.md section 3"))
    d = json.loads((RAW / "nocap" / NC_SMOKE / "records" / "nocap_smoke_read_hbm_const.json").read_text())
    v = d["bytes_per_iter"] / st.median(d["times_s"]) / 1e9
    out.append(make_cell(
        id=f"{NC_SMOKE}:nocap_smoke_read_hbm_const", campaign=NC_SMOKE, kernel="read", tier="hbm", cpus=parse_cpus("0-55"),
        procs=1, pattern="const", window_s=14, variant="stream_gap", launch_method="slurm_exclusive", sync=False,
        window_desc="900 iterations; median iteration after the first", n_launches=1, n_windows=0, value=v, vmin=v, vmax=v,
        wlo=v, whi=v, spread_kind="single launch", prio=3, dec=True,
        source=f"data/raw/nocap/{NC_SMOKE}/records/nocap_smoke_read_hbm_const.json"))
    # 14-core reads on CPUs 0-13, 5 x 30 s windows (hardware.cpp read, legacy loop)
    for tier in ("hbm", "ddr"):
        p = RAW / "nocap" / NC_SMOKE / "records" / f"u_idle_load_{tier}-single-s0-read-{tier}-m0-t14-g8-n0-k1.json"
        rec = json.loads(p.read_text())
        samples = json.loads(rec["stdout"])["samples"]
        rates = [s["modeled_bytes"] / s["elapsed_seconds"] / 1e9 for s in samples]
        out.append(make_cell(
            id=f"{NC_SMOKE}:u_idle_load_{tier}", campaign=NC_SMOKE, kernel="read", tier=tier, cpus=parse_cpus("0-13"),
            procs=1, pattern="default", window_s=30, window_desc=f"{len(rates)} x 30 s unsynchronised", sync=False,
            n_launches=1, n_windows=len(rates), launch_method="slurm_exclusive", value=st.median(rates), vmin=min(rates),
            vmax=max(rates), wlo=min(rates), whi=max(rates), spread_kind="min-max of the 5 windows of the single launch",
            prio=3, dec=True, source=f"data/raw/nocap/{NC_SMOKE}/records/{p.name}"))
    return out


def build_cells(inp) -> list[Cell]:
    cells: list[Cell] = []

    def add(c):
        if c is not None:
            cells.append(c)

    m = inp["m"]
    # ---- bandwidth search (chunked read, 2 s shared windows, Slurm exclusive, 8 GiB, default pattern, 3 launches)
    for socket in (0, 1):
        s = f"s{socket}"
        for tier in ("hbm", "ddr"):
            counts = (14, 28, 42, 48, 52) if tier == "hbm" else (8, 14, 28)
            for n in counts:
                add(search_cell(inp, f"{s}_{tier}_cores{n:02d}", socket=socket, tier=tier))
            add(search_cell(inp, f"{s}_split_h{'56' if tier == 'hbm' else '00'}", socket=socket, tier=tier))
            add(search_cell(inp, f"{s}_legacy_{tier}", socket=socket, tier=tier, prio=2))
        add(search_cell(inp, f"{s}_remote_hbm", socket=socket, tier="hbm", locality="remote"))
        add(search_cell(inp, f"{s}_remote_ddr", socket=socket, tier="ddr", locality="remote"))
    for tier, name in (("hbm", "s01_split_h56"), ("ddr", "s01_split_h00")):
        add(search_cell(inp, name, socket=0, tier=tier, locality="local"))
        cells[-1]["id"] += " (both sockets)"
        cells[-1]["scope"] = "two_sockets"

    # ---- bandwidth2: legacy read, 1 s windows, SSH (October 11): core-count sweep on CPUs 0..k-1
    for tier in ("hbm", "ddr"):
        for k in (1, 2, 4, 8, 14, 28, 56):
            add(meas_cell(inp, BW2, "read", tier, k, prio=6))
    add(meas_cell(inp, BW2, "read", "hbm", 112, scope="dual", prio=6))
    add(meas_cell(inp, BW2, "read", "ddr", 112, scope="dual", prio=6))
    add(meas_cell(inp, BW2, "triad_nt", "hbm", 112, scope="dual", prio=7))
    # ---- remotehbm (Oct 12, SSH, 5 s windows): local and remote on CPUs 0..k-1
    for tier in ("hbm", "ddr"):
        for k in (1, 4, 14, 28, 56):
            add(meas_cell(inp, REMOTEHBM, "read", tier, k, prio=5))
        for k in (1, 4, 14, 28, 56):
            add(meas_cell(inp, REMOTEHBM, "read", tier, k, locality="remote", prio=5))
    # ---- uremote (Oct 19, SSH, 5 s windows)
    for tier in ("hbm", "ddr"):
        for k in (14, 28, 56):
            add(meas_cell(inp, UREMOTE, "read", tier, k, locality="remote", notes="u2_remote", prio=5))
            add(meas_cell(inp, UREMOTE, "read", tier, k, notes="u2_local", prio=5))
    # ---- thesis Triad (hardware.cpp triad, unchunked): 1 s windows for 1..14 cores, 5 s synchronised windows from the
    # supersede campaign for 28 and 56 cores (configs/analysis.json: it replaces exactly the configurations it measured)
    for tier in ("hbm", "ddr"):
        for k in (1, 2, 4, 8, 14):
            add(meas_cell(inp, THESIS, "triad", tier, k, prio=4))
        for k in (28, 56):
            add(meas_cell(inp, THESIS_SUP, "triad", tier, k, prio=4))
            add(meas_cell(inp, THESIS, "triad", tier, k, prio=6)) if k == 28 else None
        add(meas_cell(inp, THESIS_SUP, "triad", tier, 56, socket=1, prio=4))
        add(meas_cell(inp, THESIS_SUP, "triad", tier, 112, scope="dual", prio=4))
        add(meas_cell(inp, THESIS, "triad", tier, 112, scope="dual", prio=6))
        # idle latency (1 core, CPU 0, 1 GiB ring)
        add(meas_cell(inp, THESIS, "latency", tier, 1, benchmark="pointer_chase", metric="latency_ns", prio=4))
        add(meas_cell(inp, THESIS, "latency", tier, 1, locality="remote", benchmark="pointer_chase", metric="latency_ns",
                      prio=4))
        add(meas_cell(inp, LOADEDLAT, "latency", tier, 1, benchmark="pointer_chase", metric="latency_ns", prio=5,
                      scope="single"))
    # ---- flat-copy (Oct 15, SSH): 56-core Copy, ordinary stores and NT; usweep (Oct 20) repeats it with counters
    for tier in ("hbm", "ddr"):
        add(meas_cell(inp, COPYC, "copy", tier, 56, prio=5))
        add(meas_cell(inp, USWEEP, "copy", tier, 56, prio=5))
    # ---- ustreams (Oct 19, SSH, 1 s windows, counters): read/triad/copy_nt
    kinds = {"read": "read", "triad": "triad"}
    for tier in ("hbm", "ddr"):
        for k in (1, 14, 28, 56):
            for kernel, cfg in (("read", "u1_read"), ("triad", "u1_triad")):
                add(base_cell(inp, f"{cfg}_{tier}_t{k}", cpus=range(k), kernel=kernel, tier=tier, pattern="default",
                              window_s=1, window_desc="5 x 1 s unsynchronised", sync=False, launch_method="ssh",
                              spread_kind="min-max of the 5 windows of the single launch", prio=6))

    # ---- loaded latency (uloaded, Oct 19, SSH): chase on CPU 0 beside n streaming cores on CPUs 1..n
    for tier in ("hbm", "ddr"):
        for n in (0, 1, 4, 14, 28, 55):
            add(base_cell(inp, f"uloaded_{tier}_n{n}", cpus=[0], kernel="latency", tier=tier, ws_gib=1.0, pattern="n/a",
                          window_s=1 if n == 0 else 5, window_desc=f"5 x {1 if n == 0 else 5} s synchronised", sync=True,
                          launch_method="ssh", metric="latency_ns", spread_kind="single launch (5 windows medians)",
                          prio=4, neighbours=range(1, n + 1),
                          note="neighbours stream 8 GiB of the same tier on CPUs 1..n",
                          source_extra=""))
    # ---- E6 / E7c (stream_gap harness): data-pattern and reduced-core Triad references
    for tier in ("hbm", "ddr"):
        for init in ("random", "varied", "const", "zero"):
            add(base_cell(inp, f"e6_read_{tier}_{init}", cpus=range(56), kernel="read", tier=tier,
                          pattern={"varied": "default"}.get(init, init), window_s=10,
                          window_desc="600 (HBM) / 300 (DDR) iterations, about 10 s; median iteration after the first",
                          sync=False, variant="stream_gap", launch_method="ssh",
                          spread_kind="min-max of the 3 launch medians", prio=4))
    for k in (28, 36, 42, 48, 52):
        add(base_cell(inp, f"e7c_hbm_cores_{k}", cpus=range(k), kernel="triad", tier="hbm", pattern="const", window_s=5,
                      window_desc="300 iterations (about 5 s), median iteration after the first; 8-line non-temporal Triad",
                      sync=False, variant="stream_gap", launch_method="ssh", spread_kind="min-max of the 3 launch medians",
                      prio=8))
    add(base_cell(inp, "e7c_hbm_ref_u8", cpus=range(56), kernel="triad", tier="hbm", pattern="const", window_s=5,
                  window_desc="300 iterations (about 5 s), median iteration after the first; 8-line non-temporal Triad",
                  sync=False, variant="stream_gap", launch_method="ssh", spread_kind="min-max of the 3 launch medians",
                  prio=8))
    add(base_cell(inp, "e7c_hbm_data_varied_u8", cpus=range(56), kernel="triad", tier="hbm", pattern="default",
                  window_s=5, window_desc="300 iterations, 8-line NT Triad, thesis (varied) data", sync=False,
                  variant="stream_gap", launch_method="ssh", spread_kind="min-max of the 3 launch medians", prio=8))
    add(base_cell(inp, "e7c_hbm_read_const", cpus=range(56), kernel="read", tier="hbm", pattern="const", window_s=5,
                  window_desc="300 iterations, read-only kernel, constants", sync=False, variant="stream_gap",
                  launch_method="ssh", spread_kind="min-max of the 3 launch medians", prio=4))
    add(base_cell(inp, "e7c_hbm_reads_1", cpus=range(56), kernel="copy", tier="hbm", pattern="const", window_s=5,
                  window_desc="300 iterations, 1 read per write, NT stores", sync=False, variant="stream_gap",
                  launch_method="ssh", spread_kind="min-max of the 3 launch medians", prio=8))
    # ---- udual (Oct 31, SSH, 10 s windows): two sockets, two processes
    for tier in ("hbm", "ddr"):
        add(base_cell(inp, f"udual_read_{tier}_s01", cpus=range(112), kernel="read", tier=tier, procs=2, ws_gib=16.0,
                      pattern="default", window_s=10, window_desc="5 x 10 s synchronised", sync=True, launch_method="ssh",
                      spread_kind="single launch", prio=6))
        cells[-1]["scope"] = "two_sockets"
        add(base_cell(inp, f"udual_read_{tier}_s0_control", cpus=range(56), kernel="read", tier=tier, pattern="default",
                      window_s=10, window_desc="5 x 10 s unsynchronised", sync=False, launch_method="ssh",
                      spread_kind="min-max of the 5 windows (single launch)", prio=6))
    # ---- 9 December (no cpufreq driver, C1-only idle, Slurm exclusive)
    cells.extend(dec_cells())
    return [c for c in cells if c is not None]


# ----------------------------------------------------------------------------------------------- SNC4 cases
def snc4_cases() -> list[dict]:
    topo = discover(FIXTURES / "snc4" / "node", FIXTURES / "snc4" / "cpu")
    out = []
    for c in tm.cases(topo):
        if not tm.launchable(c):
            continue
        members = c["members"]
        stream = [mm for mm in members if mm["kind"] != "latency"]
        chase = [mm for mm in members if mm["kind"] == "latency"]
        kinds = sorted({mm["kind"] for mm in members})
        roles = sorted({mm["mem_role"] for mm in members})
        tiers = sorted({"hbm" if "hbm" in mm["mem_role"] else "ddr" for mm in members})
        spec = dict(
            name=c["name"], question=c["question"], block=c["block"], pattern=c["pattern"], scope=c["scope"],
            domains_active=c["domains_active"], cores_per_domain=c["cores_per_domain"], total_cores=c["total_cores"],
            layout=c["layout"], members=members, kinds=kinds, roles=roles, tiers=tiers,
            kind="latency" if chase else kinds[0], tier="+".join(tiers),
            policy="+".join(sorted({mm["policy"] for mm in members})), thp="+".join(sorted({mm["thp"] for mm in members})),
            cpus=ranges({cpu for mm in members for cpu in mm["cpus"]}) if False else
            ";".join(tm.cpu_ranges(mm["cpus"]) for mm in members),
            stream_cpus=frozenset(cpu for mm in stream for cpu in mm["cpus"]),
            chase_cpus=frozenset(cpu for mm in chase for cpu in mm["cpus"]),
            procs=len(stream), bytes_gib=sum(mm["bytes"] for mm in stream) / 2**30,
            chase_gib=sum(mm["bytes"] for mm in chase) / 2**30, note=c["note"] or "", event_set=c["event_set"],
            counterpart=c["counterpart"], nodes=";".join(",".join(map(str, mm["nodes"])) for mm in members),
        )
        out.append(spec)
    return out


# ----------------------------------------------------------------------------------------------- matching
DIFF_TEXT = {
    "cpu_layout": "CPU ids/layout: SNC4 {case_cpus} vs Quadrant {cell_cpus} (same number of cores)",
    "core_count": "core count: SNC4 {case_n} vs Quadrant {cell_n}",
    "process_structure": "process structure: SNC4 {case_p} process(es) (one per 14-core block) vs Quadrant {cell_p}",
    "working_set": "working-set size: SNC4 {case_ws:g} GiB vs Quadrant {cell_ws:g} GiB",
    "pattern": "data pattern: SNC4 {case_pat} vs Quadrant {cell_pat}",
    "window_length": "window length: SNC4 5 x 2 s shared windows vs Quadrant {cell_win}",
    "unchunked_loop": "read/Triad loop: SNC4 4 MiB chunked kernel vs Quadrant unchunked (legacy) kernel",
    "kernel_variant": "KERNEL VARIANT (not the same binary loop): Quadrant value from benchmarks/streamgap/stream_gap.c "
                      "(8-line non-temporal stores for Triad/Copy) vs SNC4 hardware.cpp",
    "placement": "placement semantics: {text}",
    "thp": "THP: {text}",
    "neighbours": "streaming neighbours: SNC4 {case_n} vs Quadrant {cell_n} on CPUs {cell_cpus}",
    "neighbour_ws": "neighbour working set: SNC4 2 GiB vs Quadrant 8 GiB",
}
PATTERN_NAME = {"default": "default (arithmetic 1+(i%17)e-3 / 2-(i%13)e-3, the thesis pattern)", "random": "random",
                "const": "constants", "zero": "zeros", "n/a": "n/a"}


def tolerance(total: int) -> int:
    return 2 if total >= 40 else 1


def compare(case: dict, cell: Cell, *, forced_placement: str | None = None, thp_text: str | None = None) -> list[str] | None:
    """Return the list of difference codes between a SNC4 case and a Quadrant cell, or None when not comparable."""

    diffs: list[str] = []
    if case["kind"] == "latency":
        if cell["kernel"] != "latency" or cell["tier"] != case["tier"] or case["chase_cpus"] != cell["cpus"]:
            return None
        a, b = case["stream_cpus"], cell["neighbours"]
        if a != b:
            sa, sb = contiguous_start(a), contiguous_start(b)
            if not a or not b or sa != sb or abs(len(a) - len(b)) > 1:
                return None
            diffs.append("neighbours")
        if b:
            diffs.append("neighbour_ws")
        if abs(case["chase_gib"] - cell["ws_gib"]) > 0.05 * cell["ws_gib"]:
            diffs.append("working_set")
        if cell["window_s"] != 2:
            diffs.append("window_length")
        if forced_placement:
            diffs.append("placement")
        return diffs
    if cell["kernel"] != case["kind"] or cell["tier"] != case["tier"]:
        return None
    cc, kc = case["stream_cpus"], cell["cpus"]
    if cc != kc:
        if len(cc) == len(kc):
            diffs.append("cpu_layout")
        else:
            tol = tolerance(len(cc))
            if abs(len(cc) - len(kc)) > tol or contiguous_start(cc) is None or contiguous_start(kc) is None \
                    or contiguous_start(cc) != contiguous_start(kc):
                return None
            diffs.append("core_count")
    if case["procs"] != cell["procs"]:
        diffs.append("process_structure")
    if cell["ws_gib"] > 0 and abs(case["bytes_gib"] - cell["ws_gib"]) > 0.05 * cell["ws_gib"]:
        diffs.append("working_set")
    if cell["pattern"] != case["pattern"]:
        if case["pattern"] in ("const", "zero"):
            return None  # a data-pattern control is only comparable with the same pattern
        diffs.append("pattern")
    if cell["window_s"] != 2:
        diffs.append("window_length")
    if cell["variant"] != "hardware":
        diffs.append("kernel_variant")
    if not cell["chunked"] and cell["variant"] == "hardware":
        diffs.append("unchunked_loop")
    if forced_placement:
        diffs.append("placement")
    if thp_text:
        diffs.append("thp")
    return diffs


def describe(case: dict, cell: Cell, diffs: list[str], *, placement: str = "", thp: str = "") -> str:
    parts = []
    for d in diffs:
        text = DIFF_TEXT[d]
        parts.append(text.format(
            case_cpus=case["cpus"], cell_cpus=ranges(cell["cpus"] if d != "neighbours" else cell["neighbours"]),
            case_n=len(case["stream_cpus"]), cell_n=len(cell["cpus"] if d != "neighbours" else cell["neighbours"]),
            case_p=case["procs"], cell_p=cell["procs"], case_ws=case["bytes_gib"], cell_ws=cell["ws_gib"],
            case_pat=case["pattern"], cell_pat=PATTERN_NAME.get(cell["pattern"], cell["pattern"]),
            cell_win=cell["window_desc"], text=placement if d == "placement" else thp))
    return "; ".join(parts)


def pattern_difference(case: dict, cell: Cell, base: pd.DataFrame) -> str:
    if case["kind"] == "latency":
        return "none (a dependent-load chase has no data pattern)"
    if cell["pattern"] == case["pattern"]:
        return f"none (both {case['pattern']})"
    e6 = lambda tier, init: base.loc[f"e6_read_{tier}_{init}", "kernel_gbs"]  # noqa: E731
    tier = case["tier"] if case["tier"] in ("hbm", "ddr") else "hbm"
    if cell["pattern"] == "default" and case["pattern"] == "random":
        v, r = e6(tier, "varied"), e6(tier, "random")
        return (f"SNC4 random vs Quadrant default (thesis arithmetic pattern); same-harness E6 {tier.upper()} 56-core read "
                f"measured default {v:.1f} vs random {r:.1f} GB/s ({100 * (v / r - 1):+.1f}%), so for reads this is not "
                "expected to matter by more than the 5% threshold; not measured for Triad/Copy in this kernel "
                "(docs/STREAMGAP.md E7: thesis data 567.6 vs random 576.7 GB/s for the 56-core NT Triad)")
    if cell["pattern"] == "const" and case["pattern"] == "random":
        c, r = e6(tier, "const"), e6(tier, "random")
        return (f"SNC4 random vs Quadrant constants; same-harness E6 {tier.upper()} 56-core read: constants {c:.1f} vs "
                f"random {r:.1f} GB/s ({100 * (c / r - 1):+.1f}%)")
    if cell["pattern"] == "default" and case["pattern"] in ("const", "zero"):
        return (f"SNC4 {case['pattern']} vs Quadrant default arithmetic pattern; E6 HBM: default "
                f"{e6('hbm', 'varied'):.1f}, {case['pattern']} {e6('hbm', case['pattern']):.1f} GB/s")
    return f"SNC4 {case['pattern']} vs Quadrant {cell['pattern']}"


def tag(cell: Cell) -> str:
    return f"{cell['campaign']}:{cell['id'].split(':')[-1] if cell['campaign'] in cell['id'] else cell['id']}"


# ----------------------------------------------------------------------------------------------- the matching rules
def pick(case: dict, cells: list[Cell], *, placement: str = "", thp: str = "", locality: str = "local",
         scope: str = "single") -> list[tuple[Cell, list[str]]]:
    """Comparable cells for a case, best first: fewest listed differences, then the closer harness."""

    out = []
    for c in cells:
        if c["locality"] != locality:
            continue
        if scope == "two_sockets":
            if c.get("scope") != "two_sockets" and not (c["procs"] == 2 and c["cpus"] == case["stream_cpus"]):
                continue
        elif c.get("scope") == "two_sockets":
            continue
        diffs = compare(case, c, forced_placement=placement or None, thp_text=thp or None)
        if diffs is not None:
            out.append((c, diffs))
    out.sort(key=lambda t: (len(t[1]), t[0]["prio"], t[0]["campaign"], t[0]["id"]))
    return out


TILE_NONE = "cross-tile role: Quadrant has one memory domain per socket, so no cross-tile placement exists"


def decide(case: dict, cells: list[Cell]) -> dict:
    """The matching rules for one SNC4 case.  Returns cands (best first), placement/thp texts, none_reason, extra note."""

    res = dict(cands=[], placement="", thp="", none_reason="", extra="")
    q, name = case["question"], case["name"]
    if q == "Q9":
        res["none_reason"] = ("no Quadrant run splits 14 cores into an HBM and a DDR member; the November splits "
                              "(s*_split_hNN) use 56 cores")
        return res
    if any("tile" in r for r in case["roles"]):
        res["none_reason"] = TILE_NONE
        return res
    locality = "local"
    if any("remote" in r for r in case["roles"]):
        locality = "remote"
        res["placement"] = ("SNC4 remote role = one node of the other socket (one HBM stack group / one DDR pair); "
                            "Quadrant remote = the other socket's single HBM (or DDR) node, hardware-interleaved")
    if any("socket_hbm" in r for r in case["roles"]):
        res["placement"] = ("SNC4 page interleave over the socket's 4 HBM nodes (OS pages) vs Quadrant one HBM node, "
                            "interleaved by hardware: --interleave has nothing to interleave")
        if case["thp"] == "off":
            res["none_reason"] = "THP off was never run on Quadrant (every campaign ran with THP=always and no --thp flag)"
            return res
        res["thp"] = "SNC4 --thp on (madvise) vs Quadrant system THP=always without an explicit --thp flag"
    if q == "Q8":
        if case["cpus"] != "0-13":
            res["none_reason"] = (f"no Quadrant run of CPUs {case['cpus']} alone (only blocks starting at CPU 0 were run) "
                                  "and no per-box counters exist on Quadrant")
            return res
        res["extra"] = ("Q8's own metric (per-box controller shares) has no Quadrant counterpart; only the useful GB/s of the "
                        "same 14-core read on CPUs 0-13 is referenced")
    scope = "two_sockets" if case["scope"] == "two_sockets" else "single"
    res["cands"] = pick(case, cells, locality=locality, placement=res["placement"], thp=res["thp"], scope=scope)
    if not res["cands"]:
        res["none_reason"] = ("no Quadrant campaign measured this kernel and tier with this core count and CPU layout "
                              "(core-count tolerance: 1 core, 2 cores from 40 cores up; never combined with a layout change)"
                              if case["kind"] != "latency" else
                              "no Quadrant chase on this tier/placement beside this number of streaming neighbours")
    return res


def needed_run(case: dict) -> str:
    """The minimal Quadrant launch that would fill a 'none' row (one launch of the case's own command)."""

    name = case["name"]
    if any("tile" in r for r in case["roles"]):
        return "none possible: a cross-tile role does not exist under Quadrant (compare with the local case)"
    cpus = case["cpus"]
    mem = "the socket's HBM node" if case["tier"] == "hbm" else ("the socket's DDR node" if case["tier"] == "ddr"
                                                                  else "HBM (CPUs 0-3..) and DDR members")
    if case["question"] == "Q9":
        return (f"Quadrant launch of {name}: the hybrid split of 14 cores (HBM members on the socket's HBM node, rest on its "
                "DDR node), 1 launch of 6 x 2 s shared windows")
    if case["question"] == "Q8":
        return (f"Quadrant launch of {name} with the per-box event set (uncore.box_events) on CPUs {cpus}; "
                "needs perf with uncore_type_14_* and uncore_imc_* PMUs")
    if "thp" in name and case["thp"] == "off":
        return f"Quadrant launch of {name} (--thp off, 14 cores on CPUs 0-13, 2 GiB, random data)"
    if case["kind"] == "latency":
        return (f"Quadrant launch of {name}: chase on CPU 0 (1 GiB) with the same neighbours on {cpus} "
                "(2 GiB each), same tier and locality")
    return (f"Quadrant launch of {name}: {case['kind']} on {mem}, CPUs {cpus}, {case['pattern']} data, "
            f"{case['procs']} process(es) of 2 GiB, 6 x 2 s shared windows (1 launch is enough to place it; 3 give the range)")


# ----------------------------------------------------------------------------------------------- node state
def grep(path: Path, pattern: str, group: int = 0) -> str | None:
    if not path.exists():
        return None
    m = re.search(pattern, path.read_text(errors="replace"), re.M)
    return m.group(group) if m else None


def node_state_rows(used: dict[str, dict], inp: dict, cells: list[Cell]) -> list[dict]:
    base = inp["base"]
    po = json.loads((ROOT / "analysis/nocap/platform_october.json").read_text())
    ref_u = "data/raw/flat/flat-ustreams-20261019T205225Z/system/platform.json"
    plat_u = json.loads((ROOT / ref_u).read_text())
    idle = base.loc["uidle_idle"]
    idle_src = f"data/raw/flat/{UIDLE}/records (analysis/nocap/baseline.csv row uidle_idle)"
    pl_oct = po["power_limits"]["value"]
    smoke = RAW / "nocap" / NC_SMOKE / "system"
    dec_header = smoke / "node_state_start" / "turbostat_header.txt"
    dec_state = smoke / "node_state_start" / "node_state.txt"
    summary = (smoke / "nocap_summary.txt").read_text()
    dec_idle = re.search(r"u_idle-single.*?uncore ([\d.]+) GHz pkg (\d+)/(\d+) W", summary)
    pl_dec = grep(dec_header, r"cpu0: MSR_PKG_POWER_LIMIT: (0x[0-9a-f]+ \(locked\))")

    def load_clip(campaign: str) -> tuple[str, str]:
        if dec:
            hits = re.findall(r"^(nocap_smoke_read_hbm_const|u_idle_load_hbm\S*): hbm ctrl ([\d.]+).*?uncore ([\d.]+) GHz pkg "
                              r"(\d+)/\d+ W power-clip ([\d.]+)%", summary, re.M)
            txt = "; ".join(f"{n.split('-')[0]}: {p} W, power clip {c}%, uncore {u} GHz" for n, _, u, p, c in hits)
            return (txt or "not recorded"), rel(smoke / "nocap_summary.txt")
        rep = [c for c in cells if c["campaign"] == campaign and c["kernel"] != "latency" and not math.isnan(c["clip"])
               and len(c["cpus"]) >= 14]
        if not rep:
            return "not recorded (no perf/uncore session in this campaign; counters were first available on 2026-10-19)", ""
        rep.sort(key=lambda c: (c["tier"] != "hbm", -len(c["cpus"]), c["id"]))
        return "; ".join(f"{ranges(c['cpus'])} {c['tier']} {c['kernel']}: {c['pkg']:.0f} W, power clip {c['clip']:.0f}%, uncore "
                         f"{c['unc']:.2f} GHz" for c in rep[:2]), rep[0]["source"].split(" (")[0]

    rows = []
    for campaign in sorted(used, key=lambda c: (date_of(c), c)):
        d = CAMPAIGN_DIR[campaign]
        dec = campaign.startswith("flat-nocap")
        sysd = d / "system"
        camp_json = (d / "campaign.json") if (d / "campaign.json").exists() else sysd / "campaign.json"
        meta = json.loads(camp_json.read_text()) if camp_json.exists() else {}
        slurm_out = sorted(d.glob("slurm-*.out"))
        row = dict(campaign=campaign, date=date_of(campaign), cited_for=used[campaign]["why"], cells_used=used[campaign]["n"])
        row["node"] = (str(meta.get("node") or "cresco8-hbm14")).split(".")[0]
        # launch method
        if meta.get("launch_method"):
            row["launch_method"] = meta["launch_method"]
            row["launch_method_source"] = rel(camp_json)
        elif slurm_out:
            row["launch_method"] = "slurm_exclusive (inferred from the job log; the Slurm node is exclusive by the campaign script)"
            row["launch_method_source"] = rel(slurm_out[0])
        elif campaign in (E6, E7C):
            row["launch_method"] = "ssh (outside Slurm, idle node)"
            row["launch_method_source"] = "docs/STREAMGAP.md (not in a raw record)"
        else:
            row["launch_method"], row["launch_method_source"] = "not recorded", ""
        # cpufreq, idle, microcode, kernel, THP, BIOS
        platform = sysd / "platform.json"
        if dec:
            row["cpufreq_driver_governor"] = "none loaded (no cpufreq directory), intel_pstate=disable, EPB 0"
            row["cpufreq_source"] = f"{rel(dec_header)} (NSFOD .../scaling_driver); docs/NODE14_NOCAP.md section 1.2"
            row["idle_states"] = "acpi_idle: POLL and C1 only; C1E auto-promotion disabled; /dev/cpu_dma_latency 1 us"
            row["idle_states_source"] = rel(dec_header)
            row["idle_pkg_w_s0_s1"] = f"{dec_idle.group(2)} / {dec_idle.group(3)}"
            row["idle_pkg_w_source"] = rel(smoke / "nocap_summary.txt") + " (u_idle launch, 300 s idle)"
            row["uncore_ghz_at_rest"] = f"{dec_idle.group(1)} (both sockets: 2.1 / 2.2 in the probe)"
            row["uncore_source"] = rel(smoke / "nocap_summary.txt") + "; data/raw/nocap/" + NC_PROBE + "/system/node_state/turbostat_header.txt"
            row["pl1_pl2"] = f"PL1 350 W / PL2 420 W, enabled and locked (MSR_PKG_POWER_LIMIT {pl_dec}), both sockets"
            row["pl_source"] = rel(dec_header) + "; docs/NODE14_NOCAP.md section 1.1"
            row["microcode"] = grep(dec_state, r"microcode\s*:\s*(0x[0-9a-f]+)", 1) or "not recorded"
            row["microcode_source"] = rel(dec_state)
            row["bios"] = "USE134F-7.10 (Lenovo, 2024-11-12)"
            row["bios_source"] = rel(dec_state)
            row["kernel"] = "5.14.0-427.13.1.el9_4.x86_64"
            row["kernel_source"] = rel(dec_header) + " (kernel command line and image)"
            row["thp"] = "enabled=always, defrag=madvise"
            row["thp_source"] = rel(dec_state)
            row["boot"] = "2026-12-04 (docs/NODE14_NOCAP.md section 1)"
        else:
            if platform.exists():
                p = json.loads(platform.read_text())
                src = rel(platform)
                row["cpufreq_driver_governor"] = f"{p['processor']['scaling_driver']} / {p['processor']['scaling_governor']}"
                row["cpufreq_source"] = src
                row["idle_states"] = f"cpuidle driver {p['processor']['cpuidle_driver']}; C-state list not recorded"
                row["idle_states_source"] = src + " (driver only; analysis/nocap/platform_october.json: state list not recorded)"
                row["microcode"], row["microcode_source"] = p["processor"]["microcode"], src
                row["kernel"], row["kernel_source"] = p["os"]["kernel"], src
                kp = p["kernel_policy"]
                row["thp"] = f"enabled={kp['transparent_hugepage']}, defrag={kp['transparent_hugepage_defrag']}"
                row["thp_source"] = src
            else:
                sx = sysd / "system.txt"
                gov = grep(sx, r"scaling_governor=(\w+)")
                if gov:
                    row["cpufreq_driver_governor"] = f"driver not in this file / {gov}"
                    row["cpufreq_source"] = rel(sx) + " (governor line); driver acpi-cpufreq only in later campaigns' platform.json"
                else:
                    row["cpufreq_driver_governor"] = "not recorded in this campaign"
                    row["cpufreq_source"] = f"nearest: {ref_u} says acpi-cpufreq / schedutil (2026-10-19); " \
                                           "docs/STREAMGAP.md E0 (2026-10-16) agrees"
                row["idle_states"] = "not recorded"
                row["idle_states_source"] = ""
                row["microcode"] = "not recorded in this campaign"
                row["microcode_source"] = f"nearest: {ref_u} says 0x2c0003e0"
                uname = grep(sx, r"^Linux \S+ (\S+)", 1) if sx.exists() else None
                row["kernel"] = uname or "not recorded in this campaign"
                row["kernel_source"] = rel(sx) if uname else f"nearest: {ref_u}"
                if campaign in (E6, E7C):
                    huge = json.loads(next((d / "records").glob("*.json")).read_text()).get("anon_huge_kb")
                    row["thp"] = f"in use (AnonHugePages {huge} kB of the 8 GiB array); mode string not recorded"
                    row["thp_source"] = rel(next((d / "records").glob("*.json")))
                elif campaign == SEARCH:
                    row["thp"] = "not recorded in this campaign"
                    row["thp_source"] = "nearest: platform.json of flat-ustreams (always/madvise)"
                else:
                    row["thp"] = "not recorded in this campaign"
                    row["thp_source"] = "nearest: platform.json of flat-ustreams (always/madvise)"
            row["bios"] = "not recorded (no October raw file lists it; Dec 9 shows USE134F-7.10, 2024-11-12)"
            row["bios_source"] = ""
            row["idle_pkg_w_s0_s1"] = f"{idle.pkg_w_s0:.1f} / {idle.pkg_w_s1:.1f}"
            row["idle_pkg_w_source"] = ("this campaign" if campaign == UIDLE else "nearest: " + UIDLE + " (2026-10-31) "
                                        + idle_src + "; not measured on the day of this campaign")
            row["uncore_ghz_at_rest"] = f"{idle.uncore_ghz_s0:.2f} / {idle.uncore_ghz_s1:.2f}"
            row["uncore_source"] = ("this campaign" if campaign == UIDLE else "nearest: " + UIDLE + " (2026-10-31)") + \
                " " + idle_src
            row["pl1_pl2"] = (f"PL1 {pl_oct['pl1_w']} W ({pl_oct['pl1_window_s']} s) / PL2 {pl_oct['pl2_w']} W "
                              f"({pl_oct['pl2_window_s']} s), not a readback for hbm14")
            row["pl_source"] = "configs/theory.toml [power] (hand-entered, 'read on 2026-10-19'); no raw powercap file for hbm14; " \
                               "analysis/nocap/platform_october.json power_limits"
            row["boot"] = ("boot 2026-10-12 11:57 (data/raw/flat/flat-udual-20261031T182202Z/system/site.txt); this campaign "
                           "predates it" if date_of(campaign) < "2026-10-12" else
                           "boot 2026-10-12 11:57 (data/raw/flat/flat-udual-20261031T182202Z/system/site.txt)")
        clip, clip_src = load_clip(campaign)
        row["pcu_clipping_under_load"] = clip
        row["pcu_clipping_source"] = clip_src or "analysis/nocap/BASELINE_NOTES.md (counters granted 2026-10-19)"
        rows.append(row)
    return rows


# ----------------------------------------------------------------------------------------------- idle / power text
def idle_state_text(cell: Cell) -> str:
    if cell["dec"]:
        return ("2026-12-09: no cpufreq driver, acpi_idle POLL+C1 only; idle package 171/167 W, uncore 1.50 GHz at rest "
                "(see quadrant_node_states.csv)")
    return ("Oct/Nov 2026: acpi-cpufreq/schedutil, acpi_idle (C-states not recorded); idle floor measured only on "
            "2026-10-31: package 136.0/134.2 W, uncore 0.80 GHz at rest")


def power_state_text(cell: Cell) -> str:
    pl = "PL1 350 W / PL2 420 W " + ("(MSR readback, locked)" if cell["dec"] else "(theory.toml, hand-entered)")
    if math.isnan(cell["clip"]):
        return pl + "; no package-power or PCU counters in this campaign"
    return (f"{pl}; under load: package {cell['pkg']:.0f} W, PCU power clipping {cell['clip']:.0f}%, "
            f"uncore {cell['unc']:.2f} GHz")


def window_text(cell: Cell) -> str:
    return (f"{cell['n_launches']} launch(es); {cell['window_desc']}; {cell['launch_method']}; "
            f"{'chunked 4 MiB loop' if cell['chunked'] else 'unchunked loop'}; harness "
            f"{'hardware.cpp' if cell['variant'] == 'hardware' else 'stream_gap.c'}")


def short(cell: Cell) -> str:
    c = cell["campaign"].replace("flat-", "")
    what = cell["id"].split(":")[-2:] if ":" in cell["id"] else [cell["id"]]
    return c


# ----------------------------------------------------------------------------------------------- rows
COLUMNS = [
    "snc4_case", "block", "question", "kind", "tier", "mem_role", "policy", "total_cores", "cores_per_domain",
    "domains_active", "cpus", "pattern", "thp", "quadrant_metric", "quadrant_value", "unit", "label",
    "quadrant_campaign", "quadrant_case_or_file", "date", "node", "launch_method", "window_protocol",
    "pattern_difference", "idle_state", "power_state", "match_quality", "protocol_differences", "notes",
    # extras
    "quadrant_cpus", "quadrant_min", "quadrant_max", "spread_kind", "n_launches", "n_differences", "same_kernel_binary",
    "quadrant_controller_gbs", "quadrant_uncore_ghz", "quadrant_package_w", "quadrant_pcu_power_clip_pct",
    "cross_campaign_spread_pct", "dec9_value", "dec9_case", "alt_references", "needed_quadrant_run", "snc4_nodes", "snc4_members",
]


def case_row(case: dict, dec: dict, inp: dict) -> dict:
    base = inp["base"]
    row = {c: "" for c in COLUMNS}
    q = case["question"]
    row.update(
        snc4_case=case["name"], block=case["block"], question="anchor" if q == "anchor" else q,
        kind="latency" + ("+read" if case["stream_cpus"] else "") if case["kind"] == "latency" else case["kind"],
        tier=case["tier"], mem_role="+".join(case["roles"]), policy=case["policy"], total_cores=case["total_cores"],
        cores_per_domain="" if case["cores_per_domain"] is None else case["cores_per_domain"],
        domains_active=case["domains_active"], cpus=case["cpus"], pattern=case["pattern"], thp=case["thp"],
        snc4_nodes=case["nodes"],
        snc4_members=" | ".join(f"{mm['kind']}:{tm.cpu_ranges(mm['cpus'])}->{','.join(map(str, mm['nodes']))}"
                                for mm in case["members"]))
    notes = []
    if q == "anchor":
        notes.append("drift anchor: launched at the start of every SNC4 block; the same Quadrant reference applies to all nine")
    if dec["extra"]:
        notes.append(dec["extra"])
    cands = dec["cands"]
    if not cands:
        row.update(match_quality="none", protocol_differences=dec["none_reason"],
                   needed_quadrant_run=needed_run(case), label="")
        row["notes"] = "; ".join(notes + ["would need " + needed_run(case)])
        return row
    cell, diffs = cands[0]
    quality = "exact" if not diffs else "close"
    unit = "ns" if cell["metric"] == "latency_ns" else "GB/s"
    digits = 1 if unit == "ns" else 2
    row.update(
        quadrant_metric=cell["metric"], quadrant_value=num(cell["value"], digits), unit=unit, label=cell["label"],
        quadrant_campaign=cell["campaign"], quadrant_case_or_file=cell["source"], date=cell["date"], node=cell["node"],
        launch_method=cell["launch_method"], window_protocol=window_text(cell),
        pattern_difference=pattern_difference(case, cell, base), idle_state=idle_state_text(cell),
        power_state=power_state_text(cell), match_quality=quality,
        protocol_differences=describe(case, cell, diffs, placement=dec["placement"], thp=dec["thp"]) or "none",
        quadrant_cpus=ranges(cell["cpus"]) + (f" (chase) + {ranges(cell['neighbours'])}" if len(cell["neighbours"]) else ""),
        quadrant_min=num(cell["vmin"], digits), quadrant_max=num(cell["vmax"], digits), spread_kind=cell["spread_kind"],
        n_launches=cell["n_launches"], n_differences=len(diffs),
        same_kernel_binary="no (stream_gap.c)" if cell["variant"] != "hardware" else
        ("yes (same loop, unchunked)" if not cell["chunked"] else "yes"),
        quadrant_controller_gbs=num(cell["ctrl"]), quadrant_uncore_ghz=num(cell["unc"]),
        quadrant_package_w=num(cell["pkg"], 1), quadrant_pcu_power_clip_pct=num(cell["clip"], 1))
    if cell["note"]:
        notes.append(cell["note"])
    if cell["wlo"] == cell["wlo"] and cell["n_launches"] > 1:
        notes.append(f"launch medians {cell['vmin']:.{digits}f}-{cell['vmax']:.{digits}f}; window extremes "
                     f"{cell['wlo']:.{digits}f}-{cell['whi']:.{digits}f}")
    if "KERNEL VARIANT" in row["protocol_differences"]:
        notes.append("same Triad/Copy arithmetic but a different store/unroll loop: treat as a bracket, not a like-for-like value")
    alts, dec_hit = [], None
    for c, d in cands[1:]:
        if c["dec"] and dec_hit is None:
            dec_hit = c
        tagtxt = (f"{c['campaign'].replace('flat-', '')} {c['value']:.{digits}f} [{c['vmin']:.{digits}f}-{c['vmax']:.{digits}f}] "
                  f"({c['launch_method'][:5]}{', Dec 9' if c['dec'] else ''}; {len(d)} diffs"
                  f"{'; stream_gap kernel' if c['variant'] != 'hardware' else ''}; CPUs {ranges(c['cpus'])})")
        alts.append(tagtxt)
    if cell["dec"]:
        dec_hit = cell
    row["alt_references"] = " || ".join(alts[:8])
    same = [c for c, _ in cands if c["cpus"] == cell["cpus"] and c["pattern"] == cell["pattern"]
            and c["neighbours"] == cell["neighbours"]]
    if len(same) > 1:
        lo, hi = min(c["value"] for c in same), max(c["value"] for c in same)
        pct = 100 * (hi / lo - 1)
        row["cross_campaign_spread_pct"] = f"{pct:.1f}"
        if pct > 5:
            lo_c = min(same, key=lambda c: c["value"])
            hi_c = max(same, key=lambda c: c["value"])
            notes.append(f"CAMPAIGNS DISAGREE by {pct:.1f}% on the same CPUs and pattern: "
                         f"{hi_c['campaign'].replace('flat-', '')} {hi_c['value']:.{digits}f} vs "
                         f"{lo_c['campaign'].replace('flat-', '')} {lo_c['value']:.{digits}f}")
    if dec_hit is not None:
        row["dec9_value"] = num(dec_hit["value"], digits)
        row["dec9_case"] = f"{dec_hit['campaign']}:{dec_hit['id'].split(':')[-1]}"
    row["notes"] = "; ".join(notes)
    return row


def main() -> None:
    inp = load_inputs()
    cells = build_cells(inp)
    cases = snc4_cases()
    rows, used = [], {}
    for case in cases:
        dec = decide(case, cells)
        row = case_row(case, dec, inp)
        rows.append(row)
        for c, _ in dec["cands"][:1]:
            u = used.setdefault(c["campaign"], dict(why=set(), n=0))
            u["why"].add("primary")
            u["n"] += 1
        for c, _ in dec["cands"][1:]:
            u = used.setdefault(c["campaign"], dict(why=set(), n=0))
            u["why"].add("alternate")
    # the December probe supplies node state only
    used.setdefault(NC_PROBE, dict(why=set(), n=0))["why"].add("node state (idle package power, uncore at rest)")
    for u in used.values():
        u["why"] = "+".join(sorted(u["why"]))
    # Dec 9 cells that are cited by a row appear under their own campaign even when only as dec9_value
    for r in rows:
        if r["dec9_case"]:
            c = r["dec9_case"].split(":")[0]
            used.setdefault(c, dict(why="dec9 reference", n=0))
    used.pop(NC_PROBE)
    ns = node_state_rows(used, inp, cells)
    with open(OUT / "quadrant_reference.csv", "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=COLUMNS, lineterminator="\n")
        w.writeheader()
        w.writerows(rows)
    cols = list(ns[0])
    with open(OUT / "quadrant_node_states.csv", "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=cols, lineterminator="\n")
        w.writeheader()
        w.writerows(ns)
    counts = pd.Series([r["match_quality"] for r in rows]).value_counts().to_dict()
    print(f"{len(rows)} SNC4 cases: {counts}; {len(ns)} Quadrant campaigns in quadrant_node_states.csv")


if __name__ == "__main__":
    main()
