#!/usr/bin/env python3
"""Checks and summaries for the no-power-cap campaign (scripts/nocap_campaign.sh).

    nocap_check.py topology TOPOLOGY_JSON [--status /proc/self/status]
        Refuse anything but the Flat-quadrant node (two sockets of 56 cores, one DDR node with the
        CPUs and one CPU-less HBM node at distance 13 per socket, every node and CPU allowed to
        this process); print the NUMA ids and CPU lists as shell assignments.
    nocap_check.py tjmax --snapshot PATH [--crit FILE ...]
        TjMax for the thermal stop: the TCC activation temperature in the turbostat header of the
        node-state snapshot (MSR_IA32_TEMPERATURE_TARGET), else coretemp's temp*_crit; shell
        assignments that say which source was used.
    nocap_check.py thermal PERF_CSV[.gz] ...
        Exit 3 if the PCU counted thermal-limit cycles in the steady state of any launch (the
        first 2 s and the last 0.5 s of the counted period left out), 4 if it could not tell.
    nocap_check.py summary PERF_CSV[.gz] ...
        One line per launch: controller GB/s per socket, uncore GHz, package W, power- and
        thermal-clip share, busy core clock and the hottest package (turbostat beside it).
    nocap_check.py calibrate RECORD_JSON --seconds S
        --ntimes of a stream_gap launch that runs S seconds at the rate of a calibration launch.
    nocap_check.py estimate [--turbostat] < run_campaign.py --dry-run output
        Wall-time estimate per record of a run_campaign part (model below), and the total.
    nocap_check.py turbostat-command --cpus 0,56 [--interval S --chunk N]
        The command hwbench.turbostat runs, for the shell sampler (other interval and run length
        for the burst test).
    nocap_check.py events [--set base|fast]
        The perf event list, comma separated: uncore.BASE_EVENTS (default) or uncore.FAST_EVENTS.
    nocap_check.py meta FILE KEY VALUE [KEY VALUE ...]
        Set top-level keys of the block's metadata (JSON values; plain text is kept as a string).
"""

from __future__ import annotations

import argparse
import gzip
import json
import math
import re
import shlex
import statistics
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
from hwbench import turbostat, uncore  # noqa: E402

SKIP_START_S = 2.0
SKIP_END_S = 0.5
QUADRANT_HBM_DISTANCE = 13
CORES_PER_SOCKET = 56
THERMAL = "pcu_thermal_limit_cycles"
POWER = "pcu_power_limit_cycles"
PCU = "pcu_clockticks"

# Wall-time model of one run_campaign record (seconds), from the capped baseline campaigns:
#   flat-ustreams-20261019T205225Z: 5.2-5.7 s per record of 5 x 1 s windows at 14-56 cores (+0.4 s),
#     8.2-10.8 s at one core (8 GiB initialised by one thread, +4 s), 0.9 s median between records
#   flat-uloaded-20261019T211812Z: idle chase 7.9-8.3 s (+3 s); pairs 29-31 s for 5 x 5 s (+5 s)
#   flat-udual-20261031T182202Z: pairs 51.5-52 s, controls 50.2-50.5 s for 5 x 10 s (+2 s, +0.5 s)
#   flat-usmoke-20261020T201307Z: 3.1 s median between records with turbostat against 0.9 s without;
#     the sampler stops at the end of its 5 s chunk, 2.5 s on average
#   flat-uidle-20261031T200539Z: 10.1 min for 300 + 150 + 150 s of windows (model: 10.2 min)
RECORD_OVERHEAD_S = 0.4
GAP_S = 0.9
ONE_THREAD_INIT_S = 4.0
LATENCY_SETUP_S = 3.0
GROUP_OVERHEAD_S = {"concurrent_tier_component": 5.0, "dual_component": 2.0}
TURBOSTAT_S = 2.5
REPETITIONS = 5


def read_text(path: Path) -> str:
    data = path.read_bytes()
    if path.suffix == ".gz":
        data = gzip.decompress(data)
    return data.decode(errors="replace")


def shell(assignments: dict[str, object]) -> str:
    return "\n".join(f"{k}={shlex.quote(str(v))}" for k, v in assignments.items())


