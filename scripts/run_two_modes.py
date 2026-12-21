#!/usr/bin/env python3
"""Run one block of the two-mode campaign (Flat Quadrant / Flat SNC4) inside an exclusive Slurm allocation.

The case list is :mod:`hwbench.two_modes` (roles, resolved from this node's discovered topology); every
launch is one :func:`hwbench.groups.run_group` with a perf session (``uncore.BASE_EVENTS``, or the
per-box set for the box-mapping cases), a turbostat sampler and, when readable, the per-die uncore
clock from sysfs.  The block stops on a thermal abort (the shell watchdog's ``ABORT_THERMAL``, or PCU
thermal-limit cycles in a steady window), a foreign Slurm job on the node, a mode mismatch, any failed
launch in a smoke block (smoke, gsmoke), or the third rejected/failed launch of another block.  A rejected launch
is kept as recorded; nothing is rerun.

Off the node:
    --dry-run      every launch of the block (members, CPUs as ranges, nodes, policy, kind, pattern,
                   THP, bytes) with a per-launch and block wall-time estimate, for a fixture or a
                   topology JSON;
    --synthetic    schema-valid records for every launch of the block from a simple model, every one
                   marked ``"synthetic": true`` (for the analysis; never data).
"""

from __future__ import annotations

import argparse
import hashlib
import json
import math
import os
import platform
import signal
import subprocess
import sys
import threading
import time
from pathlib import Path
from typing import Any, Callable

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from hwbench import groups, roles, turbostat, two_modes, uncore  # noqa: E402
from hwbench.topology import discover  # noqa: E402

FIXTURES = ROOT / "tests" / "fixtures" / "topology"
PMU_ROOT = Path("/sys/bus/event_source/devices")
UNCORE_FREQ_ROOT = Path("/sys/devices/system/cpu/intel_uncore_frequency")
IPMITOOL = "/usr/bin/ipmitool"
#: Privileged commands the sudoers rule should allow (checked with ``sudo -n -l``, which runs nothing).
TOOLS = {
    "perf": [uncore.PERF, "stat"],
    "turbostat": [turbostat.TURBOSTAT],
    "ipmitool": [IPMITOOL, "sensor"],
}
MAX_FAILURES = 3
EXIT_STOP = 1
EXIT_REFUSED = 2
EXIT_THERMAL = 3
SOURCES = (
    "benchmarks/hardware.cpp", "src/hwbench/two_modes.py", "src/hwbench/groups.py", "src/hwbench/roles.py",
    "src/hwbench/topology.py", "src/hwbench/uncore.py", "src/hwbench/turbostat.py", "scripts/run_two_modes.py",
    "scripts/two_modes_campaign.sh", "scripts/two_modes_node_state.sh", "scripts/nocap_node_state.sh",
    "scripts/build_benchmarks.sh", "slurm/two_modes.sbatch",
)


def write(path: Path, obj: Any) -> None:
    tmp = path.with_name(path.name + ".tmp")
    tmp.write_text(json.dumps(obj, indent=2) + "\n")
    tmp.replace(path)


def fixture_topology(mode: str) -> dict[str, Any]:
    return discover(FIXTURES / mode / "node", FIXTURES / mode / "cpu")


def gib(nbytes: float) -> str:
    return f"{nbytes / two_modes.GIB:.2f} GiB"


# --------------------------------------------------------------------------- dry run
def member_line(m: dict[str, Any]) -> str:
    chunk = f"  chunk {m['chunk_bytes'] // two_modes.MIB} MiB" if m.get("chunk_bytes") else ""
    init = "-" if m["kind"] == "latency" else m["init"]
    return (f"      {m['name']:<28} {m['kind']:<7} cpus {two_modes.cpu_ranges(m['cpus']):<12} "
            f"nodes {','.join(map(str, m['nodes'])):<9} {m['policy']:<14} init {init:<6} thp {m['thp']:<7} "
            f"{gib(m['bytes'])}{chunk}")


def dry_run(topo: dict[str, Any], block: str, label: str, out=sys.stdout) -> float:
    """Print the block's cases, members and launches; return the block estimate (seconds)."""

    mode = topo["numa_mode"]
    cases = two_modes.block_cases(topo, block)
    by_name = {c["name"]: c for c in cases}
    order = two_modes.block_launch_order(topo, block)
    count = two_modes.launches(block)
    launched = [c for c in cases if two_modes.launchable(c)]
    skipped = [c for c in cases if "skip" in c]
    same = [c for c in cases if "same_as" in c]
    p = lambda *a: print(*a, file=out)  # noqa: E731
    p(f"== block {block}, mode {mode} ({label})")
    p(f"cases: {len(launched)} launched x {count} launch(es), {len(skipped)} n/a, {len(same)} same as another case")
    for c in cases:
        if "skip" in c:
            p(f"  {c['name']}  [{c['skip']}; counterpart {c['counterpart']}]")
            continue
        if "same_as" in c:
            p(f"  {c['name']}  [same as {c['same_as']}: not launched]")
            continue
        p(f"  {c['name']}  {c['question']} scope={c['scope']} domains={c['domains_active']} "
          f"cores/domain={c['cores_per_domain']} total={c['total_cores']} layout={c['layout']} "
          f"pattern={c['pattern']} events={c['event_set']}  ~{two_modes.estimate_seconds(c):.0f} s/launch")
        if c["counterpart"] != c["name"]:
            p(f"      counterpart: {c['counterpart']}")
        if c["note"]:
            p(f"      note: {c['note']}")
        for m in c["members"]:
            p(member_line(m))
    p("launches (rotated; even launches reversed):")
    total = 0.0
    for index, (launch, name) in enumerate(order, 1):
        est = two_modes.estimate_seconds(by_name[name])
        total += est
        p(f"  {index:4d}  r{launch}  {name:<46} ~{est:3.0f} s")
    block_s = total + two_modes.SETUP_S
    p(f"{block} ({mode}): {len(order)} launches, ~{total / 60:.1f} min of launches + ~{two_modes.SETUP_S / 60:.1f} min "
      f"set-up = ~{block_s / 60:.1f} min (queue wait and the idle wait of up to 10 min not included); "
      f"sbatch --time {two_modes.time_limit(math.ceil(block_s))}")
    return block_s


