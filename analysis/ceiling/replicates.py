#!/usr/bin/env python3
"""December node-14 replicas of three ``run_campaign.py`` parts against the capped October/November baseline.

    PYTHONPATH=$PWD/src .venv/bin/python analysis/ceiling/replicates.py [--check-october] [--no-csv]

Reduces every complete ``data/raw/nocap/flat-nocap_{ustreams,uloaded,dual}-*`` campaign that is present and
writes ``analysis/ceiling/replicates.csv`` (one row per configuration), prints the comparison table, the record
acceptance and the evaluation of the frozen phase-1 predictions (``docs/HBM_CEILING.md`` section 1).

Conventions are those of ``analysis/nocap/extract_baseline.py``, whose functions do the reduction (the campaign id
constants of that module are pointed at the December campaign; ``_sample_frame``/``_launch_medians`` give the
per-window columns and the medians over windows of a launch).  The input is what ``hwbench.process`` makes of the
raw records (``rows_from_record`` plus the dual / concurrent-tier aggregation, exactly as ``process.main``), kept in
memory: nothing is written to ``data/processed``.  ``--check-october`` (default on) reduces
``data/raw/flat/flat-ustreams-20261019T205225Z`` the same way and asserts the five headline quantities of the
``ustreams`` rows of ``baseline.csv`` within 0.5 %.

Acceptance per record (rejected records are dropped from the reduction and listed): ``result.valid`` and return
code 0, ``interference_suspected`` false, no foreign jobs before/after, the same host as the campaign topology,
(for records with a perf / turbostat session) every sample window covered by both sessions, the session complete
with no uncounted intervals, zero PCU thermal-limit cycles in the windows and a package temperature (hottest turbostat
interval inside the windows, both packages) below 77 C.  Records without a sampler (controls, the streaming members
of a loaded-latency pair) have no counted windows and are judged on the first four items only.
"""

from __future__ import annotations

import argparse
import importlib.util
import json
import math
import sys
from collections import defaultdict
from pathlib import Path

import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "src"))
from hwbench import disasm, ipmi, process, report, turbostat, uncore  # noqa: E402

_spec = importlib.util.spec_from_file_location("extract_baseline", ROOT / "analysis/nocap/extract_baseline.py")
eb = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(eb)

RAW = ROOT / "data/raw"
OUT_CSV = Path(__file__).resolve().parent / "replicates.csv"
OCT_USTREAMS = "flat-ustreams-20261019T205225Z"
PARTS = ("ustreams", "uloaded", "dual")
TEMP_LIMIT_C = 77.0
TOL = 0.005


# ------------------------------------------------------------------ reduction of one campaign directory
def campaign_dir(campaign_id: str) -> Path:
    for sub in ("nocap", "flat"):
        if (RAW / sub / campaign_id).is_dir():
            return RAW / sub / campaign_id
    raise FileNotFoundError(campaign_id)