def cpu_ranges(cpus: list[int]) -> str:
    out, cpus = [], sorted(cpus)
    start = prev = None
    for cpu in cpus + [None]:
        if start is not None and (cpu is None or cpu != prev + 1):
            out.append(f"{start}-{prev}" if prev != start else str(start))
            start = None
        if cpu is not None and start is None:
            start = cpu
        prev = cpu
    return ",".join(out)


def expand(spec: str) -> set[int]:
    out: set[int] = set()
    for part in filter(None, (p.strip() for p in spec.split(","))):
        lo, _, hi = part.partition("-")
        out.update(range(int(lo), int(hi or lo) + 1))
    return out


# --------------------------------------------------------------------------- topology
def check_topology(topology: dict, status: str | None = None) -> dict[str, object]:
    """Shell assignments for a Flat-quadrant node; ValueError for anything else."""

    if topology.get("memory_mode") != "flat":
        raise ValueError(f"memory mode {topology.get('memory_mode')!r}, not flat")
    nodes = topology.get("numa_nodes") or []
    if len(nodes) != 4:
        raise ValueError(f"{len(nodes)} NUMA nodes, not 4 (Flat quadrant)")
    sockets = topology.get("sockets") or []
    if len(sockets) != 2:
        raise ValueError(f"{len(sockets)} sockets, not 2")
    by_id = {n["node"]: n for n in nodes}
    out: dict[str, object] = {}
    allowed_cpus: set[int] = set()
    for s in sockets:
        i = s["socket"]
        cpus = list(s["logical_cpus"])
        if s["physical_cores"] != CORES_PER_SOCKET or len(cpus) != CORES_PER_SOCKET:
            raise ValueError(f"socket {i}: {s['physical_cores']} cores / {len(cpus)} CPUs, not {CORES_PER_SOCKET}")
        if len(s["ddr_nodes"]) != 1 or len(s["hbm_nodes"]) != 1:
            raise ValueError(f"socket {i}: DDR nodes {s['ddr_nodes']}, HBM nodes {s['hbm_nodes']}; want one each")
        ddr, hbm = by_id[s["ddr_nodes"][0]], by_id[s["hbm_nodes"][0]]
        if not ddr["has_cpus"] or hbm["has_cpus"] or not hbm["memory_bytes"]:
            raise ValueError(f"socket {i}: node {hbm['node']} is not a CPU-less memory node")
        distance = hbm["distances"][ddr["node"]]
        if distance != QUADRANT_HBM_DISTANCE:
            raise ValueError(f"socket {i}: HBM node {hbm['node']} at distance {distance} from node {ddr['node']}, "
                             f"not {QUADRANT_HBM_DISTANCE} (quadrant)")
        out.update({f"S{i}_CPUS": cpu_ranges(cpus), f"S{i}_FIRST_CPU": min(cpus), f"S{i}_CORES": len(cpus),
                    f"S{i}_DDR": ddr["node"], f"S{i}_HBM": hbm["node"]})
        allowed_cpus.update(cpus)
    if set(out) != {f"S{i}_{k}" for i in (0, 1) for k in ("CPUS", "FIRST_CPU", "CORES", "DDR", "HBM")}:
        raise ValueError("sockets are not numbered 0 and 1")
    if status is not None:
        fields = dict(line.split(":", 1) for line in status.splitlines() if ":" in line)
        mems = expand(fields.get("Mems_allowed_list", "").strip())
        if not set(by_id) <= mems:
            raise ValueError(f"memory nodes allowed to this process: {sorted(mems)}, need {sorted(by_id)}")
        cpus = expand(fields.get("Cpus_allowed_list", "").strip())
        if not allowed_cpus <= cpus:
            raise ValueError("this process may not run on every CPU of the node")
    out["FIRST_CPUS"] = f"{out['S0_FIRST_CPU']},{out['S1_FIRST_CPU']}"
    return out


# --------------------------------------------------------------------------- TjMax
TCC = re.compile(r"MSR_IA32_TEMPERATURE_TARGET:\s*0x[0-9a-fA-F]+\s*\((\d+)\s*C\)")


