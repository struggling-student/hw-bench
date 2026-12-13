"""Concurrent worker groups with matched shared windows (the two-mode campaign's runner).

A group is several ``benchmarks/hardware`` processes, one per member, that start every
timed window together (``HWBENCH_SYNC_DIR``): for example one reader per SNC4 domain, a
Triad on each of the four HBM nodes of a socket, or a dependent-load chase beside a few
streaming neighbours (loaded latency). It generalises ``run_case`` of
``scripts/run_bandwidth_search.py``, which stays unchanged so the November study replays
as recorded.

A member names its CPUs and memory nodes explicitly (the campaign resolves them from the
discovered topology through :mod:`hwbench.roles`; nothing here knows a node number)::

    {"name", "domain", "cpu_role", "mem_role", "kind", "cpus", "nodes", "policy",
     "init", "thp", "bytes", "chunk_bytes"}

``kind`` is ``read``, ``triad``, ``triad_nt``, ``copy``, ``copy_nt`` or ``latency``;
``bytes`` is the process's whole working set (hardware.cpp ``--bytes``). Policies:

- ``membind``: ``numactl --membind=<nodes>``;
- ``interleave``: ``numactl --interleave=<nodes>`` (page-granular OS interleave);
- ``preferred``: ``numactl --preferred=<node>``, exactly one node; a page that falls back
  to another node rejects the launch like any other misplaced page;
- ``firsttouch_own``: the 56-core first-touch comparison. The case builder has already
  split it into one member per domain, each bound to its own local node, so within a
  group it is ``--membind`` of that member's nodes;
- ``firsttouch_bind``: ``--membind`` of several nodes for one multi-domain process. Each
  thread first-touches its own array, so the kernel places it on the listed node nearest
  the thread's CPU; the pages must therefore also be spread over the nodes like an
  interleave's;
- ``local``: no memory flag at all (only ``--physcpubind``), the OS default: each thread's
  pages land on its own CPU's node. ``nodes`` are those nodes (resolved by the case
  builder) and, when there are several, the pages must be spread over them;
- ``preferred_spill``: ``numactl --preferred=<first node>``; the other nodes are where the
  pages beyond the preferred node's free memory may spill. Every page must lie on one of
  them, in any split (the record keeps the split).

Acceptance is stricter than the November study's 99 %: a launch is rejected when *any*
anonymous page of *any* member lies outside the member's allowed nodes (easy to get wrong
under SNC4), or when a spread policy (``SPREAD_POLICIES``) left a node short. The record is
always written, with its rejection reason; nothing is rerun.
"""
from __future__ import annotations

import gzip
import json
import os
import re
import statistics as st
import subprocess
import time
from pathlib import Path
from typing import Any, Callable, Mapping, Sequence

POLICIES = ("membind", "interleave", "preferred", "firsttouch_own", "firsttouch_bind", "local", "preferred_spill")
#: Policies whose pages must be spread over the member's nodes (each node at least half an even share).
SPREAD_POLICIES = ("interleave", "firsttouch_bind", "local")
STREAM_KINDS = ("read", "triad", "triad_nt", "copy", "copy_nt")
LATENCY_KIND = "latency"
KINDS = STREAM_KINDS + (LATENCY_KIND,)
INITS = ("default", "random", "const", "zero")
THP_MODES = ("default", "on", "off")
#: One discarded window and five steady ones.
REPETITIONS = 6
STEADY_WINDOWS = 5
MINIMUM_OVERLAP = 0.95
#: Dependent loads between clock reads of a chase member: at a few hundred ns per load
#: under load this ends the chase's window about a millisecond after the shared deadline.
CHASE_BATCH = 4096
READY_TIMEOUT_S = 240.0


# --------------------------------------------------------------------------- commands
def numactl_args(member: Mapping[str, Any]) -> list[str]:
    """``numactl`` placement of one member: its CPUs and its memory policy."""

    cpus, nodes, policy = list(member["cpus"]), list(member["nodes"]), member["policy"]
    if not cpus or not nodes:
        raise ValueError(f"member {member.get('name')}: needs CPUs and memory nodes")
    if policy not in POLICIES:
        raise ValueError(f"member {member.get('name')}: unknown policy {policy!r}")
    node_list = ",".join(map(str, nodes))
    placement = ["numactl", "--physcpubind=" + ",".join(map(str, cpus))]
    if policy == "local":  # the OS default: nothing but the CPUs
        return placement
    if policy == "interleave":
        mem = f"--interleave={node_list}"
    elif policy == "preferred":
        if len(nodes) != 1:
            raise ValueError(f"member {member.get('name')}: preferred takes exactly one node")
        mem = f"--preferred={node_list}"
    elif policy == "preferred_spill":
        if len(nodes) < 2:
            raise ValueError(f"member {member.get('name')}: preferred_spill needs the preferred node and at least "
                             "one spill node")
        mem = f"--preferred={nodes[0]}"
    else:  # membind; firsttouch_own (one member per domain, bound to its own node); firsttouch_bind
        mem = f"--membind={node_list}"
    return placement + [mem]