def record_check(record: dict, camp: Path, rec_path: Path, compiler: dict, topo: dict) -> dict:
    """The acceptance of one record (see the module docstring); ``reasons`` is empty when it is accepted."""

    r = record.get("result") or {}
    reasons = list(process._reasons({**record, "_expected_host": topo["hostname"]}, compiler))
    if record.get("foreign_jobs_before"):
        reasons.append("foreign_jobs_before")
    if record.get("foreign_jobs_after"):
        reasons.append("foreign_jobs_after")
    if "foreign_jobs_before" not in record or "foreign_jobs_after" not in record:
        reasons.append("foreign_jobs_not_recorded")
    samples = r.get("samples") or []
    has_perf = rec_path.with_name(rec_path.stem + ".perf.csv.gz").exists()
    has_turbo = rec_path.with_name(rec_path.stem + ".turbostat.txt.gz").exists()
    out = dict(record=rec_path.stem, n_windows=len(samples), counted=0, thermal_cycles=math.nan, max_pkg_c=math.nan,
               sampler="perf+turbostat" if has_perf and has_turbo else "perf" if has_perf else "turbostat" if has_turbo else "none")
    if has_perf:
        unc = record.get("uncore")
        wins = uncore.windows(unc, r) if unc else [None] * len(samples)
        out["counted"] = sum(1 for w in wins if w and w.get("counts"))
        if not unc or not unc.get("complete"):
            reasons.append("perf_session_incomplete")
        elif unc.get("uncounted"):
            reasons.append("perf_uncounted_intervals")
        if out["counted"] != len(samples) or not samples:
            reasons.append(f"windows_not_all_counted({out['counted']}/{len(samples)})")
        thermal, missing = 0.0, False
        for w in wins:
            for c in ((w or {}).get("counts") or {}).values():
                if "pcu_thermal_limit_cycles" in c:
                    thermal += c["pcu_thermal_limit_cycles"]
                else:
                    missing = True
        out["thermal_cycles"] = thermal
        if missing:
            reasons.append("no_thermal_counter")
        if thermal > 0:
            reasons.append(f"pcu_thermal_limit_cycles={thermal:.0f}")
    if has_turbo:
        twins = turbostat.windows(record.get("turbostat"), r)
        n_t = sum(1 for w in twins if w and w.get("rows"))
        if n_t != len(samples) or not samples:
            reasons.append(f"windows_not_all_in_turbostat({n_t}/{len(samples)})")
        temps = [x["pkg_c"] for w in twins if w for x in w["rows"] if x.get("pkg_c") is not None]
        if temps:
            out["max_pkg_c"] = max(temps)
            if max(temps) >= TEMP_LIMIT_C:
                reasons.append(f"pkg_temp={max(temps):.0f}C")
        else:
            reasons.append("no_temperature")
    out["reasons"] = ";".join(dict.fromkeys(reasons))
    out["accepted"] = not reasons
    return out


def reduce_campaign(camp: Path) -> tuple[pd.DataFrame, list[dict]]:
    """Measurement rows (as ``measurements.csv`` has them) of the accepted records, and every record's check."""

    topo = json.loads((camp / "system/topology.json").read_text())
    meta = json.loads((camp / "system/campaign.json").read_text())
    meta["topology_mode"] = topo.get("memory_mode")
    readings = ipmi.read_log(camp / "ipmi.log.gz") or ipmi.read_log(camp / "ipmi.log")
    if readings:
        meta["_ipmi"] = readings
    build = camp / "system/build_metadata.json"
    compiler = json.loads(build.read_text()) if build.exists() else {}
    asm = camp / "system/hardware.asm"
    compiler["verification"] = disasm.verification(asm.read_text() if asm.exists() else "")
    rows, checks, rejected = [], [], set()
    for path in sorted((camp / "records").glob("*.json")):
        record = json.loads(path.read_text())
        if "returncode" not in record:
            continue
        record["_expected_host"] = topo["hostname"]
        record["_campaign_id"] = camp.name
        source = Path(camp.parent.name) / camp.name / "records" / path.name
        check = record_check(record, camp, path, compiler, topo)
        check["source"] = str(source)
        check["campaign_id"] = camp.name
        checks.append(check)
        if not check["accepted"]:
            rejected.add(str(source))
        rows += process.rows_from_record(record, source, compiler, meta)
    rows = process._deduplicate_retries(rows)
    rows += process._aggregate_dual(rows) + process._aggregate_concurrent_tiers(rows)
    frame = pd.DataFrame(rows)
    # Same selection as extended.select_uncore: steady and accepted rows; plus the record-level rejection above.
    bad = frame.source_file.map(lambda s: any(p in rejected for p in str(s).split(";")))
    frame = frame[frame.phase.eq("steady") & frame.accepted.astype(bool) & ~bad].copy()
    return frame, checks


# ------------------------------------------------------------------ the three blocks (conventions of extract_baseline)
def ustreams_launches(frame: pd.DataFrame, campaign_id: str) -> list[dict]:
    eb.USTREAMS = campaign_id
    rows, _ = eb.ustreams_rows(frame)
    return rows


