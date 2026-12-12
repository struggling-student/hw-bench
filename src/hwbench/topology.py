"""Discover CPU sockets, NUMA memory tiers and the clustering mode without assuming node numbers.

The same Xeon Max node boots as Flat Quadrant (one DDR and one HBM node per socket) or Flat SNC4 (four
DDR+HBM domains per socket), and node numbers mean different things in the two: ``--membind=2`` is
socket-0 HBM under Quadrant but a socket-0 DDR domain under SNC4.  Everything here is read from sysfs
(``lscpu`` only adds the model name on a live system), so a fixture tree can stand in for the node, and
callers resolve memory by role (``hwbench.roles``) from the result instead of from node literals.
"""

from __future__ import annotations

import argparse
import json
import platform
import re
import subprocess
import sys
from pathlib import Path
from typing import Any

NODE_ROOT = "/sys/devices/system/node"
CPU_ROOT = "/sys/devices/system/cpu"
KIB = 1024
GIB = 2**30
SNC4_DOMAINS_PER_SOCKET = 4
EXIT_MISMATCH = 2


def _text(path: Path) -> str:
    try:
        return path.read_text(encoding="utf-8").strip()
    except OSError:
        return ""


def _expand_cpu_list(spec: str) -> list[int]:
    cpus: list[int] = []
    for part in filter(None, (item.strip() for item in spec.split(","))):
        if "-" in part:
            start, end = (int(value) for value in part.split("-", 1))
            cpus.extend(range(start, end + 1))
        else:
            cpus.append(int(part))
    return cpus


def _numbered(base: Path, prefix: str) -> list[tuple[int, Path]]:
    """``prefixN`` entries of a sysfs directory, by N."""

    found = []
    for path in base.glob(f"{prefix}[0-9]*"):
        suffix = path.name[len(prefix):]
        if suffix.isdigit():
            found.append((int(suffix), path))
    return sorted(found)


def _lscpu() -> dict[str, Any]:
    """``lscpu --json`` fields, or an empty dict where lscpu is missing or fails."""

    try:
        completed = subprocess.run(["lscpu", "--json"], check=True, capture_output=True, text=True)
        return {row["field"].rstrip(":"): row.get("data") for row in json.loads(completed.stdout)["lscpu"]}
    except (OSError, subprocess.CalledProcessError, ValueError, KeyError):
        return {}


def _lscpu_cpus() -> tuple[dict[int, int], set[tuple[int, Any]]]:
    rows = subprocess.run(["lscpu", "-p=CPU,SOCKET,CORE"], check=True, capture_output=True, text=True).stdout
    cpu_to_socket: dict[int, int] = {}
    core_keys: set[tuple[int, Any]] = set()
    for line in rows.splitlines():
        if not line or line.startswith("#"):
            continue
        cpu, socket, core = (int(value) for value in line.split(","))
        cpu_to_socket[cpu] = socket
        core_keys.add((socket, core))
    return cpu_to_socket, core_keys


def _sysfs_cpus(cpu_root: Path) -> tuple[dict[int, int], set[tuple[int, Any]], int] | None:
    """Socket and physical-core key of every online CPU, and threads per core; None without the files."""

    online = _text(cpu_root / "online")
    cpus = _expand_cpu_list(online) if online else [cpu for cpu, _ in _numbered(cpu_root, "cpu")]
    if not cpus:
        return None
    cpu_to_socket: dict[int, int] = {}
    core_keys: set[tuple[int, Any]] = set()
    threads = 0
    for cpu in cpus:
        topology = cpu_root / f"cpu{cpu}" / "topology"
        package = _text(topology / "physical_package_id")
        if not package:
            return None
        siblings = tuple(_expand_cpu_list(_text(topology / "thread_siblings_list") or str(cpu)))
        cpu_to_socket[cpu] = int(package)
        core_keys.add((int(package), siblings))
        threads = max(threads, len(siblings))
    return cpu_to_socket, core_keys, threads


