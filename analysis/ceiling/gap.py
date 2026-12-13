#!/usr/bin/env python3
"""Gap decomposition: from one socket's measured HBM bandwidth to Intel's "up to 1 TB/s" (HBM_CEILING.md §3).

    PYTHONPATH=$PWD/src .venv/bin/python analysis/ceiling/gap.py [--raw data/raw/nocap] [--csv OUT]

A multiplicative bridge in controller GB/s of one socket, each step labelled measured or estimated. It is one
ordering of three steps that interact; ``orderings`` gives every step's factor in all six orders.

1. **measured, node 14**: 56-core HBM read, random data, Quadrant, 350 W (`mix_read_random`);
2. **traffic mix, measured, node 14, same block**: Copy-shaped traffic (1 read : 1 NT write, `mix_k1nt_random`);
3. **clustering mode, measured on node 13, confounded** (SNC4, the other node of this study): Copy with ordinary
   AVX-512 stores, 4 domains x 14 cores on local HBM, random. Value from the SNC4 campaign's own reduction
   (`two_modes_analysis.case_table`). Node 13 differs in more than the clustering mode: cpufreq driver
   (acpi-cpufreq, schedutil), EPB 6, packages at 363 W rather than 349 W, cores at 1.43-1.6 GHz rather than
   1.8-2.1 GHz, and ordinary rather than NT stores (2% on node 14). Slower cores raise kappa by 2-5% on node 14
   (burst block, same uncore clock), so up to 5% of the step may be the core clock (``CORE_CLOCK_KAPPA``);
4. **uncore clock to its 2.5 GHz maximum, estimated**: the model range of ``model.estimate`` (kappa of the 350 W
   launches, kappa of the burst intervals, burst least squares per data pattern), carried to SNC4 as ratios.

Mesh or HBM-device limits above 2.02 GHz cannot be separated from step 4 with this data.
"""

from __future__ import annotations

import argparse
import csv
import itertools
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import levers  # noqa: E402
import model  # noqa: E402

ROOT = HERE.parents[1]
FULL_CORES = 56
UNCORE_MAX_GHZ = 2.5
# SNC4 node 13, 56-core local-HBM read, random, 4 domains x 14 cores (same reduction, 3 launches). The block's
# drift anchors of the same configuration read 697.0 / 698.6 useful at 1.715 / 1.719 GHz (kappa about 406).
SNC4_READ = dict(campaign="snc4-twomodes_q3a-20261213T170631Z", case="q3_read_hbm_k14_d4_spread_random",
                 useful_gbs=691.41, ctrl_gbs=687.11, uncore_ghz=1.7378, pkg_w=363.2)
# SNC4 node 13, 56-core local-HBM Copy (ordinary stores), random; see the module docstring for the source.
SNC4_COPY = dict(campaign="snc4-twomodes_q1-20261213T180300Z", case="q1_copy_hbm_k14_d4_random", launches=3,
                 useful_gbs=759.83, useful_low=755.97, useful_high=761.81, ctrl_gbs=756.26, uncore_ghz=1.5967,
                 pkg_w=362.9, clip=1.0)
# Reference lines, each by its source and counting basis (none of them is a controller-byte measurement of this node)
REFERENCES = {"Intel 'up to' 1 TB/s (product page)": 1000.0, "HMAT bandwidth (firmware descriptor)": 869.0,
              "Reguly et al. (benchmark, other system)": 820.0, "HBM2e interface (4 x 409.6, nominal)": 1638.4}
# Up to this share of the SNC4 kappa may come from node 13's slower cores (node 14 burst block: +2-5% at equal uncore)
CORE_CLOCK_KAPPA = 0.95
# Concurrency check for reads (derived): 28 cores at 2.0 GHz uncore deliver 13.5 GB/s per core (cores block); 56
# cores at the same per-core rate, i.e. the same lines in flight and the same loaded latency, carry 56 x 13.5.
PER_CORE_GBS_28 = 13.5


def ranges(raw: Path) -> dict[str, dict]:
    """Model range at 2.5 GHz of node 14's read and Copy-shaped (k1 NT) points (``model.estimate``)."""

    camps = levers.campaigns(raw)
    sources = [d for b in ("anchor", "sustained", "mix", "cores", "conc", "pages") for d in camps.get(b, [])]
    points = model.launch_points(sources)
    bursts = sorted(d for d in raw.glob("flat-nocap_burst-2026121[3-9]T*") if (d / "COMPLETED").exists())
    if bursts:
        points += model.burst_points(bursts[0])
    return {"read": model.estimate(points, "read"), "copy": model.estimate(points, "mix k1 nt")}


def states(raw: Path) -> dict[tuple[str, str], tuple[float, float]]:
    """(mode, shape) -> (controller GB/s, uncore GHz) of the four measured corners."""

    rows = {r["config"]: r for r in levers.table(raw) if r.get("useful_gbs")}
    read, copy_nt = rows["mix_read_random"], rows["mix_k1nt_random"]
    return {("Quadrant", "read"): (read["ctrl_s0"], read["uncore_ghz_s0"]),
            ("Quadrant", "Copy"): (copy_nt["ctrl_s0"], copy_nt["uncore_ghz_s0"]),
            ("SNC4", "read"): (SNC4_READ["ctrl_gbs"], SNC4_READ["uncore_ghz"]),
            ("SNC4", "Copy"): (SNC4_COPY["ctrl_gbs"], SNC4_COPY["uncore_ghz"])}


