"""Memory and core roles resolved from a discovered topology, never from node literals.

A launch says "the local HBM of domain s0d2" or "the DDR of the other socket"; this module turns that into
node and CPU numbers using ``hwbench.topology.discover()`` output, so the same case resolves correctly
under Flat Quadrant (one DDR+HBM domain per socket) and Flat SNC4 (four per socket).  Every function is
pure over the topology dict.

Quadrant has no hardware domains below the socket.  For the Quadrant counterparts of per-domain cases, and
for the "spread" core layout, a socket is cut into 4 blocks of consecutive logical CPUs ("virtual
domains"); the assumption, recorded in ``VIRTUAL_DOMAIN_ASSUMPTION``, is that these are the cores SNC4
groups into its domains on the same hardware (SNC4 domain d holds cpus 14d..14d+13).
"""

from __future__ import annotations

import re
from typing import Any

CORES_PER_SOCKET = 56
DOMAINS_PER_SOCKET = 4
ROLES = (
    "local_hbm", "local_ddr",
    "tile_hbm", "tile_ddr",
    "remote_hbm", "remote_ddr",
    "socket_hbm", "socket_ddr",
    # Added for the SNC4 gap blocks, after the original roles so the role map keeps its first keys.
    "tile1_hbm", "tile2_hbm", "tile3_hbm",
    "tile1_ddr", "tile2_ddr", "tile3_ddr",
    "local_both",
)
LAYOUTS = ("packed", "spread")
NUMA_MODES = ("quadrant", "snc4")
VIRTUAL_DOMAIN_ASSUMPTION = (
    "Under Quadrant each socket is cut into 4 blocks of consecutive logical CPUs (virtual domains s<S>v0..v3); "
    "they are assumed to be the cores SNC4 groups into its 4 domains on the same hardware."
)


class ModeMismatch(SystemExit):
    """The node is not in the memory/clustering mode the campaign expects."""


_SOCKET = re.compile(r"s(\d+)")
_DOMAIN = re.compile(r"s(\d+)d(\d+)")
_VIRTUAL = re.compile(r"s(\d+)v(\d+)")
_TILE = re.compile(r"tile([1-3]?)")


def _socket_entry(topo: dict[str, Any], socket: int) -> dict[str, Any]:
    for entry in topo["sockets"]:
        if entry["socket"] == socket:
            return entry
    raise ValueError(f"no socket {socket} (sockets {[s['socket'] for s in topo['sockets']]})")


def _socket_domains(topo: dict[str, Any], socket: int) -> list[dict[str, Any]]:
    return sorted((d for d in topo["domains"] if d["socket"] == socket), key=lambda d: d["index"])


def _domain(topo: dict[str, Any], domain_id: str) -> dict[str, Any]:
    for d in topo["domains"]:
        if d["id"] == domain_id:
            return d
    raise ValueError(f"no domain {domain_id!r} under {topo.get('numa_mode')} (domains {[d['id'] for d in topo['domains']]})")


def _socket_number(socket: int | str) -> int:
    if isinstance(socket, int):
        return socket
    match = _SOCKET.fullmatch(socket)
    if not match:
        raise ValueError(f"socket {socket!r} is neither a number nor 's<N>'")
    return int(match.group(1))


def virtual_domains(topo: dict[str, Any], socket: int | str) -> list[dict[str, Any]]:
    """Quadrant only: the 4 blocks of consecutive logical CPUs of a socket, with the socket's memory nodes.

    Each is ``{"id": "s0v1", "socket", "index", "cpus", "ddr_node", "hbm_node"}``; see
    ``VIRTUAL_DOMAIN_ASSUMPTION``.
    """

    if topo.get("numa_mode") != "quadrant":
        raise ValueError(f"virtual domains stand in for SNC4 domains under Quadrant only; numa_mode is {topo.get('numa_mode')}")
    number = _socket_number(socket)
    cpus = sorted(_socket_entry(topo, number)["logical_cpus"])
    if not cpus or len(cpus) % DOMAINS_PER_SOCKET:
        raise ValueError(f"socket {number}: {len(cpus)} CPUs do not split into {DOMAINS_PER_SOCKET} equal blocks")
    (home,) = _socket_domains(topo, number)
    size = len(cpus) // DOMAINS_PER_SOCKET
    blocks = []
    for index in range(DOMAINS_PER_SOCKET):
        block = cpus[index * size:(index + 1) * size]
        if block != list(range(block[0], block[0] + size)):
            raise ValueError(f"socket {number}: block {index} {block} is not consecutive logical CPUs")
        blocks.append({"id": f"s{number}v{index}", "socket": number, "index": index, "cpus": block,
                       "ddr_node": home["ddr_node"], "hbm_node": home["hbm_node"]})
    return blocks