def uloaded_launches(frame: pd.DataFrame, campaign_id: str) -> list[dict]:
    """``extract_baseline.uloaded_rows`` per (tier, streaming cores) present in the campaign (it assumes the whole grid)."""

    d = frame[frame.campaign_id.eq(campaign_id)]
    out = []
    ns = sorted({int(x.rsplit("_n", 1)[1]) for x in d.notes.unique() if x.startswith("u_loaded_stream_n")} | {0})
    for tier in ("hbm", "ddr"):
        for n in ns:
            name = "u_loaded_latency_idle" if n == 0 else f"u_loaded_latency_n{n}"
            chase = d[d.memory_target.eq(tier) & d.notes.eq(name)]
            if chase.empty:
                continue
            m = eb._launch_medians(chase)
            row = dict(block="uloaded", config=f"uloaded_{tier}_n{n}", tier=tier, kernel="chase+read", cores=n,
                       init="varied (hardware.cpp pattern)", campaign_id=campaign_id, launch=1,
                       source=f"data/raw/{chase.source_file.iloc[0]}", **m)
            row["chase_core_ghz"] = m["core_ghz"]
            if n:
                stream = d[d.memory_target.eq(tier) & d.notes.eq(f"u_loaded_stream_n{n}")]
                if stream.empty:
                    continue
                row["kernel_gbs"] = eb.fmed(stream.bandwidth_gbs)
                row["core_ghz"] = eb.fmed(stream.ghz_effective)
                row["core_ghz_kind"] = "effective clock of the streaming cores (cycles/(threads x elapsed))"
                row["source"] += ";data/raw/" + stream.source_file.iloc[0]
            else:
                row["kernel_gbs"] = math.nan
                row["core_ghz_kind"] = "effective clock of the chasing core"
            row["lines_in_flight"] = row["ctrl_tier_gbs"] * row["latency_ns"] / report.CACHE_LINE_BYTES
            row["lines_per_core"] = row["lines_in_flight"] / n if n else math.nan
            row["lines_per_core_nb06"] = row["lines_in_flight"] / (n + 1) if n else math.nan
            row["stream_cores"] = n
            row["notes"] = f"1-core pointer chase beside {n} streaming cores (extract_baseline.uloaded_rows convention)"
            out.append(row)
    try:
        lc = report.loaded_concurrency(d).set_index(["memory_target", "streaming_cores"])
        for row in out:
            x = lc.loc[(row["tier"], row["stream_cores"])]
            assert math.isclose(x.latency_ns, row["latency_ns"]) and math.isclose(x.tier_gbs, row["ctrl_tier_gbs"])
    except (KeyError, ValueError, AttributeError) as exc:  # grid incomplete: say so, do not hide it
        print(f"warning: report.loaded_concurrency cross-check skipped for {campaign_id}: {exc!r}", file=sys.stderr)
    return out


def udual_launches(frame: pd.DataFrame, campaign_id: str) -> list[dict]:
    eb.UDUAL = campaign_id
    return eb.udual_rows(frame)


BUILDERS = {"ustreams": ustreams_launches, "uloaded": uloaded_launches, "dual": udual_launches}


def part_of(camp: Path) -> str | None:
    for part in PARTS:
        if camp.name.startswith(f"flat-nocap_{part}-"):
            return part
    return None


def launches_of(camp: Path, part: str, launch: int) -> tuple[list[dict], list[dict]]:
    frame, checks = reduce_campaign(camp)
    rows = [eb.finish_launch_row(r) for r in BUILDERS[part](frame, camp.name)]
    for r in rows:
        r["launch"] = launch
        r.setdefault("notes", "")
        r.setdefault("core_ghz_kind", "")
    return rows, checks


# ------------------------------------------------------------------ the October reproduction check
CHECK_COLS = ("kernel_gbs", "ctrl_gbs", "uncore_ghz_s0", "pkg_w_s0", "pcu_power_clip_pct")