def build_command(member: Mapping[str, Any], binary: str | Path, seconds: float,
                  repetitions: int = REPETITIONS) -> list[str]:
    """numactl + hardware.cpp command line of one member (pure).

    Defaults are left off the command line, so a member with ``init``/``thp`` "default" and
    the November read chunk runs exactly the November command.
    """

    kind = member["kind"]
    if kind not in KINDS:
        raise ValueError(f"member {member.get('name')}: unknown kind {kind!r}")
    init = member.get("init") or "default"
    thp = member.get("thp") or "default"
    if init not in INITS or thp not in THP_MODES:
        raise ValueError(f"member {member.get('name')}: init {init!r} / thp {thp!r}")
    if int(member["bytes"]) <= 0:
        raise ValueError(f"member {member.get('name')}: bytes must be positive")
    command = numactl_args(member) + [
        str(binary), "--kind", kind, "--bytes", str(int(member["bytes"])),
    ]
    chunk = int(member.get("chunk_bytes") or 0)
    if kind == LATENCY_KIND:
        if len(member["cpus"]) != 1:
            raise ValueError(f"member {member.get('name')}: a chase runs on exactly one CPU")
        # A chase has no data pattern: the member's init (the case's pattern) is not passed.
        command += ["--chase-batch", str(int(member.get("chase_batch") or CHASE_BATCH))]
    else:
        if chunk and chunk % 512:
            raise ValueError(f"member {member.get('name')}: chunk_bytes must be a multiple of 512")
        if chunk:
            command += ["--read-chunk-bytes" if kind == "read" else "--chunk-bytes", str(chunk)]
        if init != "default":
            command += ["--init", init]
    if thp != "default":
        command += ["--thp", thp]
    command += ["--seconds", f"{seconds:g}", "--repetitions", str(int(repetitions))]
    return command


def member_environment(member: Mapping[str, Any], index: int, count: int, sync: Path,
                       base: Mapping[str, str] | None = None) -> dict[str, str]:
    """OpenMP pinning (one thread per listed CPU, in order) and the shared-window variables."""

    env = dict(os.environ if base is None else base)
    cpus = list(member["cpus"])
    env.update(OMP_NUM_THREADS=str(len(cpus)), OMP_DYNAMIC="FALSE", OMP_PROC_BIND="close",
               OMP_PLACES=",".join("{" + str(c) + "}" for c in cpus),
               HWBENCH_SYNC_DIR=str(sync), HWBENCH_PARTICIPANT=str(index),
               HWBENCH_PARTICIPANTS=str(count))
    # Inherited perf controls from an unrelated run must never be used.
    env.pop("HWBENCH_PERF_CTL", None)
    env.pop("HWBENCH_PERF_ACK", None)
    return env


# --------------------------------------------------------------------------- residency
def parse_numa_maps(text: str) -> dict[str, int]:
    """Anonymous pages per node (string keys, as in the November records) of one process."""

    pages: dict[str, int] = {}
    for line in text.splitlines():
        if " anon=" not in line:
            continue
        for node, count in re.findall(r"\bN(\d+)=(\d+)", line):
            pages[node] = pages.get(node, 0) + int(count)
    return pages


def read_numa_maps(pid: int) -> str:
    return Path(f"/proc/{pid}/numa_maps").read_text()


#: Under a spread policy (``interleave`` and the first-touch ones) every node must hold at least this fraction
#: of an even share of the pages.
INTERLEAVE_MIN_SHARE = 0.5