def snapshot_files(path: Path) -> list[Path]:
    if path.is_dir():
        return sorted(p for p in path.rglob("*") if p.is_file())
    return sorted(p for p in path.parent.glob(path.name + "*") if p.is_file())


def tjmax(snapshot: Path, crit_files: list[Path]) -> dict[str, object]:
    """TjMax from the turbostat header (TCC activation, offset applied), else coretemp's crit."""

    found: list[tuple[int, Path]] = []
    for path in snapshot_files(snapshot):
        try:
            text = read_text(path)
        except OSError:
            continue
        found += [(int(m.group(1)), path) for m in TCC.finditer(text)]
    crit = []
    for path in crit_files:
        try:
            crit.append(int(path.read_text().strip()) / 1000)
        except (OSError, ValueError):
            continue
    out: dict[str, object] = {
        "TURBOSTAT_TCC_C": min(t for t, _ in found) if found else "none",
        "CORETEMP_CRIT_C": f"{min(crit):g}" if crit else "none",
    }
    if found:
        value, path = min(found, key=lambda item: item[0])
        out.update(TJMAX_C=value, TJMAX_SOURCE="turbostat", TJMAX_FILE=str(path))
    elif crit:
        out.update(TJMAX_C=f"{min(crit):g}", TJMAX_SOURCE="coretemp", TJMAX_FILE=",".join(map(str, crit_files)))
    else:
        raise ValueError("TjMax found neither in the turbostat header of the snapshot nor in coretemp")
    return out


# --------------------------------------------------------------------------- perf sessions
def parse_session(text: str) -> dict:
    """A streamgap-style session (counting from the start) or a record's (-D -1, enabled once)."""

    return uncore.parse(text, uncore.BASE_EVENTS, started="Events enabled" not in text)


def steady(parsed: dict, skip_start: float = SKIP_START_S, skip_end: float = SKIP_END_S) -> list[int]:
    """Indices of the intervals inside the steady state of the counted period.

    The period starts one interval before the first interval end (perf's start for a session
    that counts from the start, the enable for a record's) and ends at the last interval end.
    """

    times = parsed["times"]
    if len(times) < 2:
        return []
    step = statistics.median(b - a for a, b in zip(times, times[1:]))
    origin = times[0] - step
    keep = []
    for j, end in enumerate(times):
        start = times[j - 1] if j else origin
        if start >= origin + skip_start and end <= times[-1] - skip_end:
            keep.append(j)
    return keep


def thermal(parsed: dict, skip_start: float = SKIP_START_S, skip_end: float = SKIP_END_S) -> dict:
    """Thermal-limit cycles per socket in the steady state; ``verified`` False if not countable."""

    keep = steady(parsed, skip_start, skip_end)
    cycles, share, verified = {}, {}, bool(parsed["counts"])
    for socket, columns in parsed["counts"].items():
        column, pcu = columns.get(THERMAL), columns.get(PCU) or []
        if column is None or any(column[j] is None for j in keep):
            verified = False
            continue
        cycles[socket] = sum(column[j] for j in keep)
        ticks = sum(pcu[j] or 0 for j in keep if j < len(pcu))
        share[socket] = cycles[socket] / ticks if ticks else None
    return dict(intervals=len(keep), cycles=cycles, share=share, verified=verified,
                limited=any(v > 0 for v in cycles.values()))


def sibling(perf: Path, suffix: str) -> Path | None:
    stem = perf.name.split(".perf.csv")[0]
    for name in (stem + suffix + ".gz", stem + suffix):
        if (perf.parent / name).exists():
            return perf.parent / name
    return None


def tier_of(parsed: dict) -> str:
    total = {"hbm": 0.0, "ddr": 0.0}
    for columns in parsed["counts"].values():
        for tier, cas in (("hbm", uncore.HBM_CAS_BYTES), ("ddr", uncore.DDR_CAS_BYTES)):
            total[tier] += cas * sum(v or 0 for v in columns.get(f"{tier}_cas_rd") or [])
    return max(total, key=total.get)