def october_check(base: pd.DataFrame) -> tuple[pd.DataFrame, bool]:
    camp = campaign_dir(OCT_USTREAMS)
    rows, checks = launches_of(camp, "ustreams", 1)
    new = eb.aggregate(pd.DataFrame(rows)).set_index("config")
    old = base[base.block.eq("ustreams")].set_index("config")
    res = []
    for config, o in old.iterrows():
        for col in CHECK_COLS:
            ov, nv = o[col], new.loc[config, col] if config in new.index else math.nan
            if pd.isna(ov) and pd.isna(nv):
                continue
            # relative deviation; a baseline value under 1 (percent clip 0.0) is judged on 0.01 absolute
            scale = max(abs(ov), 1.0) if col == "pcu_power_clip_pct" else abs(ov)
            dev = abs(nv - ov) / scale if not (pd.isna(ov) or pd.isna(nv)) else math.inf
            res.append(dict(config=config, quantity=col, baseline=ov, reproduced=nv, rel_dev=dev))
    res = pd.DataFrame(res)
    ok = bool((res.rel_dev <= TOL).all()) and len(set(new.index) ^ set(old.index)) == 0 and all(c["accepted"] for c in checks)
    return res, ok


# ------------------------------------------------------------------ frozen predictions (docs/HBM_CEILING.md section 1)
INF = float("inf")
# (block, quantity as worded in the docs, prediction as worded, [(label, config, column, lo, hi)])
PREDICTIONS = [
    ("ustreams", "56-core HBM read / Triad / Copy-NT kernel GB/s", "520-556 / 525-560 / 580-622", [
        ("read", "u1_read_hbm_t56", "kernel_gbs", 520, 556), ("Triad", "u1_triad_hbm_t56", "kernel_gbs", 525, 560),
        ("Copy-NT", "u1_copy_nt_hbm_t56", "kernel_gbs", 580, 622)]),
    ("ustreams", "28-core HBM read", "365-395 (clipped, uncore 1.95-2.15)", [
        ("kernel", "u1_read_hbm_t28", "kernel_gbs", 365, 395), ("uncore GHz", "u1_read_hbm_t28", "uncore_ghz_s0", 1.95, 2.15),
        ("clipped (>=50 % PCU power clip)", "u1_read_hbm_t28", "pcu_power_clip_pct", 50, 100)]),
    ("ustreams", "14-core HBM read", "214-232 (unclipped, uncore >= 2.4)", [
        ("kernel", "u1_read_hbm_t14", "kernel_gbs", 214, 232), ("uncore GHz", "u1_read_hbm_t14", "uncore_ghz_s0", 2.4, INF),
        ("unclipped (<=5 % PCU power clip)", "u1_read_hbm_t14", "pcu_power_clip_pct", 0, 5)]),
    ("ustreams", "1-core HBM read", "15-20", [("kernel", "u1_read_hbm_t1", "kernel_gbs", 15, 20)]),
    ("ustreams", "DDR read / Triad / Copy at 56 cores", "257-265 / 230-238 / 223-232 (within +-2 % of Oct)", [
        ("read", "u1_read_ddr_t56", "kernel_gbs", 257, 265), ("Triad", "u1_triad_ddr_t56", "kernel_gbs", 230, 238),
        ("Copy", "u1_copy_nt_ddr_t56", "kernel_gbs", 223, 232),
        ("read Dec/Oct", "u1_read_ddr_t56", "ratio:kernel_gbs", 0.98, 1.02), ("Triad Dec/Oct", "u1_triad_ddr_t56", "ratio:kernel_gbs", 0.98, 1.02),
        ("Copy Dec/Oct", "u1_copy_nt_ddr_t56", "ratio:kernel_gbs", 0.98, 1.02)]),
    ("ustreams", "ISA peaks", "compute rates within -5 % to +15 % of Oct", [
        (c.removeprefix("u1_isa_"), c, "ratio:gops", 0.95, 1.15) for c in
        ("u1_isa_avx512_bf16_peak_bf16_t56", "u1_isa_amx_peak_bf16_t56", "u1_isa_avx512_peak_fp32_t56",
         "u1_isa_avx512_peak_fp64_t56", "u1_isa_int8_amx_peak_int8_t56", "u1_isa_vnni_peak_int8_t56")]),
    ("uloaded", "idle HBM chase latency; with 55 streaming cores", "120-142 ns; 195-220 ns", [
        ("idle", "uloaded_hbm_n0", "latency_ns", 120, 142), ("55 streamers", "uloaded_hbm_n55", "latency_ns", 195, 220)]),
    ("uloaded", "idle DDR chase; with 55 streaming cores", "105-120 ns; 340-400 ns", [
        ("idle", "uloaded_ddr_n0", "latency_ns", 105, 120), ("55 streamers", "uloaded_ddr_n55", "latency_ns", 340, 400)]),
    ("dual", "both sockets HBM read (kernel GB/s, sum) / socket-0 control", "1,030-1,120 / 515-550", [
        ("both sockets", "udual_read_hbm_s01", "kernel_gbs", 1030, 1120), ("socket-0 control", "udual_read_hbm_s0_control", "kernel_gbs", 515, 550)]),
    ("dual", "both sockets DDR read / control", "515-527 / 257-265", [
        ("both sockets", "udual_read_ddr_s01", "kernel_gbs", 515, 527), ("socket-0 control", "udual_read_ddr_s0_control", "kernel_gbs", 257, 265)]),
]