# --------------------------------------------------------------------------- telemetry
class BoxSession(uncore.Session):
    """The perf session of the box-mapping cases: per-box HBM and DDR CAS, merged totals rebuilt."""

    def __init__(self, events: dict[str, str], log: Path):
        super().__init__("base", log)
        self.events = events
        self.event_set = "boxes"

    def result(self, text: str) -> dict[str, Any]:
        return two_modes.add_box_totals(super().result(text))


class UncoreFreqSampler:
    """``current_freq_khz`` of every intel_uncore_frequency domain (per die) every 100 ms, no root."""

    def __init__(self, paths: list[Path], interval_s: float = 0.1):
        self.paths = paths
        self.interval_s = interval_s
        self.samples: list[dict[str, Any]] = []
        self._stop = threading.Event()
        self._thread: threading.Thread | None = None

    def _loop(self) -> None:
        while not self._stop.is_set():
            values = []
            for path in self.paths:
                try:
                    values.append(int(path.read_text().strip()))
                except (OSError, ValueError):
                    values.append(None)
            self.samples.append(dict(t_ns=time.monotonic_ns(), khz=values))
            self._stop.wait(self.interval_s)

    def start(self) -> None:
        self._thread = threading.Thread(target=self._loop, daemon=True)
        self._thread.start()

    def stop(self) -> dict[str, Any]:
        self._stop.set()
        if self._thread is not None:
            self._thread.join(5)
        return dict(paths=[str(p) for p in self.paths], interval_s=self.interval_s, clock="CLOCK_MONOTONIC",
                    samples=self.samples)


def uncore_freq_paths(root: Path = UNCORE_FREQ_ROOT) -> list[Path]:
    return sorted(p for p in root.glob("*/current_freq_khz") if os.access(p, os.R_OK))


def probe_tools(run: Callable[..., Any] = subprocess.run) -> dict[str, dict[str, Any]]:
    """Presence of each privileged tool and whether ``sudo -n`` allows it (``sudo -l`` runs nothing)."""

    out = {}
    for tool, command in TOOLS.items():
        present = Path(command[0]).exists()
        allowed, detail = False, "not installed"
        if present:
            try:
                done = run(["sudo", "-n", "-l", *command], capture_output=True, text=True, timeout=30)
                allowed = done.returncode == 0
                detail = (done.stdout or done.stderr or "").strip()[-500:]
            except (OSError, subprocess.SubprocessError) as exc:
                detail = str(exc)
        out[tool] = dict(command=command, present=present, sudo=allowed, usable=present and allowed, detail=detail)
    return out


def steady_thermal_cycles(record: dict[str, Any]) -> float | None:
    """PCU thermal-limit cycles summed over the steady windows (None: not counted)."""

    results = record.get("results") or []
    if not record.get("uncore") or not results:
        return None
    seen, total = False, 0.0
    for window in uncore.windows(record["uncore"], results[0])[1:]:
        for counts in (window or {}).get("counts", {}).values():
            if "pcu_thermal_limit_cycles" in counts:
                seen = True
                total += counts["pcu_thermal_limit_cycles"]
    return total if seen else None


def foreign_jobs(host: str, own: str, run: Callable[..., Any] = subprocess.run, tries: int = 3) -> list[str]:
    """Slurm jobs on ``host`` other than ``own``; RuntimeError if squeue keeps failing."""

    last = ""
    for attempt in range(tries):
        # Job id and state only: other users' names never enter the campaign's logs or STOPPED.
        done = run(["squeue", "-h", "-w", host, "-o", "%i %T"], capture_output=True, text=True)
        if done.returncode == 0:
            return [line for line in done.stdout.splitlines() if line.split() and line.split()[0] != own]
        last = (done.stderr or "").strip()
        if attempt + 1 < tries:
            time.sleep(5)
    raise RuntimeError(f"squeue failed {tries} times: {last}")


def drained(host: str, run: Callable[..., Any] = subprocess.run, tries: int = 3) -> bool:
    """Whether Slurm holds ``host`` drained (no job can be placed on it); RuntimeError if scontrol keeps failing."""

    last = ""
    for attempt in range(tries):
        done = run(["scontrol", "show", "node", host], capture_output=True, text=True)
        states = [word for word in (done.stdout or "").split() if word.startswith("State=")]
        if done.returncode == 0 and states:
            return "DRAIN" in states[0]
        last = (done.stderr or "").strip() or "no State field"
        if attempt + 1 < tries:
            time.sleep(5)
    raise RuntimeError(f"scontrol failed {tries} times: {last}")