def residency_violation(pages: Mapping[str, int], nodes: Sequence[int], policy: str = "membind") -> str | None:
    """Why the observed pages break the binding, or None. Threshold: every page.

    Under ``interleave`` the pages must also be spread: each node needs at least half of an even share, so a
    launch whose pages landed on one node of the set is not reported as interleaved.  ``firsttouch_bind`` and
    ``local`` (one multi-domain process whose threads first-touch on their own tiles) are held to the same
    spread.  ``preferred_spill`` and ``membind`` accept any split inside the nodes.
    """

    total = sum(pages.values())
    if not total:
        return "no anonymous pages observed"
    outside = {node: count for node, count in pages.items() if count and int(node) not in nodes}
    if outside:
        shown = ", ".join(f"N{n}={c}" for n, c in sorted(outside.items(), key=lambda kv: int(kv[0])))
        return f"{sum(outside.values())} of {total} anonymous pages outside nodes {list(nodes)} ({shown})"
    if policy in SPREAD_POLICIES and len(nodes) > 1:
        floor = INTERLEAVE_MIN_SHARE * total / len(nodes)
        thin = {node: pages.get(str(node), 0) for node in nodes if pages.get(str(node), 0) < floor}
        if thin:
            shown = ", ".join(f"N{n}={c}" for n, c in sorted(thin.items()))
            return f"{policy} not spread: {shown} of {total} pages, below half an even share over {list(nodes)}"
    return None


# --------------------------------------------------------------------------- running
def _write(path: Path, obj: Any) -> None:
    tmp = path.with_suffix(".tmp")
    tmp.write_text(json.dumps(obj, indent=2) + "\n")
    tmp.replace(path)


def _stop_session(session: Any, dest: Path, suffix: str) -> Any:
    """Stop a telemetry session, keep its raw log gzipped beside the record, return its result."""

    text = session.stop()
    with gzip.open(dest.with_suffix(suffix), "wt") as handle:
        handle.write(text)
    log = getattr(session, "log", None)
    if log is not None:
        Path(log).unlink(missing_ok=True)
    return session.result(text)


def run_group(case: Mapping[str, Any], launch: int, out_dir: Path, binary: str | Path, seconds: float,
              counters_session: Any = None, *, turbostat_session: Any = None,
              repetitions: int = REPETITIONS, record_fields: Mapping[str, Any] | None = None,
              popen: Callable[..., Any] = subprocess.Popen,
              read_numa_maps: Callable[[int], str] = read_numa_maps,
              monotonic: Callable[[], float] = time.monotonic,
              sleep: Callable[[float], None] = time.sleep) -> dict[str, Any]:
    """Run one launch of a group and write ``records/<case>_r<launch>.json``.

    ``counters_session`` is a :class:`hwbench.uncore.Session` (participant 0 controls it)
    and ``turbostat_session`` a :class:`hwbench.turbostat.Sampler`; both are optional.
    ``record_fields`` (campaign id, block, mode, node, role map, tools_missing, ...) are
    stored first. Residency is read from ``/proc/<pid>/numa_maps`` once every member has
    initialised its arrays (its first window's ready file), before the first window ends.
    A rejected launch keeps its reason; a participant that fails without output writes an
    ``error`` record and raises. Nothing is ever rerun.
    """

    out_dir = Path(out_dir)
    name = f"{case['name']}_r{launch}"
    dest = out_dir / "records" / (name + ".json")
    if dest.exists():
        raise RuntimeError(f"Refusing to overwrite {dest}")
    sync = out_dir / "sync" / name
    if sync.exists():
        raise RuntimeError("Stale synchronization files; use a fresh campaign")
    dest.parent.mkdir(parents=True, exist_ok=True)
    members = list(case["members"])
    commands = [build_command(m, binary, seconds, repetitions) for m in members]
    record: dict[str, Any] = dict(schema_version=1)
    record.update(record_fields or {})
    record.update(case=case, launch=launch, results=[], uncore=None, turbostat=None)
    record.setdefault("tools_missing", [])
    processes: list[Any] = []
    started: list[Any] = []
    try:
        for session in (counters_session, turbostat_session):
            if session is not None:
                session.start()
                started.append(session)
        for i, (member, command) in enumerate(zip(members, commands)):
            env = member_environment(member, i, len(members), sync)
            if counters_session is not None and i == 0:
                env.update(counters_session.environment())
            processes.append(popen(command, env=env, stdout=subprocess.PIPE,
                                   stderr=subprocess.PIPE, text=True))
        deadline = monotonic() + READY_TIMEOUT_S
        ready = [sync / f"rep0-ready{i}" for i in range(len(processes))]
        while not all(path.exists() for path in ready):
            if any(proc.poll() is not None for proc in processes) or monotonic() > deadline:
                raise RuntimeError("Participant exited or timed out before the first shared window")
            sleep(0.02)
        record["resident_pages"] = [parse_numa_maps(read_numa_maps(proc.pid)) for proc in processes]
        record["returncodes"] = []
        for proc in processes:
            stdout, stderr = proc.communicate(timeout=READY_TIMEOUT_S + 2 * repetitions * seconds)
            record["returncodes"].append(proc.returncode)
            try:
                result = json.loads(stdout)
            except (TypeError, ValueError):
                raise RuntimeError(f"Participant failed ({proc.returncode}): {(stderr or '')[-2000:]}") from None
            # An invalid checksum exits 1 with its JSON: kept, and the summary rejects it.
            record["results"].append(result)
        if counters_session is not None:
            started.remove(counters_session)
            record["uncore"] = _stop_session(counters_session, dest, ".perf.csv.gz")
        if turbostat_session is not None:
            started.remove(turbostat_session)
            record["turbostat"] = _stop_session(turbostat_session, dest, ".turbostat.txt.gz")
        try:
            record["summary"] = summarize_group(record)
        except ValueError as exc:
            record["rejected"] = str(exc)
        _write(dest, record)
        return record
    except BaseException as exc:
        for proc in processes:
            if proc.poll() is None:
                proc.kill()
            proc.communicate()
        for session in started:
            session.stop()
        record["error"] = str(exc)
        _write(dest, record)
        raise


