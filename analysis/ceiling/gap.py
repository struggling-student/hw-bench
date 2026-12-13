#!/usr/bin/env python3
"""Gap decomposition: from one socket's measured HBM bandwidth to Intel's "up to 1 TB/s" (HBM_CEILING.md §3).

    PYTHONPATH=$PWD/src .venv/bin/python analysis/ceiling/gap.py [--raw data/raw/nocap] [--csv OUT]

A multiplicative bridge in controller GB/s of one socket, each step labelled measured or estimated:

1. **measured, node 14**: 56-core HBM read, random data, Quadrant, 350 W (`cores_56_close`, same day as the levers);
2. **traffic mix, measured, node 14**: Copy-shaped traffic (1 read : 1 NT write, random, `mix_k1nt_random`);
3. **clustering mode, measured on node 13** (SNC4, the other node of this study; different OS power state: cpufreq
   driver, EPB 6): Copy, ordinary AVX-512 stores, 4 domains x 14 cores on local HBM, random. Value from the SNC4
   campaign's own reduction (`two_modes_analysis.case_table`) of `snc4-twomodes_q1-20261213T180300Z`, 3 launches;
   the step lands on the measured SNC4 value, so its factor also holds the store-type difference (NT against
   ordinary stores: 2% on node 14) and the node difference;
4. **uncore clock to its 2.5 GHz maximum, estimated**: controller GB/s scales with the uncore clock at the step-3
   kappa (proportional line through the origin). The 56-core line is measured only up to 2.02 GHz; above it the
   proportionality is an assumption. Range: the spread between fit forms for node 14's Copy points (``model.py``:
   proportional on launch points, least squares on launch points, proportional on burst intervals).

Mesh or HBM-device limits above 2.02 GHz cannot be separated from step 4 with this data: they are the "unexplained"
part if a real 2.5 GHz measurement ever falls short of step 4.
"""

from __future__ import annotations

import argparse
import csv
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import levers  # noqa: E402
import model  # noqa: E402

ROOT = HERE.parents[1]
UNCORE_MAX_GHZ = 2.5
# SNC4 node 13, 56-core local-HBM read, random (same reduction, q1/q3 anchor case, 3 launches)
SNC4_READ = dict(case="q1_read_hbm_k14_d4_random", useful_gbs=691.41, ctrl_gbs=687.11, uncore_ghz=1.7378)
# SNC4 node 13, 56-core local-HBM Copy (ordinary stores), random; see the module docstring for the source.
SNC4_COPY = dict(campaign="snc4-twomodes_q1-20261213T180300Z", case="q1_copy_hbm_k14_d4_random", launches=3,
                 useful_gbs=759.83, useful_low=755.97, useful_high=761.81, ctrl_gbs=756.26, uncore_ghz=1.5967,
                 pkg_w=362.9, clip=1.0)
REFERENCES = {"Intel 'up to' 1 TB/s": 1000.0, "HMAT bandwidth (firmware)": 869.0, "Reguly et al.": 820.0,
              "HBM2e interface (4 x 409.6)": 1638.4}


def fit_spread(raw: Path) -> tuple[float, float]:
    """Relative low/high of the 2.5 GHz value over fit forms for node 14's Copy-shaped (k1 NT) points."""

    camps = levers.campaigns(raw)
    points = model.launch_points(camps.get("mix", []))
    bursts = sorted(d for d in raw.glob("flat-nocap_burst-2026121[3-9]T*") if (d / "COMPLETED").exists())
    if bursts:
        points += model.burst_points(bursts[0])
    launch = model.fit([q for q in points if q["source"] == "launch" and q["family"] == "mix k1 nt"])
    burst = model.fit([q for q in points if q["source"] == "burst" and q["family"] == "mix k1 nt"])
    base = launch["at_target_kappa"]
    ratios = [1.0] + [v / base for v in (launch.get("at_target_ols"), burst.get("at_target_kappa")) if v]
    return min(ratios), max(ratios)


def bridge(raw: Path) -> list[dict]:
    rows = {r["config"]: r for r in levers.table(raw) if r.get("useful_gbs")}
    read, copy_nt = rows["cores_56_close"], rows["mix_k1nt_random"]
    steps = []
    base = read["ctrl_s0"]
    steps.append(dict(step="Quadrant, 56-core read, 350 W (node 14)", label="measured", ctrl_gbs=base, factor=1.0,
                      uncore_ghz=read["uncore_ghz_s0"]))
    steps.append(dict(step="+ Copy-shaped traffic (1 read : 1 NT write)", label="measured",
                      factor=copy_nt["ctrl_s0"] / base, ctrl_gbs=copy_nt["ctrl_s0"], uncore_ghz=copy_nt["uncore_ghz_s0"]))
    steps.append(dict(step="+ SNC4 clustering (node 13, ordinary-store Copy)", label="measured, other node",
                      factor=SNC4_COPY["ctrl_gbs"] / copy_nt["ctrl_s0"], ctrl_gbs=SNC4_COPY["ctrl_gbs"],
                      uncore_ghz=SNC4_COPY["uncore_ghz"]))
    clock = UNCORE_MAX_GHZ / SNC4_COPY["uncore_ghz"]
    lo, hi = fit_spread(raw)
    top = SNC4_COPY["ctrl_gbs"] * clock
    steps.append(dict(step="+ uncore at 2.5 GHz (no power clip)", label="estimated", factor=clock, ctrl_gbs=top,
                      low=top * lo, high=top * hi, uncore_ghz=UNCORE_MAX_GHZ))
    for name, ctrl, ghz in (("Quadrant read", base, read["uncore_ghz_s0"]),
                            ("Quadrant Copy", copy_nt["ctrl_s0"], copy_nt["uncore_ghz_s0"]),
                            ("SNC4 read", SNC4_READ["ctrl_gbs"], SNC4_READ["uncore_ghz"]),
                            ("SNC4 Copy", SNC4_COPY["ctrl_gbs"], SNC4_COPY["uncore_ghz"])):
        at = ctrl * UNCORE_MAX_GHZ / ghz
        steps.append(dict(step=f"({name} at 2.5 GHz)", label="estimated", ctrl_gbs=at, low=at * lo, high=at * hi,
                          uncore_ghz=UNCORE_MAX_GHZ, kappa=ctrl / ghz))
        steps.append(dict(step=f"uncore GHz needed for 1,000 GB/s: {name}", label="estimated", ctrl_gbs=1000.0,
                          uncore_ghz=1000.0 * ghz / ctrl, kappa=ctrl / ghz))
    return steps


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--raw", type=Path, default=ROOT / "data/raw/nocap")
    p.add_argument("--csv", type=Path)
    args = p.parse_args(argv)
    steps = bridge(args.raw)
    if args.csv:
        with args.csv.open("w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=["step", "label", "factor", "ctrl_gbs", "low", "high", "uncore_ghz", "kappa"],
                               extrasaction="ignore")
            w.writeheader()
            w.writerows(steps)
    print("| step | label | factor | ctrl GB/s | uncore GHz |")
    print("| --- | --- | ---: | ---: | ---: |")
    for s in steps:
        fac = f"× {s['factor']:.3f}" if s.get("factor") else ""
        rng = f" [{s['low']:.0f}–{s['high']:.0f}]" if s.get("low") else ""
        print(f"| {s['step']} | {s['label']} | {fac} | {s['ctrl_gbs']:.0f}{rng} | {s['uncore_ghz']:.2f} |")
    print("\nreference lines: " + "; ".join(f"{k} {v:.0f}" for k, v in REFERENCES.items()))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