def launch_method(environ=os.environ) -> str | None:
    """How this block may run here: in its exclusive allocation, or, asked for by HW_BENCH_DRAINED_SSH=1 and
    outside any job, over SSH on a node drained in Slurm. None: not at all."""

    if environ.get("SLURM_JOB_ID"):
        return "slurm_exclusive" if environ.get("HW_BENCH_EXCLUSIVE") == "1" else None
    return "ssh_drained" if environ.get("HW_BENCH_DRAINED_SSH") == "1" else None


def sha256s(paths=SOURCES) -> dict[str, str | None]:
    out: dict[str, str | None] = {}
    for rel in paths:
        path = ROOT / rel
        out[rel] = hashlib.sha256(path.read_bytes()).hexdigest() if path.exists() else None
    return out


# --------------------------------------------------------------------------- campaign metadata
def campaign_metadata(topo: dict[str, Any], block: str, campaign_id: str, node: str | None,
                      extra: dict[str, Any] | None = None) -> dict[str, Any]:
    order = two_modes.block_launch_order(topo, block)
    meta: dict[str, Any] = dict(
        schema_version=1, campaign_id=campaign_id, block=block,
        mode=dict(memory_mode=topo.get("memory_mode"), numa_mode=topo.get("numa_mode")), node=node,
        launches=two_modes.launches(block), seconds=two_modes.SECONDS, repetitions=two_modes.REPETITIONS,
        discarded_windows=1, steady_windows=groups.STEADY_WINDOWS, minimum_overlap=groups.MINIMUM_OVERLAP,
        role_map=roles.role_table(topo), cases=two_modes.block_cases(topo, block),
        launch_order=[dict(order_index=i, launch=launch, case=name) for i, (launch, name) in enumerate(order)],
        expected_records=[f"{name}_r{launch}" for launch, name in order],
        estimate_seconds=dict(block=two_modes.block_estimate_seconds(topo, block), label="estimated"),
        stop_rules=dict(max_failed_launches=1 if block in two_modes.SMOKE_BLOCKS else MAX_FAILURES,
                        thermal="ABORT_THERMAL from the package-temperature watchdog, or PCU thermal-limit cycles in a steady window",
                        foreign_job="any Slurm job on the node other than this allocation's, checked before every launch",
                        mode="roles.check_mode against HW_BENCH_EXPECT_MODE"),
        event_sets=dict(base=uncore.BASE_EVENTS), source_sha256=sha256s(),
    )
    if topo.get("numa_mode") == "quadrant":
        meta["virtual_domain_assumption"] = roles.VIRTUAL_DOMAIN_ASSUMPTION
    meta.update(extra or {})
    return meta


# --------------------------------------------------------------------------- the block on the node
def _relative(path: Path, base: Path) -> str:
    """``path`` relative to the campaign directory where it lies inside it, else its file name only."""

    try:
        return str(Path(path).resolve().relative_to(Path(base).resolve()))
    except ValueError:
        return Path(path).name


class Stop(Exception):
    def __init__(self, reason: str, code: int = EXIT_STOP):
        super().__init__(reason)
        self.code = code


def _terminate(signum, frame):  # noqa: ARG001
    raise SystemExit(128 + signum)