def summarize(perf: Path) -> dict:
    parsed = parse_session(read_text(perf))
    tier = tier_of(parsed)
    out: dict = dict(launch=perf.name.split(".perf.csv")[0], tier=tier, intervals=len(parsed["times"]))
    for socket in ("0", "1"):
        phase = uncore.kernel_phase(parsed, tier, socket=socket, write_cap=None) if socket in parsed["counts"] else {}
        out[f"ctrl_gbs_s{socket}"] = phase.get("ctrl_gbs")
        out[f"pkg_w_s{socket}"] = phase.get("pkg_w")
        out[f"uncore_ghz_s{socket}"] = phase.get("uncore_ghz")
        out[f"power_clip_s{socket}"] = phase.get("power_limited")
    t = thermal(parsed)
    out["thermal_clip"] = max((v for v in t["share"].values() if v is not None), default=None)
    out["thermal_cycles"] = sum(t["cycles"].values()) if t["verified"] else None
    ts = sibling(perf, ".turbostat.txt")
    rows = turbostat.parse(read_text(ts)) if ts else []
    temps = [r["pkg_c"] for r in rows if r["pkg_c"] is not None]
    out["max_pkg_c"] = max(temps) if temps else None
    for package in (0, 1):
        bzy = [r["bzy_mhz"] for r in rows if r["package"] == package and r["bzy_mhz"] is not None]
        out[f"bzy_mhz_s{package}"] = statistics.median(bzy) if bzy else None
    return out


def fmt(value, spec: str, scale: float = 1.0) -> str:
    return "-" if value is None else format(value * scale, spec)


def summary_line(s: dict) -> str:
    return (f"{s['launch']}: {s['tier']} ctrl {fmt(s['ctrl_gbs_s0'], '.1f')}/{fmt(s['ctrl_gbs_s1'], '.1f')} GB/s "
            f"uncore {fmt(s['uncore_ghz_s0'], '.2f')} GHz pkg {fmt(s['pkg_w_s0'], '.0f')}/{fmt(s['pkg_w_s1'], '.0f')} W "
            f"power-clip {fmt(s['power_clip_s0'], '.1f', 100)}% thermal-clip {fmt(s['thermal_clip'], '.2f', 100)}% "
            f"bzy {fmt(s['bzy_mhz_s0'], '.0f')}/{fmt(s['bzy_mhz_s1'], '.0f')} MHz max PkgTmp {fmt(s['max_pkg_c'], '.0f')} C")


# --------------------------------------------------------------------------- calibration
def ntimes_for(record: dict, seconds: float, low: int = 600, high: int = 200_000) -> int:
    """Iterations that take ``seconds`` at the calibration launch's median rate."""

    if record.get("wrong"):
        raise ValueError("calibration launch failed its check")
    per_iter_s = record["bytes_per_iter"] / (record["median_gbs"] * 1e9)
    return max(low, min(high, math.ceil(seconds / per_iter_s)))


# --------------------------------------------------------------------------- estimates
PLAN_LINE = re.compile(r"^\s+([\d.]+)s\s+(\S+)$")


def record_estimate(seconds: float, name: str, with_turbostat: bool) -> float:
    fields = name.split("-")
    kind, threads = fields[3], int(fields[6][1:])
    est = REPETITIONS * seconds + RECORD_OVERHEAD_S + GAP_S
    if kind == "latency":
        est += LATENCY_SETUP_S
    elif threads == 1 and kind not in ("idle",) and "-g0-" not in name:
        est += ONE_THREAD_INIT_S
    if with_turbostat:
        est += TURBOSTAT_S
    return est


def estimate(lines: list[str], with_turbostat: bool) -> tuple[list[tuple[float, str]], float]:
    """(estimate, name) per launch; the members of a synchronized group are one launch."""

    out: list[tuple[float, str]] = []
    group: list[tuple[float, str]] = []

    def close():
        if group:
            # The group overhead covers synchronisation and every member's set-up.
            scope = group[0][1].split("-")[1]
            est = REPETITIONS * max(s for s, _ in group) + GAP_S + GROUP_OVERHEAD_S[scope]
            est += TURBOSTAT_S if with_turbostat else 0.0
            out.append((est, " + ".join(n for _, n in group)))
            group.clear()

    for line in lines:
        m = PLAN_LINE.match(line)
        if not m:
            continue
        seconds, name = float(m.group(1)), m.group(2)
        scope = name.split("-")[1]
        if scope in GROUP_OVERHEAD_S:
            if group and len(group) == 2:
                close()
            group.append((seconds, name))
            continue
        close()
        out.append((record_estimate(seconds, name, with_turbostat), name))
    close()
    return out, sum(e for e, _ in out)