def _numa_mode(memory_mode: str, sockets: list[dict[str, Any]]) -> str:
    if memory_mode == "cache":
        return "cache"
    per_socket = {len(s["cpu_nodes"]) for s in sockets}
    if per_socket == {1}:
        return "quadrant"
    if per_socket == {SNC4_DOMAINS_PER_SOCKET}:
        return "snc4"
    return "unknown"


def _domains(nodes: list[dict[str, Any]], distance) -> list[dict[str, Any]]:
    """One domain per CPU-bearing node; its HBM node is the nearest CPU-less memory node (a tie is an error)."""

    hbm = [node["node"] for node in nodes if node["memory_tier"] == "hbm"]
    cpu_nodes = sorted(
        (node for node in nodes if node["has_cpus"]),
        key=lambda node: (node["socket"] is None, node["socket"] or 0, node["cpus"][0]),
    )
    domains: list[dict[str, Any]] = []
    next_index: dict[Any, int] = {}
    for node in cpu_nodes:
        index = next_index.get(node["socket"], 0)
        next_index[node["socket"]] = index + 1
        hbm_node = None
        if hbm:
            ranked = sorted((distance(node["node"], h), h) for h in hbm)
            nearest = [h for d, h in ranked if d == ranked[0][0]]
            if len(nearest) > 1:
                raise ValueError(f"CPU node {node['node']}: HBM nodes {nearest} tie at distance {ranked[0][0]}")
            hbm_node = nearest[0]
        domains.append(
            {
                "id": f"s{node['socket']}d{index}",
                "socket": node["socket"],
                "index": index,
                "cpu_node": node["node"],
                "cpus": node["cpus"],
                "ddr_node": node["node"],
                "hbm_node": hbm_node,
            }
        )
    return domains