def _memory_domain(topo: dict[str, Any], domain_id: str) -> dict[str, Any]:
    """The hardware domain whose memory a (possibly virtual) domain id uses."""

    virtual = _VIRTUAL.fullmatch(domain_id)
    if virtual:
        ids = [v["id"] for v in virtual_domains(topo, int(virtual.group(1)))]
        if domain_id not in ids:
            raise ValueError(f"no virtual domain {domain_id!r} (have {ids})")
        (home,) = _socket_domains(topo, int(virtual.group(1)))
        return home
    return _domain(topo, domain_id)


def memory_nodes(topo: dict[str, Any], domain_id: str, role: str) -> list[int]:
    """NUMA nodes of ``role`` seen from ``domain_id`` ("s0d2"; "s0v2" for a Quadrant virtual domain).

    local_*: the domain's own node; tile_*: the next domain of the same socket (index+1 mod 4, SNC4
    only); tile<n>_* (n = 1, 2, 3): the domain with index (index+n) mod 4 of the same socket (tile1_* is
    tile_*); remote_*: the domain with the same index on the other socket; socket_*: every node of that
    tier on the domain's socket; local_both: the domain's own DDR and HBM nodes.
    """

    if role not in ROLES:
        raise ValueError(f"unknown role {role!r}; roles are {', '.join(ROLES)}")
    place, tier = role.split("_")
    tiers = ("ddr", "hbm") if tier == "both" else (tier,)
    home = _memory_domain(topo, domain_id)
    tile = _TILE.fullmatch(place)
    if place == "local":
        targets = [home]
    elif tile:
        if topo.get("numa_mode") != "snc4":
            raise ValueError(f"{role} needs SNC4 domains; numa_mode is {topo.get('numa_mode')} (one domain per socket)")
        same = _socket_domains(topo, home["socket"])
        targets = [same[(home["index"] + int(tile.group(1) or 1)) % len(same)]]
    elif place == "remote":
        others = sorted({d["socket"] for d in topo["domains"]} - {home["socket"]})
        if len(others) != 1:
            raise ValueError(f"{role} needs exactly one other socket; found {others}")
        targets = [d for d in _socket_domains(topo, others[0]) if d["index"] == home["index"]]
        if not targets:
            raise ValueError(f"socket {others[0]} has no domain with index {home['index']}")
    else:
        targets = _socket_domains(topo, home["socket"])
    for t in tiers:
        if any(d[f"{t}_node"] is None for d in targets):
            raise ValueError(f"{domain_id}: no {t.upper()} node for {role} (memory_mode {topo.get('memory_mode')})")
    return sorted({d[f"{t}_node"] for d in targets for t in tiers})


def role_nodes(topo: dict[str, Any], domain_id: str, mem_role: str) -> list[int]:
    """Nodes of ``mem_role``: one role (:func:`memory_nodes`) or several joined by "+" ("local_hbm+local_ddr").

    Joined roles keep the listed order without repeats, so the first node is the first role's (the preferred
    node of a ``preferred_spill`` member).
    """

    out: list[int] = []
    for role in mem_role.split("+"):
        for node in memory_nodes(topo, domain_id, role):
            if node not in out:
                out.append(node)
    return out


def _blocks(topo: dict[str, Any], socket: int) -> list[list[int]]:
    """The 4 CPU blocks of a socket that "spread" draws from: SNC4 domains, or Quadrant virtual domains."""

    mode = topo.get("numa_mode")
    if mode == "snc4":
        return [d["cpus"] for d in _socket_domains(topo, socket)]
    if mode == "quadrant":
        return [v["cpus"] for v in virtual_domains(topo, socket)]
    raise ValueError(f"spread layout needs Quadrant or SNC4; numa_mode is {mode}")


