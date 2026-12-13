#!/usr/bin/env python3
"""Per-launch reduction of counted ``stream_gap`` launches (HBM-ceiling campaign, docs/HBM_CEILING.md).

    PYTHONPATH=$PWD/src .venv/bin/python analysis/ceiling/launches.py data/raw/nocap/<campaign> [...] [--csv OUT]

One row per launch (``records/<label>.json`` with its ``.perf.csv.gz`` and ``.turbostat.txt.gz``):

* ``kernel_gbs``: useful (modelled) bytes, ``bytes_per_iter`` over the median pass time after the first pass
  (the E6/E7 convention); ``best_gbs`` the fastest pass. For a launch of several processes (``<label>.p<i>.json``)
  the processes' rates are summed only over their common time span (see ``process_rates``).
* ``ctrl_gbs_s0``: controller bytes of socket 0, HBM CAS x 32 B + DDR CAS x 64 B (read + write), and the split by
  tier and direction; ``ctrl_gbs_s1`` the same for socket 1.
* clocks and power: uncore GHz (CHA clockticks), package and DRAM W (RAPL), PCU power-limit share, thermal-limit
  cycles; busy core MHz and the hottest package from turbostat; with FAST_EVENTS sessions also APERF/MPERF.

All perf quantities are medians over the **steady intervals**: inside the steady window (first 2 s and last 0.5 s of
the counted period excluded, as ``scripts/nocap_check.py``), with socket-0 controller traffic at least 0.8 of the
launch's highest interval (the kernel phase, so initialisation and verification are left out), edges dropped.

Acceptance (``accepted`` = 1, else ``reasons``): the record parses, ``wrong`` = 0, at least 15 steady intervals
(1.5 s at 100 ms), every steady interval counted, zero PCU thermal-limit cycles in them, package below 77 C, and
socket 1 carries less than 5 GB/s of controller traffic when only socket 0 is bound (another user's traffic).
"""

from __future__ import annotations

import argparse
import csv
import gzip
import json
import re
import statistics as st
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "src"))
from hwbench import turbostat, uncore  # noqa: E402

SKIP_START_S = 2.0
SKIP_END_S = 0.5
FLOOR = 0.8
MIN_INTERVALS = 15
STOP_C = 77.0
TSC_MHZ = 1900.0
EVENTS = {**uncore.BASE_EVENTS, **uncore.FAST_EVENTS}


def read_text(path: Path) -> str:
    data = path.read_bytes()
    if path.suffix == ".gz":
        data = gzip.decompress(data)
    return data.decode(errors="replace")


def med(values):
    values = [v for v in values if v is not None]
    return st.median(values) if values else None


def time_mean(rows: list[dict], key: str) -> float | None:
    """Time-weighted mean of a per-interval rate: bytes over time for GB/s, energy over time for W."""

    pairs = [(r[key], r["seconds"]) for r in rows if r.get(key) is not None and r["seconds"] > 0]
    total = sum(t for _, t in pairs)
    return sum(v * t for v, t in pairs) / total if total else None


def intervals(parsed: dict) -> list[dict]:
    """Per-interval rates of both sockets (interval j spans times[j-1]..times[j]; j = 0 uses the median step)."""

    times = parsed["times"]
    if len(times) < 2:
        return []
    step = st.median(b - a for a, b in zip(times, times[1:]))
    out = []
    for j, end in enumerate(times):
        start = times[j - 1] if j else end - step
        dt = end - start
        row = dict(index=j, start=start, end=end, seconds=dt)
        for socket in ("0", "1"):
            c = parsed["counts"].get(socket, {})

            def get(name):
                column = c.get(name)
                return None if column is None or j >= len(column) else column[j]

            parts = {}
            for tier, cas in (("hbm", uncore.HBM_CAS_BYTES), ("ddr", uncore.DDR_CAS_BYTES)):
                for d in ("rd", "wr"):
                    v = get(f"{tier}_cas_{d}")
                    parts[f"{tier}_{d}"] = None if v is None else v * cas / dt / 1e9
            known = [v for v in parts.values() if v is not None]
            row[f"ctrl_s{socket}"] = sum(known) if len(known) == 4 else None
            for k, v in parts.items():
                row[f"{k}_s{socket}"] = v
            e, ram, cha = get("energy_pkg_j"), get("energy_ram_j"), get("cha_clockticks")
            row[f"pkg_w_s{socket}"] = None if e is None else e / dt
            row[f"ram_w_s{socket}"] = None if ram is None else ram / dt
            row[f"uncore_ghz_s{socket}"] = None if cha is None else cha / dt / 1e9
            pcu, lim, th = get("pcu_clockticks"), get("pcu_power_limit_cycles"), get("pcu_thermal_limit_cycles")
            row[f"clip_s{socket}"] = None if not pcu or lim is None else lim / pcu
            row[f"thermal_s{socket}"] = th
            ap, mp = get("aperf"), get("mperf")
            row[f"aperf_mhz_s{socket}"] = None if not mp or ap is None else TSC_MHZ * ap / mp
        out.append(row)
    return out