# --------------------------------------------------------------------------- metadata
def update_meta(path: Path, pairs: list[str]) -> dict:
    if len(pairs) % 2:
        raise ValueError("meta takes KEY VALUE pairs")
    meta = json.loads(path.read_text()) if path.exists() else {}
    for key, value in zip(pairs[::2], pairs[1::2]):
        try:
            meta[key] = json.loads(value)
        except json.JSONDecodeError:
            meta[key] = value
    tmp = path.with_name(path.name + ".tmp")
    tmp.write_text(json.dumps(meta, indent=2, sort_keys=True) + "\n")
    tmp.replace(path)
    return meta


# --------------------------------------------------------------------------- CLI
def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = p.add_subparsers(dest="cmd", required=True)
    a = sub.add_parser("topology")
    a.add_argument("topology", type=Path)
    a.add_argument("--status", type=Path)
    a = sub.add_parser("tjmax")
    a.add_argument("--snapshot", type=Path, required=True)
    a.add_argument("--crit", type=Path, nargs="*", default=[])
    for name in ("thermal", "summary"):
        a = sub.add_parser(name)
        a.add_argument("perf", type=Path, nargs="+")
    a = sub.add_parser("calibrate")
    a.add_argument("record", type=Path)
    a.add_argument("--seconds", type=float, required=True)
    a = sub.add_parser("estimate")
    a.add_argument("--turbostat", action="store_true")
    a = sub.add_parser("turbostat-command")
    a.add_argument("--cpus", required=True)
    a.add_argument("--interval", type=float, default=turbostat.INTERVAL_S)
    a.add_argument("--chunk", type=int, default=turbostat.CHUNK)
    a = sub.add_parser("events")
    a.add_argument("--set", choices=("base", "fast"), default="base")
    a = sub.add_parser("meta")
    a.add_argument("file", type=Path)
    a.add_argument("pairs", nargs="+")
    args = p.parse_args(argv)

    if args.cmd == "topology":
        try:
            status = args.status.read_text() if args.status else None
            print(shell(check_topology(json.loads(args.topology.read_text()), status)))
        except (ValueError, KeyError, IndexError) as error:
            print(f"topology refused: {error}", file=sys.stderr)
            return 2
        return 0
    if args.cmd == "tjmax":
        try:
            print(shell(tjmax(args.snapshot, args.crit)))
        except ValueError as error:
            print(error, file=sys.stderr)
            return 2
        return 0
    if args.cmd == "thermal":
        status = 0
        for perf in args.perf:
            t = thermal(parse_session(read_text(perf)))
            if not t["verified"]:
                print(f"{perf.name}: thermal-limit cycles not counted; cannot verify", file=sys.stderr)
                status = max(status, 4)
            elif t["limited"]:
                print(f"{perf.name}: PCU thermal-limit cycles in steady state {t['cycles']} "
                      f"(share of PCU cycles {t['share']}, {t['intervals']} intervals)")
                status = 3
        return status
    if args.cmd == "summary":
        for perf in args.perf:
            print(summary_line(summarize(perf)))
        return 0
    if args.cmd == "calibrate":
        print(ntimes_for(json.loads(args.record.read_text()), args.seconds))
        return 0
    if args.cmd == "estimate":
        rows, total = estimate(sys.stdin.read().splitlines(), args.turbostat)
        for est, name in rows:
            print(f"  ~{est:5.0f}s  {name}")
        print(f"TOTAL_SECONDS={total:.0f}")
        return 0
    if args.cmd == "turbostat-command":
        print(shlex.join(turbostat.command(args.interval, args.chunk, cpus=args.cpus)))
        return 0
    if args.cmd == "events":
        events = uncore.FAST_EVENTS if args.set == "fast" else uncore.BASE_EVENTS
        print(",".join(events.values()))
        return 0
    if args.cmd == "meta":
        update_meta(args.file, args.pairs)
        return 0
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