def run_block(args: argparse.Namespace) -> int:
    out: Path = args.output
    if (out / "campaign.json").exists():
        print(f"{out.name} already holds a campaign; use a fresh directory", file=sys.stderr)
        return EXIT_REFUSED
    if not args.binary.exists():
        print(f"no benchmark binary at {_relative(args.binary, out)}", file=sys.stderr)
        return EXIT_REFUSED
    topo = discover()
    try:
        roles.check_mode(topo, args.expect_mode)
    except roles.ModeMismatch as mismatch:
        print(mismatch, file=sys.stderr)
        return EXIT_REFUSED
    required = {cpu for s in topo["sockets"] for cpu in s["logical_cpus"]}
    if not required <= os.sched_getaffinity(0):
        print("the allocation does not expose every CPU of the node", file=sys.stderr)
        return EXIT_REFUSED
    host = platform.node().split(".")[0]
    job = os.environ.get("SLURM_JOB_ID") or None
    ssh = job is None  # main() lets a block without a job through only as ssh_drained
    block = args.block
    tools = probe_tools()
    missing = [tool for tool in ("perf", "turbostat") if not tools[tool]["usable"]]
    if not tools["ipmitool"]["usable"]:
        missing.append("ipmitool")
    freq_paths = uncore_freq_paths()
    if not freq_paths:
        missing.append("uncore_freq_sysfs")
    box: dict[str, str] | None = None
    box_error = None
    pmus = sorted(p.name for p in PMU_ROOT.iterdir()) if PMU_ROOT.is_dir() else []
    try:
        box = two_modes.box_events(pmus, uncore.BASE_EVENTS)
    except ValueError as exc:
        box_error = str(exc)
    needs_box = any(c["event_set"] == "boxes" and two_modes.launchable(c) for c in two_modes.block_cases(topo, block))
    if needs_box and (box is None or "perf" in missing):
        missing.append("perf_boxes")

    cases = {c["name"]: c for c in two_modes.block_cases(topo, block)}
    order = two_modes.block_launch_order(topo, block)
    campaign_id = out.name
    (out / "records").mkdir(parents=True, exist_ok=True)
    write(out / "topology.json", topo)
    meta = campaign_metadata(topo, block, campaign_id, host, dict(
        launch_method="ssh_drained" if ssh else "slurm_exclusive", slurm_job_id=job, binary=_relative(args.binary, out), tools=tools,
        tools_missing=missing, uncore_freq_paths=[str(p) for p in freq_paths], pmus=pmus, box_error=box_error,
        started_utc=time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
    ))
    if ssh:
        meta["stop_rules"]["drained"] = "the node must stay drained in Slurm, checked before every launch"
    if box is not None:
        meta["event_sets"]["boxes"] = box
    write(out / "campaign.json", meta)
    if missing:
        print(f"tools missing (recorded in every record; launches still run): {', '.join(missing)}", flush=True)

    signal.signal(signal.SIGTERM, _terminate)
    failures: list[str] = []
    limit = 1 if block in two_modes.SMOKE_BLOCKS else MAX_FAILURES
    fields_base = dict(campaign_id=campaign_id, block=block,
                       mode=dict(memory_mode=topo["memory_mode"], numa_mode=topo["numa_mode"]),
                       node=host, role_map=roles.role_table(topo), tools_missing=missing, slurm_job_id=job,
                       synthetic=False)
    try:
        for index, (launch, name) in enumerate(order):
            if (out / "ABORT_THERMAL").exists():
                raise Stop("ABORT_THERMAL present: " + (out / "ABORT_THERMAL").read_text()[-500:], EXIT_THERMAL)
            try:
                others = foreign_jobs(host, job or "")
                held = not ssh or drained(host)
            except RuntimeError as exc:
                raise Stop(str(exc))
            if others:
                raise Stop(f"foreign Slurm job on {host}: {others}")
            if not held:
                raise Stop(f"{host} is no longer drained in Slurm: a job could start beside the block")
            case = cases[name]
            stem = f"{name}_r{launch}"
            records = out / "records"
            counters = None
            if "perf" not in missing:
                if case["event_set"] == "boxes" and box is not None:
                    counters = BoxSession(box, records / (stem + ".perf.csv"))
                else:
                    counters = uncore.Session("base", records / (stem + ".perf.csv"))
            sampler = turbostat.Sampler(records / (stem + ".turbostat.txt")) if "turbostat" not in missing else None
            freq = UncoreFreqSampler(freq_paths) if freq_paths else None
            print(f"[{time.strftime('%H:%M:%S')}] {index + 1}/{len(order)} r{launch} {name}", flush=True)
            fields = dict(fields_base, order_index=index)
            record: dict[str, Any] | None = None
            if freq:
                freq.start()
            try:
                record = groups.run_group(case, launch, out, args.binary, two_modes.SECONDS, counters,
                                          turbostat_session=sampler, repetitions=two_modes.REPETITIONS,
                                          record_fields=fields)
            except Exception as exc:  # the error record is written by run_group
                failures.append(f"{stem}: error: {exc}")
                print(f"  error: {exc}", flush=True)
            finally:
                if freq:
                    sampled = freq.stop()
                    dest = records / (stem + ".json")
                    if dest.exists():
                        saved = json.loads(dest.read_text())
                        saved["uncore_freq"] = sampled
                        write(dest, saved)
            if record is not None:
                if record.get("rejected"):
                    failures.append(f"{stem}: rejected: {record['rejected']}")
                    print(f"  rejected: {record['rejected']}", flush=True)
                else:
                    s = record.get("summary") or {}
                    shown = f"{s['gbs']:.1f} GB/s" if "gbs" in s else f"{s.get('latency_ns', float('nan')):.1f} ns"
                    print(f"  {shown}", flush=True)
                cycles = steady_thermal_cycles(record)
                if cycles:
                    (out / "ABORT_THERMAL").write_text(
                        f"{time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())}\nlaunch: {stem}\n"
                        f"PCU thermal-limit cycles in steady windows: {cycles:.0f}\n")
                    raise Stop(f"PCU thermal-limit cycles in a steady window of {stem}", EXIT_THERMAL)
            if len(failures) >= limit:
                raise Stop(f"{len(failures)} failed or rejected launch(es) in block {block}: " + "; ".join(failures))
    except Stop as stop:
        print(f"STOP: {stop}", flush=True)
        if stop.code != EXIT_THERMAL:
            (out / "STOPPED").write_text(f"{time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())}\n{stop}\n")
        return stop.code
    print(f"block {block}: {len(order)} launches, {len(failures)} failed or rejected", flush=True)
    return 0