def cores(topo: dict[str, Any], scope: str, k: int, layout: str = "packed") -> list[int]:
    """``k`` logical CPUs of ``scope`` (a socket "s0", a domain "s0d1", or a Quadrant virtual domain "s0v1").

    packed: the first k CPUs of the scope.  spread: k/4 CPUs from the start of each of the socket's 4
    blocks (only for a whole socket, which under Quadrant is also its one domain).
    """

    if layout not in LAYOUTS:
        raise ValueError(f"unknown layout {layout!r}; layouts are {', '.join(LAYOUTS)}")
    blocks: list[list[int]] | None = None
    if _SOCKET.fullmatch(scope):
        socket = int(_SOCKET.fullmatch(scope).group(1))
        cpus = sorted(_socket_entry(topo, socket)["logical_cpus"])
        if layout == "spread":
            blocks = _blocks(topo, socket)
    elif _DOMAIN.fullmatch(scope):
        domain = _domain(topo, scope)
        cpus = list(domain["cpus"])
        if layout == "spread":
            if sorted(cpus) != sorted(_socket_entry(topo, domain["socket"])["logical_cpus"]):
                raise ValueError(f"spread is over the 4 blocks of a socket; {scope} is one SNC4 domain, use packed")
            blocks = _blocks(topo, domain["socket"])
    elif _VIRTUAL.fullmatch(scope):
        matches = [v for v in virtual_domains(topo, int(_VIRTUAL.fullmatch(scope).group(1))) if v["id"] == scope]
        if not matches:
            raise ValueError(f"no virtual domain {scope!r}")
        cpus = list(matches[0]["cpus"])
        if layout == "spread":
            raise ValueError(f"spread is over the 4 blocks of a socket; {scope} is one block, use packed")
    else:
        raise ValueError(f"scope {scope!r} is not 's<N>', 's<N>d<M>' or 's<N>v<M>'")

    if not isinstance(k, int) or k < 1:
        raise ValueError(f"k must be a positive integer, got {k!r}")
    if k > len(cpus):
        raise ValueError(f"{k} cores requested, {scope} has {len(cpus)}")
    if blocks is None:
        return cpus[:k]
    if k % len(blocks):
        raise ValueError(f"spread needs k divisible by {len(blocks)} (one share per block), got {k}")
    share = k // len(blocks)
    if share > min(len(block) for block in blocks):
        raise ValueError(f"{share} cores per block requested, the smallest block of {scope} has {min(map(len, blocks))}")
    return sorted(cpu for block in blocks for cpu in block[:share])


def role_table(topo: dict[str, Any]) -> dict[str, dict[str, Any]]:
    """Every role of every domain: ``{domain_id: {"cpus": [...], role: [nodes] | None}}``.

    A role that does not exist in this mode (tile roles under Quadrant, HBM roles under Cache) is None.
    """

    table: dict[str, dict[str, Any]] = {}
    for d in topo["domains"]:
        row: dict[str, Any] = {"cpus": list(d["cpus"])}
        for role in ROLES:
            try:
                row[role] = memory_nodes(topo, d["id"], role)
            except ValueError:
                row[role] = None
        table[d["id"]] = row
    return table


def check_mode(topo: dict[str, Any], expected: str) -> None:
    """Raise ModeMismatch unless the node is Flat ``expected`` (quadrant|snc4), SMT off, 56 cores per socket."""

    if expected not in NUMA_MODES:
        raise ValueError(f"expected numa mode must be one of {', '.join(NUMA_MODES)}, got {expected!r}")
    problems = []
    if topo.get("memory_mode") != "flat":
        problems.append(f"memory mode {topo.get('memory_mode')}")
    if topo.get("numa_mode") != expected:
        problems.append(f"numa mode {topo.get('numa_mode')}")
    if topo.get("threads_per_core") != 1:
        problems.append(f"{topo.get('threads_per_core')} threads per core")
    per_socket = [s.get("physical_cores") for s in topo.get("sockets") or []]
    if not per_socket or any(n != CORES_PER_SOCKET for n in per_socket):
        problems.append(f"physical cores per socket {per_socket}")
    if problems:
        raise ModeMismatch(
            f"mode mismatch on {topo.get('hostname') or 'this node'}: expected flat/{expected}, 1 thread per core, "
            f"{CORES_PER_SOCKET} cores per socket; found " + ", ".join(problems)
        )
