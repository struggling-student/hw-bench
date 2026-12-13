#!/usr/bin/env python3
"""The burst test of the HBM-ceiling campaign (docs/HBM_CEILING.md, block ``burst``).

    PYTHONPATH=$PWD/src .venv/bin/python analysis/ceiling/burst.py data/raw/nocap/flat-nocap_burst-<UTC> [--out DIR]

Each launch runs ``stream_gap --burst ON,OFF,N``: N cycles of OFF seconds idle and ON seconds of passes, with perf
(``FAST_EVENTS``, nominal 10 ms, measured about 11.6 ms) and turbostat (10 ms) beside it.

Alignment (all measured, nothing assumed about start-up delays):

* perf counts on its own relative clock. In each cycle the controller traffic of socket 0 jumps from the idle level to
  the bursting level; the first perf interval of a cycle whose traffic exceeds half of the launch's median bursting
  level is that cycle's **onset**. The kernel records the start of every pass (``epoch0`` + ``starts_s``) and its
  cycle; the offset between the two clocks is the median over cycles of (perf onset end - kernel cycle start). The
  spread of that offset over the cycles is the alignment error, reported per launch.
* turbostat prints the time of day, the kernel's clock (CLOCK_REALTIME): no fitting needed.

Outputs (``--out``): ``burst_intervals.csv`` (every perf interval of every cycle, with its time since the cycle's
first pass), ``burst_passes.csv`` (every pass: useful GB/s, time since the cycle start), ``burst_turbostat.csv``,
``burst_bins.csv`` (medians over cycles and launches in 50 ms bins of time since onset, per configuration) and
``burst_alignment.csv``. Every value is measured; nothing here extrapolates.
"""

from __future__ import annotations

import argparse
import csv
import json
import statistics as st
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1] / "src"))
import launches as L  # noqa: E402
from hwbench import turbostat, uncore  # noqa: E402

BIN_S = 0.05


def cycle_starts(rec: dict) -> dict[int, float]:
    """Kernel time (s after epoch0) of the first pass of each cycle."""

    out: dict[int, float] = {}
    for start, cycle in zip(rec["starts_s"], rec["cycle"]):
        out.setdefault(cycle, start)
    return out