# --------------------------------------------------------------------------- synthetic records
#: SYNTHETIC model: every number it gives is modelled, never measured, and exists only so that the analysis
#: (tables, mode ratios, verdicts) gets non-trivial input.  The constants are round, plausible values, not a
#: fit and not tuned to any prediction.
#: - A member's demand is cores x per-core concurrency limit x path factor: the SLIT distance between the
#:   core's node and the memory node (own 1.0, other tile 0.7, other socket 0.25), 0.85 for an OS page
#:   interleave over several nodes, and +4 % for SNC4-local traffic (shorter path than Quadrant's hardware
#:   interleave, so a few % more per core at low core counts).
#: - A memory node's ceiling: HBM = useful GB/s per uncore GHz of its socket (read 350) / the socket's HBM
#:   nodes (4 under SNC4, 1 under Quadrant); DDR = a fixed per-socket ceiling split the same way.
#: - Package W = idle + W per streaming core + W per GHz of uncore clock above the floor + W per useful
#:   GB/s served by the socket's controllers.  Above PL1 the PCU lowers the uncore clock (2.5 -> 1.6 GHz) until
#:   the package fits; at the floor the traffic is scaled down.  Clip fraction = (unconstrained W - PL1) /
#:   clip_span_w, in [0, 1].  Latency = SLIT x ns_per_slit, loaded by the streaming neighbours on its node.
#: - Per-box traffic: a memory node's CAS spread evenly over its share of the socket's boxes, in node order
#:   (SNC4 node k of a socket -> HBM boxes 8k..8k+7, IMCs 2k, 2k+1; Quadrant: all 32 / all 8).
#: - Placement: a member's pages are spread evenly over its nodes, except preferred_spill (the preferred node
#:   holds up to preferred_free of its memory, the rest lands on the next listed node).  Under local and
#:   firsttouch_bind each core reads the listed node nearest to it (its own tile), so their path factor is that
#:   of the nearest node.
MODEL: dict[str, Any] = dict(
    label="modelled (synthetic; not a measurement)",
    per_core_gbs=dict(hbm=dict(read=16.0, triad=14.0, copy=14.0), ddr=dict(read=10.0, triad=9.0, copy=9.0)),
    hbm_gbs_per_uncore_ghz=dict(read=350.0, triad=390.0, copy=400.0),
    ddr_socket_gbs=dict(read=265.0, triad=240.0, copy=240.0),
    path_factor_by_slit={"10": 1.0, "13": 1.0, "12": 0.7, "14": 0.7, "21": 0.25, "23": 0.25},
    interleave_factor=0.85, snc4_local_factor=1.04,
    idle_w=170.0, w_per_core=1.5, w_per_uncore_ghz=40.0, w_per_gbs=0.165, pl1_w=350.0, clip_span_w=30.0, ram_w=20.0,
    uncore_ghz=(1.6, 2.5), uncore_step_ghz=0.01, bzy_mhz=2000.0, ns_per_slit=11.0, load_per_neighbour=0.04,
    hbm_boxes=32, ddr_imcs=8, jitter=0.01, preferred_free=0.95,
)
#: Policies under which every thread first-touches its pages on the listed node nearest to its core.
OWN_TILE_POLICIES = ("local", "firsttouch_bind")
CTRL_PER_USEFUL = dict(read=(1.0, 0.0), triad=(1.0, 1 / 3), copy=(1.0, 0.5))


def _jitter(*key: Any) -> float:
    digest = hashlib.sha256(repr(key).encode()).digest()
    return 1.0 + MODEL["jitter"] * (int.from_bytes(digest[:4], "big") / 2**32 * 2 - 1)


def _node_info(topo: dict[str, Any]) -> tuple[dict[int, dict[str, Any]], dict[int, int]]:
    nodes = {n["node"]: n for n in topo["numa_nodes"]}
    cpu_node = {cpu: n["node"] for n in topo["numa_nodes"] for cpu in n["cpus"]}
    return nodes, cpu_node