def evaluate(pred_rows, dec: pd.DataFrame, parts_present: set[str]) -> list[dict]:
    out = []
    d = dec.set_index("config")
    for block, quantity, wording, items in pred_rows:
        part = "dual" if block == "dual" else block
        if part not in parts_present:
            out.append(dict(block=block, quantity=quantity, prediction=wording, verdict="not evaluated (no December campaign)", detail=""))
            continue
        parts, hit = [], True
        for label, config, column, lo, hi in items:
            if config not in d.index:
                parts.append(f"{label}: config {config} absent"); hit = False
                continue
            if column.startswith("ratio:"):
                col = column.split(":", 1)[1]
                v = d.loc[config, col] / d.loc[config, f"oct_{col}"]
            else:
                v = d.loc[config, column]
            if pd.isna(v):
                parts.append(f"{label}: no value"); hit = False
                continue
            if lo <= v <= hi:
                parts.append(f"{label}: {v:.4g} in [{lo:g}, {hi:g}] hit")
            else:
                edge = lo if v < lo else hi
                hit = False
                parts.append(f"{label}: {v:.4g} MISS by {v - edge:+.4g} ({100 * (v / edge - 1):+.1f} % of the {'lower' if v < lo else 'upper'} bound {edge:g})")
        out.append(dict(block=block, quantity=quantity, prediction=wording, verdict="hit" if hit else "miss", detail="; ".join(parts)))
    return out


# ------------------------------------------------------------------ assembly
def f(x, spec=".1f"):
    return "-" if x is None or (isinstance(x, float) and math.isnan(x)) else format(x, spec)