# --------------------------------------------------------------------------- summary
def _median_range(values: Sequence[float]) -> dict[str, float]:
    return dict(median=st.median(values), low=min(values), high=max(values))


def _socket(domain: Any) -> str | None:
    """``s0`` for ``s0``, ``s0d2`` or ``s0v2``; None for a member over several sockets (``s0+s1``)."""

    if "+" in str(domain or ""):
        return None
    match = re.match(r"^s(\d+)", str(domain or ""))
    return f"s{match.group(1)}" if match else None


def _telemetry(record: Mapping[str, Any], reference: Mapping[str, Any]) -> dict[str, float]:
    """Medians over the steady windows of participant 0's uncore and turbostat fields."""

    from hwbench import turbostat, uncore

    per_window: list[dict[str, Any]] = [{} for _ in reference["samples"]]
    if record.get("uncore"):
        for fields, window, sample in zip(per_window, uncore.windows(record["uncore"], reference),
                                          reference["samples"]):
            fields.update(uncore.sample_fields(window, sample["elapsed_seconds"], 0, None))
    if record.get("turbostat"):
        for fields, window, sample in zip(per_window, turbostat.windows(record["turbostat"], reference),
                                          reference["samples"]):
            fields.update(turbostat.sample_fields(window, sample["elapsed_seconds"], None))
    out: dict[str, float] = {}
    steady = per_window[1:]
    for key in sorted({k for f in steady for k in f}):
        values = [f[key] for f in steady if isinstance(f.get(key), (int, float)) and not isinstance(f.get(key), bool)]
        if values:
            out[key] = st.median(values)
    return out