def _resident_pages(nodes: dict[int, dict[str, Any]], m: dict[str, Any]) -> dict[int, int]:
    """Modelled 4 KiB pages per node of one member (see MODEL: even, or preferred_spill's spill)."""

    pages = max(1, m["bytes"] // 4096)
    if m["policy"] != "preferred_spill":
        return {n: pages // len(m["nodes"]) for n in m["nodes"]}
    first = min(pages, int(MODEL["preferred_free"] * nodes[m["nodes"][0]]["memory_bytes"]) // 4096)
    out = {m["nodes"][0]: first}
    if pages > first:
        out[m["nodes"][1]] = pages - first
    return out


def _placement(nodes: dict[int, dict[str, Any]], m: dict[str, Any]) -> dict[int, float]:
    """Fraction of a member's pages (and so of its traffic) on each node."""

    if m["policy"] != "preferred_spill":
        return {n: 1 / len(m["nodes"]) for n in m["nodes"]}
    pages = _resident_pages(nodes, m)
    return {n: count / sum(pages.values()) for n, count in pages.items()}


def model_launch(topo: dict[str, Any], case: dict[str, Any]) -> dict[str, Any]:
    """Modelled per-member GB/s (or ns), per-socket power, clipping and clocks of one launch (see MODEL)."""

    nodes, cpu_node = _node_info(topo)
    position = {n: i for i, n in enumerate(sorted(nodes))}
    slit = lambda a, b: nodes[a]["distances"][position[b]]  # noqa: E731
    snc4 = topo["numa_mode"] == "snc4"
    sockets = sorted(s["socket"] for s in topo["sockets"])
    socket_of = {cpu: s["socket"] for s in topo["sockets"] for cpu in s["logical_cpus"]}
    tier_nodes = {(s["socket"], "hbm"): len(s["hbm_nodes"]) for s in topo["sockets"]}
    tier_nodes.update({(s["socket"], "ddr"): len(s["ddr_nodes"]) for s in topo["sockets"]})
    members = case["members"]
    streams = [i for i, m in enumerate(members) if m["kind"] != "latency"]
    share = [_placement(nodes, m) for m in members]
    path = lambda d: MODEL["path_factor_by_slit"].get(str(d), 0.25)  # noqa: E731

    demand = [0.0] * len(members)
    for i in streams:
        m = members[i]
        tier = nodes[m["nodes"][0]]["memory_tier"]
        if m["policy"] == "interleave" and len(m["nodes"]) > 1:
            factor = MODEL["interleave_factor"]
        else:
            if m["policy"] in OWN_TILE_POLICIES:
                distances = [min(slit(cpu_node[c], n) for n in m["nodes"]) for c in m["cpus"]]
                factor = sum(path(d) for d in distances) / len(distances)
            elif m["policy"] == "preferred_spill":
                distances = [slit(cpu_node[c], n) for c in m["cpus"] for n in share[i]]
                factor = sum(f * path(slit(cpu_node[c], n)) for n, f in share[i].items() for c in m["cpus"]) / len(m["cpus"])
            else:
                distances = [slit(cpu_node[c], n) for c in m["cpus"] for n in m["nodes"]]
                factor = sum(path(d) for d in distances) / len(distances)
            if snc4 and all(d in (10, 13) for d in distances):
                factor *= MODEL["snc4_local_factor"]
        demand[i] = len(m["cpus"]) * MODEL["per_core_gbs"][tier][m["kind"]] * factor

    def rates(ghz: dict[int, float]) -> list[float]:
        load: dict[int, float] = {}
        for i in streams:
            for n, f in share[i].items():
                load[n] = load.get(n, 0.0) + demand[i] * f
        out = list(demand)
        for i in streams:
            m = members[i]
            scale = 1.0
            for n in share[i]:
                sock, tier = nodes[n]["socket"], nodes[n]["memory_tier"]
                if tier == "hbm":
                    ceiling = MODEL["hbm_gbs_per_uncore_ghz"][m["kind"]] * ghz[sock]
                else:
                    ceiling = MODEL["ddr_socket_gbs"][m["kind"]]
                scale = min(scale, ceiling / tier_nodes[(sock, tier)] / load[n])
            out[i] = demand[i] * scale
        return out

    def watts(rate: list[float], ghz: dict[int, float]) -> dict[int, float]:
        out = {}
        low = MODEL["uncore_ghz"][0]
        for s in sockets:
            cores = sum(1 for i in streams for c in members[i]["cpus"] if socket_of[c] == s)
            served = sum(rate[i] * f for i in streams for n, f in share[i].items() if nodes[n]["socket"] == s)
            busy = cores or served
            out[s] = (MODEL["idle_w"] + MODEL["w_per_core"] * cores + MODEL["w_per_gbs"] * served
                      + (MODEL["w_per_uncore_ghz"] * (ghz[s] - low) if busy else 0.0))
        return out

    low, high = MODEL["uncore_ghz"]
    ghz = {s: high for s in sockets}
    unconstrained = watts(rates(ghz), ghz)
    rate = rates(ghz)
    power = watts(rate, ghz)
    while any(power[s] > MODEL["pl1_w"] and ghz[s] > low + 1e-9 for s in sockets):
        for s in sockets:
            if power[s] > MODEL["pl1_w"]:
                ghz[s] = max(low, round(ghz[s] - MODEL["uncore_step_ghz"], 4))
        rate = rates(ghz)
        power = watts(rate, ghz)
    for s in sockets:  # at the uncore floor and still above PL1: the socket's traffic is cut to fit
        if power[s] > MODEL["pl1_w"]:
            excess = power[s] - MODEL["pl1_w"]
            mine = [i for i in streams if any(socket_of[c] == s for c in members[i]["cpus"])]
            served = sum(rate[i] for i in mine)
            if served:
                cut = max(0.1, 1 - excess / (MODEL["w_per_gbs"] * served))
                for i in mine:
                    rate[i] *= cut
            power = watts(rate, ghz)
    clip = {s: min(1.0, max(0.0, (unconstrained[s] - MODEL["pl1_w"]) / MODEL["clip_span_w"])) for s in sockets}
    bzy = {s: MODEL["bzy_mhz"] * (1 - 0.1 * clip[s]) for s in sockets}
    latency = []
    for m in members:
        if m["kind"] != "latency":
            latency.append(None)
            continue
        target = m["nodes"][0]
        neighbours = sum(len(o["cpus"]) for o in members if o is not m and target in o["nodes"])
        latency.append(MODEL["ns_per_slit"] * slit(cpu_node[m["cpus"][0]], target)
                       * (1 + MODEL["load_per_neighbour"] * neighbours))
    return dict(rate=rate, latency=latency, power={s: min(power[s], MODEL["pl1_w"]) for s in sockets}, clip=clip,
                uncore_ghz=ghz, bzy=bzy)


def _box_share(topo: dict[str, Any], node: int, tier: str) -> list[int]:
    """The boxes (HBM) or IMCs (DDR) of its socket a memory node's traffic is modelled to use."""

    sock = next(s for s in topo["sockets"] if node in s[f"{tier}_nodes"])
    members = sorted(sock[f"{tier}_nodes"])
    total = MODEL["hbm_boxes"] if tier == "hbm" else MODEL["ddr_imcs"]
    size = total // len(members)
    first = members.index(node) * size
    return list(range(first, first + size))


def synthetic_record(topo: dict[str, Any], case: dict[str, Any], launch: int, index: int,
                     fields: dict[str, Any]) -> dict[str, Any]:
    """A record with the shape run_group writes, from :data:`MODEL`; summarised by groups.summarize_group."""

    model = model_launch(topo, case)
    nodes, _ = _node_info(topo)
    seconds, reps = two_modes.SECONDS, two_modes.REPETITIONS
    t0 = int(100e9 + index * 40e9)
    planned = [t0 + int(1e9) + i * int((seconds + 0.25) * 1e9) for i in range(reps)]
    results = []
    for j, (m, rate, ns) in enumerate(zip(case["members"], model["rate"], model["latency"])):
        samples = []
        for i, start_plan in enumerate(planned):
            start = start_plan + 20_000 + 1_000 * j
            end = start + int(seconds * 1e9) + 50_000
            elapsed = (end - start) / 1e9
            factor = _jitter(case["name"], launch, j, i)
            if ns is not None:
                per = ns * factor
                samples.append(dict(elapsed_seconds=elapsed, start_ns=start, end_ns=end, planned_start_ns=start_plan,
                                    operations=0, modeled_bytes=0, loads=int(elapsed * 1e9 / per), ns_per_load=per))
            else:
                samples.append(dict(elapsed_seconds=elapsed, start_ns=start, end_ns=end, planned_start_ns=start_plan,
                                    operations=0, modeled_bytes=int(rate * factor * elapsed * 1e9), loads=0))
        results.append(dict(benchmark="hardware", kernel=m["kind"], threads=len(m["cpus"]),
                            working_set_bytes=m["bytes"], samples=samples, checksum=0.0, valid=True,
                            init=m["init"], thp=m["thp"], chunk_bytes=m["chunk_bytes"], anon_huge_kb=0, synthetic=True))
    disable = planned[-1] + int((seconds + 0.1) * 1e9)
    results[0]["uncore_disable_ns"] = [disable, disable]

    # perf intervals of 100 ms on the benchmark's clock, from 0.5 s before the first window to the tail.
    step = int(0.1e9)
    times_ns = list(range(t0 + step, disable + step, step))
    if times_ns[-1] <= disable:
        times_ns.append(times_ns[-1] + step)
    sockets = sorted(model["power"])
    boxes = case.get("event_set") == "boxes"
    traffic = {s: dict(hbm_rd=0.0, hbm_wr=0.0, ddr_rd=0.0, ddr_wr=0.0) for s in sockets}
    box_gbs: dict[int, dict[str, float]] = {s: {} for s in sockets}
    for m, rate, ns in zip(case["members"], model["rate"], model["latency"]):
        rd, wr = CTRL_PER_USEFUL.get(m["kind"], (1.0, 0.0))
        gbs = rate if ns is None else 64 / ns
        for n, fraction in _placement(nodes, m).items():
            tier, sock = nodes[n]["memory_tier"], nodes[n]["socket"]
            traffic[sock][f"{tier}_rd"] += gbs * rd * fraction
            traffic[sock][f"{tier}_wr"] += gbs * wr * fraction
            share = _box_share(topo, n, tier)
            tag = "b" if tier == "hbm" else "i"
            for op, part in (("rd", rd), ("wr", wr)):
                for box in share:
                    name = f"{tier}_{op}_{tag}{box:02d}"
                    box_gbs[sock][name] = box_gbs[sock].get(name, 0.0) + gbs * part * fraction / len(share)
    counts: dict[str, dict[str, list]] = {}
    run_ns: dict[str, dict[str, list]] = {}
    dt = 0.1
    tail = disable - times_ns[-2]
    if boxes:
        pmus = [f"uncore_type_14_{i}" for i in range(MODEL["hbm_boxes"])]
        pmus += [f"uncore_imc_{i}" for i in range(MODEL["ddr_imcs"])]
        events = two_modes.box_events(pmus, uncore.BASE_EVENTS)
    else:
        events = uncore.BASE_EVENTS
    for s in sockets:
        per = dict(
            ddr_cas_rd=traffic[s]["ddr_rd"] * 1e9 * dt / uncore.DDR_CAS_BYTES,
            ddr_cas_wr=traffic[s]["ddr_wr"] * 1e9 * dt / uncore.DDR_CAS_BYTES,
            hbm_cas_rd=traffic[s]["hbm_rd"] * 1e9 * dt / uncore.HBM_CAS_BYTES,
            hbm_cas_wr=traffic[s]["hbm_wr"] * 1e9 * dt / uncore.HBM_CAS_BYTES,
            energy_pkg_j=model["power"][s] * dt, energy_ram_j=MODEL["ram_w"] * dt,
            cha_clockticks=model["uncore_ghz"][s] * 1e9 * dt, upi_tx_data_flits=0.0, upi_rx_data_flits=0.0,
            m2m_directory_updates=0.0, pcu_clockticks=1e9 * dt, pcu_power_limit_cycles=model["clip"][s] * 1e9 * dt,
            pcu_thermal_limit_cycles=0.0,
        )
        if boxes:
            # As the real per-box session: no merged CAS events, one column per box (0 where idle); the merged
            # totals are rebuilt below by two_modes.add_box_totals, as BoxSession.result does.
            for name in two_modes.BOX_TOTALS:
                per.pop(name)
            for name in events:
                if two_modes.BOX_COLUMN.match(name):
                    cas = uncore.HBM_CAS_BYTES if name.startswith("hbm") else uncore.DDR_CAS_BYTES
                    per[name] = box_gbs[s].get(name, 0.0) * 1e9 * dt / cas
        counts[str(s)] = {k: [v] * len(times_ns) for k, v in per.items()}
        run_ns[str(s)] = {k: [float(step)] * (len(times_ns) - 1) + [float(tail)] for k in per}
    perf = dict(event_set=case["event_set"], events=events, interval_ms=100, command=[], returncode=0,
                times=[t / 1e9 for t in times_ns], counts=counts, run_ns=run_ns, uncounted=[], complete=True,
                synthetic=True)
    if boxes:
        two_modes.add_box_totals(perf)
    rows = []
    for t in times_ns:
        for s in sockets:
            rows.append(dict(t_end=t / 1e9, package=s, pkg_w=model["power"][s], ram_w=MODEL["ram_w"],
                             uncore_mhz=model["uncore_ghz"][s] * 1e3, bzy_mhz=model["bzy"][s],
                             pkg_c=45.0 + 0.08 * model["power"][s]))
    turbo = dict(command=turbostat.command(), interval_s=turbostat.INTERVAL_S, chunk=turbostat.CHUNK, offset_ns=0,
                 runs=[], error=None, rows=rows, synthetic=True)
    resident = [{str(n): count for n, count in _resident_pages(nodes, m).items()} for m in case["members"]]
    record: dict[str, Any] = dict(schema_version=1)
    record.update(fields)
    record.update(order_index=index, case=case, launch=launch, resident_pages=resident, results=results,
                  returncodes=[0] * len(results), uncore=perf, turbostat=turbo, synthetic=True, model=MODEL)
    summary = groups.summarize_group(record)
    summary["labels"] = {k: "modelled" for k in summary.get("labels", {})}
    summary["synthetic"] = True
    record["summary"] = summary
    return record


def synthetic(topo: dict[str, Any], block: str, base: Path) -> Path:
    mode = topo["numa_mode"]
    campaign_id = f"{mode}-twomodes_{block}-synthetic"
    out = base / campaign_id
    if out.exists():
        raise SystemExit(f"{out} exists; synthetic campaigns are written once")
    (out / "records").mkdir(parents=True)
    write(out / "topology.json", topo)
    meta = campaign_metadata(topo, block, campaign_id, f"synthetic-{mode}",
                             dict(synthetic=True, model=MODEL, launch_method="synthetic", tools_missing=[]))
    write(out / "campaign.json", meta)
    cases = {c["name"]: c for c in two_modes.block_cases(topo, block)}
    fields = dict(campaign_id=campaign_id, block=block,
                  mode=dict(memory_mode=topo["memory_mode"], numa_mode=mode), node=f"synthetic-{mode}",
                  role_map=roles.role_table(topo), tools_missing=[], synthetic=True)
    for index, (launch, name) in enumerate(two_modes.block_launch_order(topo, block)):
        write(out / "records" / f"{name}_r{launch}.json", synthetic_record(topo, cases[name], launch, index, fields))
    (out / "SYNTHETIC").write_text("modelled records for testing the analysis; not measurements\n")
    return out


# --------------------------------------------------------------------------- CLI
def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--block", required=True, choices=two_modes.BLOCK_ORDER + ("all",),
                   help="one block (all: every block, for --dry-run and --synthetic only)")
    p.add_argument("--output", type=Path, help="campaign directory (on the node)")
    p.add_argument("--binary", type=Path, help="benchmarks/hardware built for this job")
    p.add_argument("--expect-mode", choices=roles.NUMA_MODES, default=os.environ.get("HW_BENCH_EXPECT_MODE") or None,
                   help="quadrant|snc4 (default: HW_BENCH_EXPECT_MODE)")
    p.add_argument("--dry-run", action="store_true")
    p.add_argument("--print-estimate", action="store_true", help="print the block estimate in whole seconds only")
    p.add_argument("--print-time-limit", action="store_true", help="print the block's sbatch --time (HH:MM:00)")
    p.add_argument("--synthetic", type=Path, metavar="OUT")
    p.add_argument("--fixture", choices=roles.NUMA_MODES, help="tests/fixtures/topology/<mode> (dry run, synthetic)")
    p.add_argument("--topology", type=Path, help="topology JSON written by hwbench.topology (dry run, synthetic)")
    args = p.parse_args(argv)

    offline = args.dry_run or args.print_estimate or args.print_time_limit or args.synthetic is not None
    if offline:
        if bool(args.fixture) == bool(args.topology):
            p.error("--dry-run, --print-estimate, --print-time-limit and --synthetic need exactly one of "
                    "--fixture and --topology")
        topo = fixture_topology(args.fixture) if args.fixture else json.loads(args.topology.read_text())
        label = (f"fixture {args.fixture}: NUMA ids of the fixture; on the node every id is rediscovered"
                 if args.fixture else f"topology {args.topology.name}")
        if args.expect_mode and topo.get("numa_mode") != args.expect_mode:
            p.error(f"the topology is {topo.get('numa_mode')}, not {args.expect_mode}")
        chosen = two_modes.BLOCK_ORDER if args.block == "all" else (args.block,)
        if args.print_estimate or args.print_time_limit:
            seconds = sum(math.ceil(two_modes.block_estimate_seconds(topo, b)) for b in chosen)
            print(two_modes.time_limit(seconds) if args.print_time_limit else seconds)
            return 0
        if args.synthetic is not None:
            for block in chosen:
                print(synthetic(topo, block, args.synthetic))
            return 0
        for block in chosen:
            dry_run(topo, block, label)
            print()
        return 0

    if launch_method() is None:
        p.error("runs only inside the exclusive allocation of slurm/two_modes.sbatch (SLURM_JOB_ID, HW_BENCH_EXCLUSIVE=1), "
                "or over SSH on a drained node (HW_BENCH_DRAINED_SSH=1, no SLURM_JOB_ID)")
    if args.block == "all":
        p.error("one block per job")
    if not args.expect_mode:
        p.error("HW_BENCH_EXPECT_MODE (quadrant|snc4) is required")
    if args.output is None or args.binary is None:
        p.error("--output and --binary are required on the node")
    return run_block(args)


if __name__ == "__main__":
    raise SystemExit(main())
