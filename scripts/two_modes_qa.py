#!/usr/bin/env python3
"""Quality report of one fetched two-mode block (data/raw/two_modes/<campaign>/), for the campaign log.

Prints, as Markdown: the block's status and stop record, tools missing, expected against written records,
accepted / rejected / error launches with their reasons, every launch's headline value with its telemetry
(controller / useful, package W per socket, PCU power clipping, uncore GHz, package temperature), the measured
launch time against the dry-run estimate, the drift anchor against the anchors of earlier blocks, and flags for
values that contradict physics or the protocol. Nothing is changed.

Measured launch time: the end of this launch's last window minus the end of the previous launch's (one
CLOCK_MONOTONIC on the node), so it holds the previous launch's collection and the gap, this launch's process start,
set-up (array or ring initialisation), residency read and windows. The first launch of a block has no predecessor
and gets none.

Usage: two_modes_qa.py CAMPAIGN_DIR [--earlier CAMPAIGN_DIR ...] [--threshold 0.05]
"""

from __future__ import annotations

import argparse
import json
import statistics as st
import sys
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from hwbench import two_modes  # noqa: E402

#: Launch-time gate of the smoke block (docs/TWO_MODES.md section 4): within 25% of the estimate.
TIME_TOLERANCE = 0.25
#: A read's controller bytes over useful bytes outside this band is a flag (background, prefetch or a counting error).
CTRL_BAND = (0.9, 1.1)
#: Package power above PL1 by more than this (W) while the PCU clips is a flag.
PL1_W = 350.0
PL1_SLACK_W = 15.0


def load_records(campaign: Path) -> list[dict[str, Any]]:
    records = []
    for path in sorted((campaign / "records").glob("*.json")):
        record = json.loads(path.read_text())
        record["_file"] = path.name
        records.append(record)
    return sorted(records, key=lambda r: r.get("order_index", 0))


def last_end(record: dict[str, Any]) -> int | None:
    ends = [r["samples"][-1]["end_ns"] for r in record.get("results") or [] if r.get("samples")]
    return max(ends) if ends else None


def anchors(campaign: Path) -> list[float]:
    return [r["summary"]["gbs"] for r in load_records(campaign)
            if r.get("summary", {}).get("question") == "anchor" and not r.get("rejected") and "gbs" in r["summary"]]


def fmt(value: Any, digits: int = 1) -> str:
    return "–" if value is None else f"{value:.{digits}f}"