def discover(root: str | Path = NODE_ROOT, cpu_root: str | Path = CPU_ROOT) -> dict[str, Any]:
    """Return a machine-readable socket/tier/domain map derived from Linux topology.

    ``root`` and ``cpu_root`` may point at a copy of ``/sys/devices/system/{node,cpu}``; hostname, CPU model
    and architecture are filled in for the live system only (None for a copy).
    """

    base, cpu_base = Path(root), Path(cpu_root)
    live = cpu_base == Path(CPU_ROOT)
    lscpu = _lscpu() if live else {}
    from_sysfs = _sysfs_cpus(cpu_base)
    if from_sysfs is not None:
        cpu_to_socket, core_keys, threads_per_core = from_sysfs
    elif live:
        cpu_to_socket, core_keys = _lscpu_cpus()
        threads_per_core = int(lscpu.get("Thread(s) per core") or 0)
    else:
        raise ValueError(f"{cpu_base}: no cpuN/topology/physical_package_id to map CPUs to sockets")

    nodes: list[dict[str, Any]] = []
    for node_id, node_dir in _numbered(base, "node"):
        cpu_spec = _text(node_dir / "cpulist")
        cpus = _expand_cpu_list(cpu_spec)
        meminfo = _text(node_dir / "meminfo")
        match = re.search(r"MemTotal:\s+(\d+)\s+kB", meminfo)
        memory_bytes = int(match.group(1)) * KIB if match else 0
        distances = [int(value) for value in _text(node_dir / "distance").split()]
        sockets = sorted({cpu_to_socket[cpu] for cpu in cpus if cpu in cpu_to_socket})
        nodes.append(
            {
                "node": node_id,
                "cpulist": cpu_spec,
                "cpus": cpus,
                "has_cpus": bool(cpus),
                "socket": sockets[0] if len(sockets) == 1 else None,
                "memory_bytes": memory_bytes,
                "memory_gib": memory_bytes / GIB,
                "distances": distances,
            }
        )

    # A node's distance row lists every node in id order: node b's column is its position.
    column = {node["node"]: position for position, node in enumerate(nodes)}
    by_id = {node["node"]: node for node in nodes}

    def distance(a: int, b: int) -> int:
        return by_id[a]["distances"][column[b]]

    memory_only = [node for node in nodes if node["memory_bytes"] and not node["has_cpus"]]
    mode = "flat" if memory_only else "cache"
    cpu_nodes = [node for node in nodes if node["has_cpus"]]
    for node in nodes:
        if node["has_cpus"]:
            node["memory_tier"] = "ddr"
            continue
        if node["memory_bytes"]:
            node["memory_tier"] = "hbm"
            candidates = [
                (distance(node["node"], candidate["node"]), candidate)
                for candidate in cpu_nodes
                if column[candidate["node"]] < len(node["distances"])
            ]
            if candidates:
                _, local = min(candidates, key=lambda item: item[0])
                node["local_cpu_node"] = local["node"]
                node["socket"] = local["socket"]
        else:
            node["memory_tier"] = "none"

    sockets: list[dict[str, Any]] = []
    for socket in sorted(set(cpu_to_socket.values())):
        socket_nodes = [node for node in nodes if node.get("socket") == socket]
        physical_cores = len({core for sock, core in core_keys if sock == socket})
        sockets.append(
            {
                "socket": socket,
                "physical_cores": physical_cores,
                "logical_cpus": sorted(cpu for cpu, sock in cpu_to_socket.items() if sock == socket),
                "cpu_nodes": [node["node"] for node in socket_nodes if node["has_cpus"]],
                "ddr_nodes": [node["node"] for node in socket_nodes if node["memory_tier"] == "ddr"],
                "hbm_nodes": [node["node"] for node in socket_nodes if node["memory_tier"] == "hbm"],
            }
        )

    result: dict[str, Any] = {
        "schema_version": "1.0",
        "hostname": platform.node() if live else None,
        "cpu_model": lscpu.get("Model name"),
        "architecture": lscpu.get("Architecture") or (platform.machine() if live else None),
        "memory_mode": mode,
        "numa_mode": _numa_mode(mode, sockets),
        "socket_count": len(sockets),
        "physical_cores": len(core_keys),
        "logical_cpus": len(cpu_to_socket),
        "threads_per_core": threads_per_core,
        "sockets": sockets,
        "numa_nodes": nodes,
        "domains": _domains(nodes, distance),
        "slit": [node["distances"] for node in nodes],
        "mapping_method": "CPU-bearing nodes are DDR; CPU-less memory nodes are HBM and are paired to the nearest CPU node by NUMA distance.",
    }
    from hwbench.roles import role_table

    result["role_map"] = role_table(result)
    return result


def main(argv: list[str] | None = None) -> int:
    from hwbench.roles import ModeMismatch, check_mode

    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path)
    parser.add_argument("--expect-mode", choices=("cache", "flat"))
    parser.add_argument("--expect-numa-mode", choices=("snc4", "quadrant"),
                        help="require Flat, this clustering mode, SMT off and 56 cores per socket (exit 2 otherwise)")
    parser.add_argument("--root", default=NODE_ROOT, help="sysfs node directory (a fixture in tests)")
    parser.add_argument("--cpu-root", default=CPU_ROOT, help="sysfs cpu directory (a fixture in tests)")
    args = parser.parse_args(argv)
    if args.expect_numa_mode and args.expect_mode == "cache":
        parser.error("--expect-numa-mode applies to Flat mode only")
    result = discover(args.root, args.cpu_root)
    if args.expect_numa_mode:
        try:
            check_mode(result, args.expect_numa_mode)
        except ModeMismatch as mismatch:
            print(mismatch, file=sys.stderr)
            return EXIT_MISMATCH
    if args.expect_mode and result["memory_mode"] != args.expect_mode:
        raise SystemExit(
            f"expected {args.expect_mode} mode, detected {result['memory_mode']} on {result['hostname']}"
        )
    payload = json.dumps(result, indent=2, sort_keys=True) + "\n"
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(payload, encoding="utf-8")
    else:
        print(payload, end="")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