def steady(rows: list[dict], skip_start: float = SKIP_START_S, skip_end: float = SKIP_END_S,
           floor: float = FLOOR, kernel: tuple[float, float] | None = None) -> list[dict]:
    """Steady intervals: ``skip_start`` s after the start and ``skip_end`` s before the end, traffic >= floor x max.

    ``kernel`` is the common span of the measured processes' timed passes on the perf clock (seconds after perf
    started). Without it the window is counted from the first perf interval, which is right only when perf and the
    kernel start together: blocks with a synchronized start (``heat``, ``tiers``) start their kernels 5 s after perf.
    """
    if not rows:
        return []
    origin, last = rows[0]["start"], rows[-1]["end"]
    if kernel is not None:
        origin, last = max(origin, kernel[0]), min(last, kernel[1])
    window = [r for r in rows if r["start"] >= origin + skip_start and r["end"] <= last - skip_end]
    if kernel is not None:
        # The kernel's own span is known: every interval in it is load. A traffic floor would drop the low half of
        # an oscillating trace and bias every average upwards (by 1-3.5% in the split and mix launches).
        return window
    top = max((r["ctrl_s0"] or 0.0) for r in window) if window else 0.0
    if top <= 0:
        return []
    phase = [r for r in window if (r["ctrl_s0"] or 0.0) >= floor * top]
    return phase[1:-1]


def turbostat_summary(path: Path | None) -> dict:
    if path is None:
        return {}
    rows = turbostat.parse(read_text(path))
    out = {}
    temps = [r["pkg_c"] for r in rows if r["pkg_c"] is not None]
    out["max_pkg_c"] = max(temps) if temps else None
    for p in (0, 1):
        own = [r for r in rows if r["package"] == p]
        pw = [r["pkg_w"] for r in own if r["pkg_w"] is not None]
        # The loaded intervals of socket 0: package power within 10% of its launch maximum.
        top = max(pw) if pw else None
        loaded = [r for r in own if top and r["pkg_w"] is not None and r["pkg_w"] >= 0.9 * top] if p == 0 else own
        out[f"bzy_mhz_s{p}"] = med(r["bzy_mhz"] for r in loaded)
        out[f"ts_uncore_mhz_s{p}"] = med(r["uncore_mhz"] for r in loaded)
    return out


def sibling(record: Path, suffix: str) -> Path | None:
    stem = record.name[: -len(".json")]
    for name in (f"{stem}{suffix}.gz", f"{stem}{suffix}"):
        if (record.parent / name).exists():
            return record.parent / name
    return None


def load_records(path: Path) -> list[dict]:
    """A record file holds one JSON object per process line (one for single-process launches)."""

    out = []
    for line in path.read_text().splitlines():
        line = line.strip()
        if line.startswith("{"):
            out.append(json.loads(line))
    return out