def report(campaign: Path, earlier: list[Path], threshold: float) -> int:
    meta = json.loads((campaign / "campaign.json").read_text())
    block = meta["block"]
    markers = [m for m in ("COMPLETED", "STOPPED", "ABORT_THERMAL", "FAILED") if (campaign / m).exists()]
    print(f"## QA {campaign.name}")
    print(f"- block `{block}`, job {meta.get('slurm_job_id')}, node {meta.get('node')}, "
          f"mode {meta['mode']['memory_mode']}/{meta['mode']['numa_mode']}, status {', '.join(markers) or 'none'}")
    for marker in markers[1:] if markers[:1] == ["COMPLETED"] else markers:
        if marker != "COMPLETED":
            print(f"- **{marker}**: {(campaign / marker).read_text().strip()[-600:]}")
    print(f"- tools missing: {', '.join(meta.get('tools_missing') or []) or 'none'}")
    records = load_records(campaign)
    expected = meta["expected_records"]
    written = {r["_file"][:-5] for r in records}
    missing = [name for name in expected if name not in written]
    accepted = [r for r in records if r.get("summary") and not r.get("rejected") and not r.get("error")]
    rejected = [r for r in records if r.get("rejected")]
    errors = [r for r in records if r.get("error")]
    print(f"- records {len(records)} of {len(expected)} expected; accepted {len(accepted)}, rejected {len(rejected)}, "
          f"error {len(errors)}; not run {len(missing)}")
    for r in rejected:
        print(f"  - rejected `{r['_file']}`: {r['rejected']}")
    for r in errors:
        print(f"  - error `{r['_file']}`: {r['error'][:300]}")

    cases = {c["name"]: c for c in meta["cases"]}
    flags: list[str] = []
    print()
    print("| # | launch | value | ctrl/useful | pkg W s0 / s1 | clip s0 | uncore GHz s0 | temp C | time s (est) |")
    print("| --- | --- | --- | --- | --- | --- | --- | --- | --- |")
    ends = [last_end(r) for r in records]
    ratios = []
    for i, r in enumerate(records):
        s = r.get("summary") or {}
        name = r["_file"][:-5]
        case = cases.get(r["case"]["name"], r["case"])
        est = two_modes.estimate_seconds(case)
        measured = None
        if i > 0 and ends[i] is not None and ends[i - 1] is not None:
            measured = (ends[i] - ends[i - 1]) / 1e9
            ratios.append((name, measured, est))
        if s.get("result") == "latency_ns":
            value = f"{fmt(s.get('latency_ns'))} ns"
        elif "gbs" in s:
            value = f"{fmt(s['gbs'])} GB/s"
        else:
            value = "rejected" if r.get("rejected") else "error"
        ratio = s.get("controller_over_useful")
        w0, w1 = s.get("ts_pkg_power_w_s0", s.get("pkg_power_w_s0")), s.get("ts_pkg_power_w_s1", s.get("pkg_power_w_s1"))
        clip = s.get("pcu_power_limit_frac_s0")
        print(f"| {i + 1} | `{name}` | {value} | {fmt(ratio, 3)} | {fmt(w0, 0)} / {fmt(w1, 0)} | "
              f"{fmt(None if clip is None else 100 * clip, 0)}% | {fmt(s.get('uncore_ghz_s0'), 2)} | "
              f"{fmt(s.get('ts_pkg_temp_c'), 0)} | {fmt(measured, 1)} ({est:.0f}) |")
        kinds = {m["kind"] for m in case.get("members", [])}
        if ratio is not None and kinds == {"read"} and not (CTRL_BAND[0] <= ratio <= CTRL_BAND[1]):
            flags.append(f"`{name}`: controller/useful {ratio:.3f} outside {CTRL_BAND} for a read")
        if w0 is not None and clip and clip > 0.5 and w0 > PL1_W + PL1_SLACK_W:
            flags.append(f"`{name}`: socket 0 at {w0:.0f} W while clipped (PL1 {PL1_W:.0f} W)")
        if (s.get("pcu_thermal_limit_frac") or 0) > 0:
            flags.append(f"`{name}`: PCU thermal-limit cycles {s['pcu_thermal_limit_frac']:.3f}")
    print()
    if ratios:
        off = [(n, m, e) for n, m, e in ratios if abs(m / e - 1) > TIME_TOLERANCE]
        measured_total = sum(m for _, m, _ in ratios)
        estimated_total = sum(e for _, _, e in ratios)
        print(f"- launch time: measured {measured_total / 60:.1f} min against estimated {estimated_total / 60:.1f} min "
              f"over {len(ratios)} launches (ratio {measured_total / estimated_total:.2f}); "
              f"{len(off)} launch(es) outside ±{TIME_TOLERANCE:.0%}"
              + (": " + ", ".join(f"`{n}` {m:.1f}/{e:.0f} s" for n, m, e in off[:8]) if off else ""))
    mine = anchors(campaign)
    if mine:
        print(f"- drift anchor (56-core HBM read, socket 0): {', '.join(f'{v:.1f}' for v in mine)} GB/s")
        for other in earlier:
            theirs = anchors(other)
            if theirs:
                ratio = st.median(mine) / st.median(theirs)
                verdict = "within" if abs(ratio - 1) <= threshold else "**outside**"
                print(f"  - against `{other.name}` {st.median(theirs):.1f}: ratio {ratio:.3f}, {verdict} ±{threshold:.0%}")
    temps = [r["summary"].get("ts_pkg_temp_c") for r in accepted if r["summary"].get("ts_pkg_temp_c") is not None]
    if temps:
        print(f"- package temperature (median per launch): max {max(temps):.0f} C (stop at 77 C)")
    print(f"- flags: {len(flags)}")
    for flag in flags:
        print(f"  - {flag}")
    return 0


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("campaign", type=Path)
    p.add_argument("--earlier", type=Path, nargs="*", default=[])
    p.add_argument("--threshold", type=float, default=0.05)
    args = p.parse_args(argv)
    return report(args.campaign, args.earlier, args.threshold)


if __name__ == "__main__":
    raise SystemExit(main())