def orderings(corners: dict[tuple[str, str], tuple[float, float]]) -> list[dict]:
    """Factor of each step (traffic shape, clustering mode, uncore to 2.5 GHz proportionally) in all six orders."""

    def value(mode: str, shape: str, clocked: bool) -> float:
        ctrl, ghz = corners[(mode, shape)]
        return ctrl * (UNCORE_MAX_GHZ / ghz if clocked else 1.0)

    out = []
    for order in itertools.permutations(("shape", "mode", "clock")):
        state = dict(mode="Quadrant", shape="read", clock=False)
        row = dict(order=" -> ".join(order))
        for step in order:
            before = value(state["mode"], state["shape"], state["clock"])
            state.update(shape="Copy") if step == "shape" else state.update(mode="SNC4") if step == "mode" \
                else state.update(clock=True)
            row[step] = value(state["mode"], state["shape"], state["clock"]) / before
        out.append(row)
    return out


def bridge(raw: Path) -> list[dict]:
    corners = states(raw)
    rng = ranges(raw)
    (base, base_ghz), (copy_ctrl, copy_ghz) = corners[("Quadrant", "read")], corners[("Quadrant", "Copy")]
    steps = [dict(step="Quadrant, 56-core read, 350 W (node 14)", label="measured", ctrl_gbs=base, factor=1.0,
                  uncore_ghz=base_ghz),
             dict(step="+ Copy-shaped traffic (1 read : 1 NT write)", label="measured", factor=copy_ctrl / base,
                  ctrl_gbs=copy_ctrl, uncore_ghz=copy_ghz),
             dict(step="+ SNC4 clustering (node 13, ordinary-store Copy, 363 W, slower cores)",
                  label="measured, other node, confounded", factor=SNC4_COPY["ctrl_gbs"] / copy_ctrl,
                  ctrl_gbs=SNC4_COPY["ctrl_gbs"], uncore_ghz=SNC4_COPY["uncore_ghz"])]
    clock = UNCORE_MAX_GHZ / SNC4_COPY["uncore_ghz"]
    top = SNC4_COPY["ctrl_gbs"] * clock
    lo_r = rng["copy"]["ratio_lo"] * CORE_CLOCK_KAPPA
    steps.append(dict(step="+ uncore at 2.5 GHz (no power clip)", label="estimated", factor=clock, ctrl_gbs=top,
                      low=top * lo_r, high=top, uncore_ghz=UNCORE_MAX_GHZ))
    for mode, shape in corners:
        ctrl, ghz = corners[(mode, shape)]
        r = rng["read" if shape == "read" else "copy"]
        lo_ratio = r["ratio_lo"] * (CORE_CLOCK_KAPPA if mode == "SNC4" else 1.0)
        at = ctrl * UNCORE_MAX_GHZ / ghz
        kappa = ctrl / ghz
        name = f"{mode} {shape}"
        steps.append(dict(step=f"({name} at 2.5 GHz)", label="estimated", ctrl_gbs=at, low=at * lo_ratio, high=at,
                          uncore_ghz=UNCORE_MAX_GHZ, kappa=kappa))
        steps.append(dict(step=f"uncore GHz needed for 1,000 GB/s: {name}", label="estimated", ctrl_gbs=1000.0,
                          uncore_ghz=1000.0 / kappa, low=1000.0 / kappa, high=1000.0 / (kappa * lo_ratio),
                          kappa=kappa))
    steps.append(dict(step="(concurrency check, read: 56 cores at the 28-core per-core rate)", label="derived",
                      ctrl_gbs=FULL_CORES * PER_CORE_GBS_28, uncore_ghz=None))
    return steps


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--raw", type=Path, default=ROOT / "data/raw/nocap")
    p.add_argument("--csv", type=Path)
    args = p.parse_args(argv)
    steps = bridge(args.raw)
    orders = orderings(states(args.raw))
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
        spec = ".2f" if s["step"].startswith("uncore GHz needed") else ".0f"
        rng = f" [{s['low']:{spec}}–{s['high']:{spec}}]" if s.get("low") else ""
        ghz = "" if s.get("uncore_ghz") is None else f"{s['uncore_ghz']:.2f}"
        print(f"| {s['step']} | {s['label']} | {fac} | {s['ctrl_gbs']:.0f}{rng} | {ghz} |")
    print("\n| order | traffic shape | clustering mode | uncore to 2.5 GHz |\n| --- | ---: | ---: | ---: |")
    for o in orders:
        print(f"| {o['order']} | × {o['shape']:.3f} | × {o['mode']:.3f} | × {o['clock']:.3f} |")
    print("\nreference lines: " + "; ".join(f"{k} {v:.0f}" for k, v in REFERENCES.items()))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