def pass_rate(r: dict) -> tuple[float | None, float | None]:
    times = r.get("times_s") or []
    if len(times) < 2:
        return None, None
    rest = sorted(times[1:])
    m = rest[(len(rest) - 1) // 2]  # the lower median, as stream_gap prints median_gbs
    return r["bytes_per_iter"] / m / 1e9, r["bytes_per_iter"] / rest[0] / 1e9


def steady_rate(r: dict, skip_start: float = SKIP_START_S, skip_end: float = SKIP_END_S) -> float | None:
    """Useful GB/s as bytes over time of the passes inside the steady window (the throughput, not a median).

    The window is the one of the perf intervals: passes that start at least ``skip_start`` s after the first pass
    and end at least ``skip_end`` s before the last one ends. Launches with fewer than 3 such passes use every pass
    after the first. Per-pass rates of 10-15 ms passes are skewed (a slow tail), so their median overstates the
    throughput by up to about 3% (HBM_CEILING.md section 2.6); this mean is the quantity compared with controller
    bytes.
    """

    times, starts = r.get("times_s") or [], r.get("starts_s") or []
    if len(times) < 2:
        return None
    if len(starts) != len(times):
        rest = times[1:]
        return r["bytes_per_iter"] * len(rest) / sum(rest) / 1e9
    t0, end = starts[0], starts[-1] + times[-1]
    idx = [i for i in range(1, len(times)) if starts[i] - t0 >= skip_start and starts[i] + times[i] <= end - skip_end]
    if len(idx) < 3:
        idx = list(range(1, len(times)))
    return r["bytes_per_iter"] * len(idx) / sum(times[i] for i in idx) / 1e9


def span(r: dict) -> tuple[float, float] | None:
    """(start, end) of a process's timed passes on CLOCK_REALTIME, from epoch0 and its pass starts and times."""

    e0 = r.get("epoch0")
    if e0 is None:
        return None
    if r.get("kernel") == "spin":
        return e0, e0 + float(r.get("seconds", 0.0))
    starts, times = r.get("starts_s") or [], r.get("times_s") or []
    if not starts or len(starts) != len(times):
        return None
    return e0 + starts[0], e0 + starts[-1] + times[-1]


def kernel_window(record: Path, memory: list[dict]) -> tuple[float, float] | None:
    """Common span of the memory processes' passes, in seconds after perf started (from ``.launch_epoch``)."""

    stamp = record.with_name(record.name[: -len(".json")] + ".launch_epoch")
    if not stamp.exists():
        return None
    epoch = float(stamp.read_text().split()[0])
    spans = [s for s in (span(r) for r in memory) if s]
    if not spans:
        return None
    return max(s[0] for s in spans) - epoch, min(s[1] for s in spans) - epoch


def overlap(recs: list[dict]) -> float | None:
    """Common span of all processes over the longest one (1.0 = they ran over exactly the same time)."""

    spans = [span(r) for r in recs]
    if any(s is None for s in spans):
        return None
    common = min(e for _, e in spans) - max(s for s, _ in spans)
    longest = max(e - s for s, e in spans)
    return max(common, 0.0) / longest if longest > 0 else None


LABEL = re.compile(r"^(?P<config>.+?)_r(?P<rep>\d+)$")


def summarize(record: Path, campaign: str, one_socket: bool = True) -> dict:
    label = record.name[: -len(".json")]
    m = LABEL.match(label)
    row: dict = dict(campaign=campaign, label=label, config=m.group("config") if m else label,
                     rep=int(m.group("rep")) if m else 1)
    reasons = []
    memory: list[dict] = []
    try:
        recs = load_records(record)
    except (OSError, json.JSONDecodeError) as error:
        recs = []
        reasons.append(f"record unreadable: {error}")
    if not recs:
        reasons.append("no record")
    else:
        memory = [x for x in recs if x.get("kernel") != "spin"]
        r = memory[0] if memory else recs[0]
        for key in ("kernel", "variant", "store", "init", "threads", "elements", "anon_huge_kb", "thp", "streams",
                    "width", "pf_lines", "pf_hint"):
            row[key] = r.get(key)
        row["processes"] = len(recs)
        row["spin"] = ",".join(str(x.get("spin")) for x in recs if x.get("kernel") == "spin")
        rates = [pass_rate(x) for x in memory]
        ok = bool(rates) and all(k is not None for k, _ in rates)
        row["kernel_gbs"] = sum(k for k, _ in rates) if ok else None
        useful = [steady_rate(x) for x in memory]
        row["useful_gbs"] = sum(useful) if useful and all(u is not None for u in useful) else None
        row["best_gbs"] = sum(b for _, b in rates) if ok else None
        for i, (k, _) in enumerate(rates):
            row[f"kernel_gbs_p{i}"] = k
        row["wrong"] = sum(int(x.get("wrong", 0)) for x in recs)
        row["passes"] = sum(len(x.get("times_s") or []) for x in memory)
        if row["wrong"]:
            reasons.append(f"wrong elements: {row['wrong']}")
        if len(recs) > 1:
            row["overlap"] = overlap(recs)
            if row["overlap"] is None or row["overlap"] < 0.95:
                reasons.append(f"processes overlap {row['overlap']}")
            late = [x.get("late_start_s") for x in recs if x.get("late_start_s")]
            if late:
                reasons.append(f"late start {max(late):.3f} s")
    perf = sibling(record, ".perf.csv")
    if perf is None:
        reasons.append("no perf session")
        steady_rows = []
    else:
        parsed = uncore.parse(read_text(perf), EVENTS, started="Events enabled" not in read_text(perf))
        steady_rows = steady(intervals(parsed), kernel=kernel_window(record, memory))
    row["steady_intervals"] = len(steady_rows)
    if len(steady_rows) < MIN_INTERVALS:
        reasons.append(f"{len(steady_rows)} steady intervals (< {MIN_INTERVALS})")
    for key in ("ctrl_s0", "ctrl_s1", "hbm_rd_s0", "hbm_wr_s0", "ddr_rd_s0", "ddr_wr_s0", "pkg_w_s0", "pkg_w_s1",
                "ram_w_s0", "ram_w_s1", "uncore_ghz_s0", "uncore_ghz_s1", "clip_s0", "clip_s1", "aperf_mhz_s0"):
        row[key] = time_mean(steady_rows, key)
    if steady_rows and any(x["ctrl_s0"] is None for x in steady_rows):
        reasons.append("uncounted controller interval")
    thermal = [x["thermal_s0"] for x in steady_rows] + [x["thermal_s1"] for x in steady_rows]
    row["thermal_cycles"] = None if any(v is None for v in thermal) else sum(thermal)
    if row["thermal_cycles"]:
        reasons.append(f"PCU thermal-limit cycles {row['thermal_cycles']:.0f}")
    row.update(turbostat_summary(sibling(record, ".turbostat.txt")))
    if row.get("max_pkg_c") is not None and row["max_pkg_c"] >= STOP_C:
        reasons.append(f"package {row['max_pkg_c']} C")
    if one_socket and (row.get("ctrl_s1") or 0.0) >= 5.0:
        reasons.append(f"socket 1 traffic {row['ctrl_s1']:.1f} GB/s")
    if row.get("ctrl_s0") and row.get("uncore_ghz_s0"):
        row["ctrl_per_uncore_ghz"] = row["ctrl_s0"] / row["uncore_ghz_s0"]
    if row.get("ctrl_s0") and row.get("pkg_w_s0"):
        row["pj_per_ctrl_byte_s0"] = row["pkg_w_s0"] / row["ctrl_s0"] * 1000
    if row.get("useful_gbs") and row.get("pkg_w_s0"):
        row["pj_per_useful_byte_s0"] = row["pkg_w_s0"] / row["useful_gbs"] * 1000
    row["accepted"] = int(not reasons)
    row["reasons"] = "; ".join(reasons)
    return row


def campaign_rows(directory: Path) -> list[dict]:
    rows = []
    for record in sorted((directory / "records").glob("*.json")):
        two = "_s01_" in record.name or "_s1" in record.name
        rows.append(summarize(record, directory.name, one_socket=not two))
    return rows


COLUMNS = ["campaign", "label", "config", "rep", "kernel", "variant", "store", "init", "threads", "elements",
           "anon_huge_kb", "thp", "streams", "width", "pf_lines", "pf_hint", "processes", "spin", "overlap", "passes",
           "wrong", "useful_gbs", "kernel_gbs", "kernel_gbs_p0", "kernel_gbs_p1", "best_gbs", "ctrl_s0", "hbm_rd_s0", "hbm_wr_s0",
           "ddr_rd_s0", "ddr_wr_s0", "ctrl_s1", "uncore_ghz_s0", "uncore_ghz_s1", "ts_uncore_mhz_s0", "bzy_mhz_s0",
           "aperf_mhz_s0", "bzy_mhz_s1", "pkg_w_s0", "pkg_w_s1", "ram_w_s0", "ram_w_s1", "clip_s0", "clip_s1",
           "thermal_cycles", "max_pkg_c", "ctrl_per_uncore_ghz", "pj_per_ctrl_byte_s0", "pj_per_useful_byte_s0",
           "steady_intervals", "accepted", "reasons"]


def by_config(rows: list[dict]) -> list[dict]:
    """Median and range over the accepted launches of each configuration."""

    out = []
    for config in dict.fromkeys(r["config"] for r in rows):
        group = [r for r in rows if r["config"] == config and r["accepted"]]
        if not group:
            out.append(dict(config=config, n=0))
            continue
        agg = dict(config=config, n=len(group))
        for key in ("useful_gbs", "kernel_gbs", "best_gbs", "ctrl_s0", "uncore_ghz_s0", "bzy_mhz_s0", "pkg_w_s0", "clip_s0",
                    "max_pkg_c", "ctrl_per_uncore_ghz", "pj_per_ctrl_byte_s0", "hbm_rd_s0", "hbm_wr_s0",
                    "ddr_rd_s0", "ddr_wr_s0", "ctrl_s1", "pkg_w_s1", "uncore_ghz_s1"):
            values = [r[key] for r in group if r.get(key) is not None]
            agg[key] = st.median(values) if values else None
            agg[key + "_min"] = min(values) if values else None
            agg[key + "_max"] = max(values) if values else None
        out.append(agg)
    return out


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("campaigns", type=Path, nargs="+")
    p.add_argument("--csv", type=Path)
    args = p.parse_args(argv)
    rows = [r for c in args.campaigns for r in campaign_rows(c)]
    if args.csv:
        with args.csv.open("w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=COLUMNS, extrasaction="ignore")
            w.writeheader()
            w.writerows(rows)

    def f(v, spec):
        return "-" if v is None else format(v, spec)

    print("| config | n | useful GB/s | median-pass GB/s | ctrl GB/s s0 | uncore GHz | Bzy MHz | pkg W | clip | max C | ctrl/GHz |")
    print("| --- | ---: | --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: |")
    for a in by_config(rows):
        if not a["n"]:
            print(f"| {a['config']} | 0 | rejected | | | | | | | | |")
            continue
        print(f"| {a['config']} | {a['n']} | {f(a['useful_gbs'], '.1f')} [{f(a['useful_gbs_min'], '.1f')}–{f(a['useful_gbs_max'], '.1f')}] "
              f"| {f(a['kernel_gbs'], '.1f')} "
              f"| {f(a['ctrl_s0'], '.1f')} [{f(a['ctrl_s0_min'], '.1f')}–{f(a['ctrl_s0_max'], '.1f')}] "
              f"| {f(a['uncore_ghz_s0'], '.2f')} | {f(a['bzy_mhz_s0'], '.0f')} | {f(a['pkg_w_s0'], '.0f')} "
              f"| {f(a['clip_s0'] * 100 if a['clip_s0'] is not None else None, '.0f')}% | {f(a['max_pkg_c'], '.0f')} "
              f"| {f(a['ctrl_per_uncore_ghz'], '.0f')} |")
    rejected = [r for r in rows if not r["accepted"]]
    for r in rejected:
        print(f"REJECTED {r['campaign']} {r['label']}: {r['reasons']}")
    print(f"{len(rows) - len(rejected)} of {len(rows)} launches accepted")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