def suspicious(dec: pd.DataFrame, checks: list[dict]) -> list[str]:
    """Results that beat physics or earlier data; each with the record(s) and the line that computes the quantity."""

    notes = []
    for r in dec.itertuples():
        src = r.source.split(";")[0]
        tier_ctrl = r.ctrl_tier_gbs
        if pd.notna(r.kernel_gbs) and pd.notna(tier_ctrl) and r.kernel_gbs > 1.05 * tier_ctrl and r.block == "ustreams":
            notes.append(f"{r.config}: kernel {r.kernel_gbs:.1f} GB/s is {100 * (r.kernel_gbs / tier_ctrl - 1):.1f} % above the bound tier's "
                         f"controller {tier_ctrl:.1f} GB/s; useful bytes from bytes_per_sample (src/hwbench/process.py:446 bandwidth_gbs), "
                         f"controller bytes from src/hwbench/uncore.py:379 (ctrl_hbm_*/ctrl_ddr_* bytes); record {src}")
        if pd.notna(r.oct_kernel_gbs) and pd.notna(r.uncore_ghz_s0) and pd.notna(r.oct_uncore_ghz_s0):
            if r.kernel_gbs > 1.01 * r.oct_kernel_gbs and r.uncore_ghz_s0 < 0.99 * r.oct_uncore_ghz_s0:
                notes.append(f"{r.config}: kernel +{100 * (r.kernel_gbs / r.oct_kernel_gbs - 1):.1f} % over October while uncore "
                             f"{r.uncore_ghz_s0:.3f} GHz < October {r.oct_uncore_ghz_s0:.3f} GHz; uncore clock is cha_clockticks/seconds "
                             f"(src/hwbench/uncore.py:440); record {src}")
    return notes


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--no-csv", action="store_true", help="do not write replicates.csv")
    ap.add_argument("--skip-october", action="store_true", help="skip the October reproduction check")
    args = ap.parse_args(argv)
    base = pd.read_csv(ROOT / "analysis/nocap/baseline.csv")
    ok_oct = None
    if not args.skip_october:
        res, ok_oct = october_check(base)
        print("## October reproduction check (flat-ustreams-20261019T205225Z, this code against analysis/nocap/baseline.csv)\n")
        summary = res.groupby("quantity").agg(n=("config", "size"), max_rel_dev_pct=("rel_dev", lambda s: 100 * s.max())).reindex(CHECK_COLS)
        worst = res.loc[res.groupby("quantity").rel_dev.idxmax()].set_index("quantity").config.reindex(CHECK_COLS)
        summary["worst_config"] = worst
        print("| quantity | n configs | max deviation % | worst config |\n|---|---|---|---|")
        for q, s in summary.iterrows():
            print(f"| {q} | {int(s.n)} | {s.max_rel_dev_pct:.4f} | {s.worst_config} |")
        print(f"\nresult: {'PASS' if ok_oct else 'FAIL'} (tolerance {100 * TOL:g} %)\n")
        if not ok_oct:
            print(res[res.rel_dev > TOL].to_string())

    camps, incomplete = [], []
    for part in PARTS:
        for camp in sorted((RAW / "nocap").glob(f"flat-nocap_{part}-*")):
            (camps if (camp / "COMPLETED").exists() and (camp / "records").is_dir() else incomplete).append((part, camp))
    launches, checks = [], []
    counters = defaultdict(int)
    for part, camp in camps:
        counters[part] += 1
        rows, ch = launches_of(camp, part, counters[part])
        launches += rows
        checks += ch
    if incomplete:
        print("incomplete campaign directories (no COMPLETED yet), not reduced: " + ", ".join(c.name for _, c in incomplete))
    if not launches:
        print("no December campaign to reduce")
        return 0 if ok_oct in (None, True) else 1
    L = pd.DataFrame(launches)
    for column in ("notes", "core_ghz_kind"):
        L[column] = L[column].fillna("")
    dec = eb.aggregate(L)
    # sources of each configuration (launch rows) -> record checks -> max temperature
    src_of = L.groupby("config").source.apply(lambda s: {p.removeprefix("data/raw/") for x in s for p in x.split(";")})
    ck = {c["source"]: c for c in checks}
    dec["max_pkg_temp_c"] = [max([ck[s]["max_pkg_c"] for s in src_of[c] if s in ck and not math.isnan(ck[s]["max_pkg_c"])], default=math.nan) for c in dec.config]
    dec["bzy_mhz_s0"] = [1e3 * pd.to_numeric(L.loc[L.config.eq(c), "bzy_ghz_s0"], errors="coerce").median() if "bzy_ghz_s0" in L else math.nan for c in dec.config]
    dec["n_records_accepted"] = [sum(1 for s in src_of[c] if s in ck and ck[s]["accepted"]) for c in dec.config]
    dec["source"] = [";".join(sorted(src_of[c])) for c in dec.config]
    # October side, by config
    b = base.set_index("config")
    for col in ("kernel_gbs", "ctrl_gbs", "ctrl_tier_gbs", "uncore_ghz_s0", "latency_ns", "gops", "pkg_w_s0", "pcu_power_clip_pct"):
        dec[f"oct_{col}"] = [b.loc[c, col] if c in b.index else math.nan for c in dec.config]
    dec["dec_over_oct_kernel"] = dec.kernel_gbs / dec.oct_kernel_gbs
    dec["dec_over_oct_ctrl"] = dec.ctrl_gbs / dec.oct_ctrl_gbs
    dec["dec_over_oct_gops"] = dec.gops / dec.oct_gops
    dec["campaign_id"] = dec.campaign_id
    cols = (eb.KEYS + ["n_launches"] + [c for q in eb.QUANTITIES for c in (q, f"{q}_min", f"{q}_max")]
            + ["bzy_mhz_s0", "max_pkg_temp_c", "n_records_accepted", "core_ghz_kind", "n_windows_per_launch", "campaign_id", "notes"]
            + [f"oct_{c}" for c in ("kernel_gbs", "ctrl_gbs", "ctrl_tier_gbs", "uncore_ghz_s0", "latency_ns", "gops", "pkg_w_s0", "pcu_power_clip_pct")]
            + ["dec_over_oct_kernel", "dec_over_oct_ctrl", "dec_over_oct_gops", "source"])
    if not args.no_csv:
        dec[cols].to_csv(OUT_CSV, index=False, float_format="%.6g")

    # ---- table
    print("## December against October, per configuration\n")
    head = ["config", "Oct kernel GB/s", "Dec kernel GB/s", "Dec/Oct", "Oct ctrl", "Dec ctrl", "Oct uncore GHz", "Dec uncore GHz",
            "Dec pkg W", "Dec clip %", "Dec Bzy MHz", "max pkg C", "latency ns Oct/Dec"]
    lines = ["| " + " | ".join(head) + " |", "|" + "---|" * len(head)]
    for r in dec.itertuples():
        if pd.isna(r.kernel_gbs) and r.block == "ustreams" and pd.isna(r.gops):
            continue
        lat = f"{f(r.oct_latency_ns)} / {f(r.latency_ns)}" if pd.notna(r.latency_ns) else "-"
        k_oct, k_dec = (r.oct_kernel_gbs, r.kernel_gbs)
        ratio = r.dec_over_oct_kernel if pd.notna(r.dec_over_oct_kernel) else r.dec_over_oct_gops
        lines.append("| " + " | ".join([
            r.config + (" (Gop/s)" if pd.isna(k_dec) and pd.notna(r.gops) else ""),
            f(k_oct if pd.notna(k_oct) else r.oct_gops), f(k_dec if pd.notna(k_dec) else r.gops), f(ratio, ".3f"),
            f(r.oct_ctrl_gbs), f(r.ctrl_gbs), f(r.oct_uncore_ghz_s0, ".3f"), f(r.uncore_ghz_s0, ".3f"), f(r.pkg_w_s0, ".0f"),
            f(r.pcu_power_clip_pct, ".1f"), f(r.bzy_mhz_s0, ".0f"), f(r.max_pkg_temp_c, ".0f"), lat]) + " |")
    print("\n".join(lines))

    # ---- acceptance
    n_acc = sum(c["accepted"] for c in checks)
    print(f"\n## Acceptance of the December records: {n_acc} accepted of {len(checks)}\n")
    per = defaultdict(lambda: [0, 0])
    for c in checks:
        per[c["campaign_id"]][0] += c["accepted"]
        per[c["campaign_id"]][1] += 1
    for k, (a, n) in per.items():
        print(f"- {k}: {a} / {n}")
    rej = [c for c in checks if not c["accepted"]]
    print("rejected records:" + (" none" if not rej else ""))
    for c in rej:
        print(f"- {c['record']}: {c['reasons']}")
    temps = [c["max_pkg_c"] for c in checks if not math.isnan(c["max_pkg_c"])]
    if temps:
        print(f"max package temperature over all records: {max(temps):.0f} C; max PCU thermal-limit cycles in any window set: "
              f"{max(c['thermal_cycles'] for c in checks if not math.isnan(c['thermal_cycles'])):.0f}")

    # ---- predictions
    print("\n## Frozen phase-1 predictions (docs/HBM_CEILING.md section 1), ustreams / uloaded / dual rows\n")
    present = {p for p, _ in camps}
    ev = evaluate(PREDICTIONS, dec, present)
    print("| Block | Quantity | Prediction | Verdict | Measured / miss |\n|---|---|---|---|---|")
    for e in ev:
        print(f"| `{e['block']}` | {e['quantity']} | {e['prediction']} | **{e['verdict']}** | {e['detail']} |")

    # ---- suspicious
    sus = suspicious(dec, checks)
    print("\n## Suspected bugs / results that beat physics or earlier data\n")
    print("\n".join(f"- {s}" for s in sus) if sus else "none flagged")
    return 0 if ok_oct in (None, True) else 1


if __name__ == "__main__":
    raise SystemExit(main())