def onsets(rows: list[dict], cycles: int) -> list[float]:
    """perf time of the end of the first bursting interval of each cycle (traffic > half the bursting median)."""

    traffic = [r["ctrl_s0"] or 0.0 for r in rows]
    busy = sorted(traffic)[len(traffic) // 2:]
    level = 0.5 * st.median(busy) if busy else 0.0
    out, inside = [], False
    for r, x in zip(rows, traffic):
        if x > level and not inside:
            out.append(r["end"])
            inside = True
        elif x < 0.2 * level:
            inside = False
    return out[:cycles] if len(out) >= cycles else out


def launch(record: Path) -> dict:
    rec = L.load_records(record)[0]
    perf = L.sibling(record, ".perf.csv")
    text = L.read_text(perf)
    parsed = uncore.parse(text, L.EVENTS, started=True)
    rows = L.intervals(parsed)
    starts = cycle_starts(rec)
    n = len(starts)
    found = onsets(rows, n)
    if len(found) != n:
        raise ValueError(f"{record.name}: {len(found)} onsets in perf for {n} cycles")
    # perf onset (end of the first busy interval) ~ kernel cycle start + up to one interval.
    deltas = [found[c] - starts[c] for c in range(n)]
    offset = st.median(deltas)
    ts_path = L.sibling(record, ".turbostat.txt")
    ts_rows = turbostat.parse(L.read_text(ts_path)) if ts_path else []
    label = record.name[: -len(".json")]
    config = L.LABEL.match(label).group("config") if L.LABEL.match(label) else label
    on = rec["burst"]["on_s"]
    perf_out, pass_out, ts_out = [], [], []
    for c in range(n):
        t0 = starts[c]  # kernel time of the cycle's first pass
        for r in rows:
            k_end = r["end"] - offset  # this interval's end on the kernel clock
            since = k_end - t0
            if -1.0 <= since <= on + 1.0:
                perf_out.append(dict(config=config, label=label, cycle=c, since_s=since, seconds=r["seconds"],
                                     **{k: r[k] for k in ("ctrl_s0", "hbm_rd_s0", "hbm_wr_s0", "uncore_ghz_s0",
                                                          "pkg_w_s0", "clip_s0", "aperf_mhz_s0", "thermal_s0",
                                                          "pkg_w_s1", "ctrl_s1")}))
        for s, t, cy in zip(rec["starts_s"], rec["times_s"], rec["cycle"]):
            if cy == c:
                pass_out.append(dict(config=config, label=label, cycle=c, since_s=s - t0 + t / 2, seconds=t,
                                     kernel_gbs=rec["bytes_per_iter"] / t / 1e9))
        for r in ts_rows:
            if r["package"] != 0:
                continue
            since = r["t_end"] - (rec["epoch0"] + t0)
            if -1.0 <= since <= on + 1.0:
                ts_out.append(dict(config=config, label=label, cycle=c, since_s=since, uncore_mhz=r["uncore_mhz"],
                                   pkg_w=r["pkg_w"], bzy_mhz=r["bzy_mhz"], pkg_c=r["pkg_c"]))
    align = dict(config=config, label=label, cycles=n, offset_s=offset,
                 offset_spread_s=max(deltas) - min(deltas), interval_s=st.median(r["seconds"] for r in rows),
                 wrong=rec.get("wrong"), max_pkg_c=max((r["pkg_c"] for r in ts_rows if r["pkg_c"] is not None), default=None),
                 thermal_cycles=sum(r["thermal_s0"] or 0 for r in rows) + sum(r["thermal_s1"] or 0 for r in rows))
    return dict(perf=perf_out, passes=pass_out, turbostat=ts_out, align=align)


def bins(rows: list[dict], keys: list[str]) -> list[dict]:
    out = []
    for config in dict.fromkeys(r["config"] for r in rows):
        own = [r for r in rows if r["config"] == config]
        by: dict[int, list[dict]] = {}
        for r in own:
            by.setdefault(int((r["since_s"] + 1.0) // BIN_S), []).append(r)
        for b in sorted(by):
            group = by[b]
            row = dict(config=config, bin_start_s=round(b * BIN_S - 1.0, 3), n=len(group))
            for k in keys:
                row[k] = L.med(g.get(k) for g in group)
            out.append(row)
    return out


def write(path: Path, rows: list[dict]) -> None:
    if not rows:
        return
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("campaign", type=Path)
    p.add_argument("--out", type=Path)
    args = p.parse_args(argv)
    perf, passes, ts, align = [], [], [], []
    for record in sorted((args.campaign / "records").glob("burst_*.json")):
        r = launch(record)
        perf += r["perf"]
        passes += r["passes"]
        ts += r["turbostat"]
        align.append(r["align"])
    pb = bins(perf, ["ctrl_s0", "uncore_ghz_s0", "pkg_w_s0", "clip_s0", "aperf_mhz_s0"])
    kb = {(r["config"], r["bin_start_s"]): r for r in bins(passes, ["kernel_gbs"])}
    tb = {(r["config"], r["bin_start_s"]): r for r in bins(ts, ["uncore_mhz", "pkg_w", "bzy_mhz"])}
    for r in pb:
        r["kernel_gbs"] = kb.get((r["config"], r["bin_start_s"]), {}).get("kernel_gbs")
        r["ts_uncore_mhz"] = tb.get((r["config"], r["bin_start_s"]), {}).get("uncore_mhz")
        r["ts_pkg_w"] = tb.get((r["config"], r["bin_start_s"]), {}).get("pkg_w")
    if args.out:
        args.out.mkdir(parents=True, exist_ok=True)
        write(args.out / "burst_intervals.csv", perf)
        write(args.out / "burst_passes.csv", passes)
        write(args.out / "burst_turbostat.csv", ts)
        write(args.out / "burst_bins.csv", pb)
        write(args.out / "burst_alignment.csv", align)
    for a in align:
        print(f"{a['label']}: {a['cycles']} cycles, offset {a['offset_s']:.3f} s (spread {a['offset_spread_s'] * 1000:.1f} ms), "
              f"interval {a['interval_s'] * 1000:.1f} ms, wrong {a['wrong']}, max {a['max_pkg_c']} C, thermal cycles {a['thermal_cycles']}")

    def f(v, s):
        return "-" if v is None else format(v, s)

    for config in dict.fromkeys(r["config"] for r in pb):
        print(f"\n{config}: since onset | ctrl GB/s | kernel GB/s | uncore GHz (CHA) | UncMHz (turbostat) | pkg W | clip | core MHz")
        for r in pb:
            if r["config"] == config and -0.1 <= r["bin_start_s"] <= 2.6 and (int(round(r["bin_start_s"] * 20)) % 2 == 0 or r["bin_start_s"] < 0.6):
                print(f"  {r['bin_start_s']:+.2f} s | {f(r['ctrl_s0'], '.0f')} | {f(r['kernel_gbs'], '.0f')} | {f(r['uncore_ghz_s0'], '.2f')} "
                      f"| {f(r['ts_uncore_mhz'], '.0f')} | {f(r['pkg_w_s0'], '.0f')} | {f(r['clip_s0'] * 100 if r['clip_s0'] is not None else None, '.0f')}% "
                      f"| {f(r['aperf_mhz_s0'], '.0f')}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