def summarize_group(record: Mapping[str, Any], minimum_overlap: float = MINIMUM_OVERLAP) -> dict[str, Any]:
    """Per-member and total useful GB/s per matched steady window; chase ns per load.

    Window 0 is discarded. Every steady window must have one planned start for all members
    and at least ``minimum_overlap`` common overlap; useful bytes (``modeled_bytes``, the
    bytes the kernel's loads and stores name, never controller bytes) are summed over the
    members and divided by the enclosing window, as in the November study. A chase
    member's latency is its own window's time over its dependent loads. In a group that
    mixes a chase with streamers the chase's latency is the result (``result`` =
    "latency_ns") and the streamers' GB/s stand beside it. Raises ValueError with the
    reason on rejection.
    """

    case = record["case"]
    members = list(case["members"])
    results = list(record.get("results") or [])
    if len(results) != len(members) or any(not r.get("valid") for r in results):
        raise ValueError("Invalid or incomplete participant group")
    resident_pages = record.get("resident_pages") or []
    if len(resident_pages) != len(results):
        raise ValueError("Missing resident-page observation for a participant")
    for pages, member in zip(resident_pages, members):
        reason = residency_violation(pages, member["nodes"], member.get("policy", "membind"))
        if reason:
            raise ValueError(f"member {member.get('name')}: {reason}")
    counts = {len(r["samples"]) for r in results}
    if len(counts) != 1 or min(counts) < 1 + STEADY_WINDOWS:
        raise ValueError("Need one discarded window and at least five steady windows")
    chase = [m["kind"] == LATENCY_KIND for m in members]
    for result, member, is_chase in zip(results, members, chase):
        steady = result["samples"][1:]
        if is_chase:
            if any(not s.get("loads") for s in steady):
                raise ValueError(f"member {member.get('name')}: a steady chase window has no loads")
        elif sum(s["modeled_bytes"] for s in steady) < 2 * result["working_set_bytes"]:
            raise ValueError("Insufficient work to stream the complete allocated shard twice")

    totals: list[float] = []
    overlaps: list[float] = []
    member_values: list[list[float]] = [[] for _ in members]
    domain_rates: dict[str, list[float]] = {}
    socket_rates: dict[str, list[float]] = {}
    for i in range(1, min(counts)):
        samples = [r["samples"][i] for r in results]
        planned = {s["planned_start_ns"] for s in samples}
        lo, hi = min(s["start_ns"] for s in samples), max(s["end_ns"] for s in samples)
        inner = min(s["end_ns"] for s in samples) - max(s["start_ns"] for s in samples)
        overlap = inner / (hi - lo)
        if len(planned) != 1:
            raise ValueError(f"Unequal planned starts in window {i}")
        if overlap < minimum_overlap:
            raise ValueError(f"Window {i} overlap {overlap:.3f} below {minimum_overlap}")
        duration = (hi - lo) / 1e9
        overlaps.append(overlap)
        domains: dict[str, float] = {}
        sockets: dict[str, float] = {}
        total = 0.0
        for j, (sample, member) in enumerate(zip(samples, members)):
            if chase[j]:
                member_values[j].append((sample["end_ns"] - sample["start_ns"]) / sample["loads"])
                continue
            rate = sample["modeled_bytes"] / duration / 1e9
            member_values[j].append(rate)
            total += rate
            domain = str(member.get("domain"))
            domains[domain] = domains.get(domain, 0.0) + rate
            socket = _socket(member.get("domain"))
            if socket:
                sockets[socket] = sockets.get(socket, 0.0) + rate
        totals.append(total)
        for key, value in domains.items():
            domain_rates.setdefault(key, []).append(value)
        for key, value in sockets.items():
            socket_rates.setdefault(key, []).append(value)

    rows = []
    for member, result, values, is_chase in zip(members, results, member_values, chase):
        stats = _median_range(values)
        row = dict(name=member.get("name"), domain=member.get("domain"), kind=member["kind"],
                   cpu_role=member.get("cpu_role"), mem_role=member.get("mem_role"),
                   policy=member["policy"], cores=len(member["cpus"]), nodes=list(member["nodes"]),
                   init=result.get("init", "default"), thp=result.get("thp", "default"),
                   anon_huge_kb=result.get("anon_huge_kb"))
        if is_chase:
            row.update(ns_per_load=stats["median"], ns_low=stats["low"], ns_high=stats["high"])
        else:
            row.update(gbs=stats["median"], low=stats["low"], high=stats["high"])
        rows.append(row)
    out: dict[str, Any] = dict(name=case["name"], launch=record.get("launch"))
    for key in ("question", "block", "pattern", "scope", "domains_active", "cores_per_domain",
                "total_cores", "layout", "counterpart"):
        if key in case:
            out[key] = case[key]
    out.update(windows=len(overlaps), overlap=min(overlaps), members=rows,
               streamers=sum(not c for c in chase), chasers=sum(chase))
    if any(not c for c in chase):
        stats = _median_range(totals)
        out.update(gbs=stats["median"], low=stats["low"], high=stats["high"],
                   domain_gbs={k: st.median(v) for k, v in domain_rates.items()},
                   socket_gbs={k: st.median(v) for k, v in socket_rates.items()})
    chasers = [r for r in rows if "ns_per_load" in r]
    if len(chasers) == 1:
        out.update(latency_ns=chasers[0]["ns_per_load"], latency_low=chasers[0]["ns_low"],
                   latency_high=chasers[0]["ns_high"])
    out["result"] = "latency_ns" if chasers else "gbs"
    labels = dict(gbs="measured", domain_gbs="measured", socket_gbs="measured",
                  latency_ns="measured", overlap="measured")
    if record.get("uncore") or record.get("turbostat"):
        telemetry = _telemetry(record, results[0])
        out.update(telemetry)
        labels.update({k: "measured" for k in telemetry})
        power = [telemetry[k] for k in ("ts_pkg_power_w_s0", "ts_pkg_power_w_s1") if k in telemetry]
        if len(power) != 2:
            power = [telemetry[k] for k in ("pkg_power_w_s0", "pkg_power_w_s1") if k in telemetry]
        if power and out.get("gbs"):
            # Both packages' energy per useful byte: W / (GB/s) = nJ/B.
            out["pj_per_useful_byte"] = sum(power) / out["gbs"] * 1e3
            labels["pj_per_useful_byte"] = "derived"
        if out.get("ctrl_bandwidth_gbs") and out.get("gbs"):
            out["controller_over_useful"] = out["ctrl_bandwidth_gbs"] / out["gbs"]
            labels["controller_over_useful"] = "derived"
    out["labels"] = {k: v for k, v in labels.items() if k in out}
    return out
