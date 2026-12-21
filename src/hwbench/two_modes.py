"""The two-mode campaign's case list, written in roles, resolved per node (Flat Quadrant and Flat SNC4).

One list runs on both nodes: a case names domains by socket and index, cores by count, and memory by
role ("the local HBM of the domain"), never by node number, so ``--membind=2`` can never mean HBM on
one node and DDR on the other.  Under SNC4 a domain is a NUMA domain (``s0d2``); under Quadrant it is
the 14-CPU block with the same CPUs (``s0v2``, :func:`hwbench.roles.virtual_domains`) and its local
memory is the socket's node, so "4 domains x k cores, each on its local HBM" is on Quadrant the
spread 4k-core socket case with the same CPU ids and the same process structure.  Case names are
identical on both nodes; the analysis joins the two modes by name.

A case that does not exist in a mode (a cross-tile role under Quadrant) is kept with ``skip`` set to
the reason and is not launched; ``counterpart`` names the case to compare it with on the other node.
A case that would repeat another case of the campaign exactly is kept with ``same_as`` and is not
launched either; it names a case of an earlier block (the Q3 blocks run first), so its data exists
before it is asked for.  The one deliberate repeat is the drift anchor (:func:`_anchor`): the 56-core
HBM read of socket 0 is launched in every block under its own name, so the drift between blocks and
days is measured on one fixed case against the ~5% threshold rather than assumed.  Every function here is pure over the discovered topology (Python 3.9: it runs on
the node).
"""

from __future__ import annotations

import math
import re
from typing import Any, Iterable

from hwbench import roles

GIB = 2**30
MIB = 2**20
#: Working set of one active domain: 8 GiB per socket, the November study's and E7c's socket size.
DOMAIN_BYTES = 2 * GIB
#: A dependent-load chase's ring: far beyond the 112.5 MB LLC of a socket.
CHASE_BYTES = GIB
#: Chunk of the shared-window kernels (read: --read-chunk-bytes, Triad/Copy: --chunk-bytes).
CHUNK_BYTES = 4 * MIB
SECONDS = 2.0
#: One discarded window and five steady ones (groups.REPETITIONS).
REPETITIONS = 6
LAUNCHES = 3
#: Largest sum of working sets placed on one HBM node: a 16 GiB SNC4 HBM node with margin.
HBM_NODE_BUDGET = 12 * GIB

#: The SNC4 gap blocks: cross-tile geometry, software placement and capacity, hybrid HBM+DDR at socket scale,
#: and the gddr diagnostic of the one-domain DDR read (added 2026-12-14, docs/TWO_MODES.md section 3.3) with its
#: CPU-set sweep gsweep (section 3.4), and gfill, the reference-table cells no block had measured (added
#: 2026-12-21, section 3.5).
#: They run on the SNC4 node only and after the campaign's blocks, so every ``same_as`` they name exists.
GAP_BLOCKS = ("gsmoke", "gtile", "gplace", "ghybrid", "gddr", "gsweep", "gfill")
BLOCK_ORDER = ("smoke", "q3a", "q3b", "q1", "q2q5", "q4", "q6", "q7q8", "q9") + GAP_BLOCKS
OPTIONAL_BLOCKS = ("q9",)
#: Machinery checks: one launch per case, and the first failed or rejected launch stops the block.
SMOKE_BLOCKS = ("smoke", "gsmoke")
#: Launches per case: the smoke blocks check the machinery once per case.
BLOCK_LAUNCHES = {block: 1 for block in SMOKE_BLOCKS}
EVENT_SETS = ("base", "boxes")

#: The only reasons a case is not launched in a mode (the campaign design).
SKIP_TILE = "n/a in quadrant: tile_* roles need SNC4 domains (Quadrant has one memory domain per socket)"
SKIP_SNC4_GAP = ("n/a in quadrant: SNC4 gap block (Quadrant counterpart listed in "
                 "analysis/two_modes/quadrant_reference.csv)")
SKIP_REASONS = (SKIP_TILE, SKIP_SNC4_GAP)

STREAM_KINDS = ("read", "triad", "copy")


# --------------------------------------------------------------------------- specification
def _group(index: int | None, k: int, mem_role: str, kind: str = "read", *, socket: int | None = 0, offset: int = 0,
           policy: str = "membind", thp: str = "default", cpu_role: str = "domain",
           nbytes: int = DOMAIN_BYTES, stride: int = 1, picks: Iterable[int] | None = None) -> dict[str, Any]:
    """One member in roles: ``k`` cores of domain ``index`` of ``socket`` (index None: the whole socket's first
    k; socket None too: one process over every socket, k/sockets cores of each, cpu_role "node").
    In a domain, the cores are the domain's CPUs ``offset``, ``offset + stride``, ... (k of them), or, with
    ``picks``, exactly the CPUs at those positions of the domain (k of them; an irregular set).

    ``mem_role`` is one role of :mod:`hwbench.roles` or several joined by "+" (:func:`hwbench.roles.role_nodes`).
    """

    if stride < 1 or (stride > 1 and index is None):
        raise ValueError("a stride is for the cores of one domain, and at least 1")
    if picks is not None:
        picks = sorted(picks)
        if index is None or offset or stride != 1 or len(set(picks)) != k or len(picks) != k:
            raise ValueError("picks are k different positions of one domain, without an offset or a stride")
    return dict(socket=socket, index=index, k=k, offset=offset, mem_role=mem_role, kind=kind, policy=policy,
                thp=thp, cpu_role=cpu_role, bytes=nbytes, stride=stride, picks=picks)


def _domains(d: int, k: int, mem_role: str, kind: str = "read", socket: int = 0, **extra) -> list[dict[str, Any]]:
    return [_group(i, k, mem_role, kind, socket=socket, **extra) for i in range(d)]


def _spec(name: str, question: str, block: str, groups: list[dict[str, Any]], *, pattern: str = "random",
          layout: str | None = None, counterpart: str | None = None, snc4_only: str | None = None,
          same_as: str | None = None, event_set: str = "base", note: str | None = None,
          note_quadrant: str | None = None, note_snc4: str | None = None,
          control_of: str | None = None) -> dict[str, Any]:
    """One case in roles.  ``control_of`` names an earlier case this one repeats on purpose, launched again in
    its own block as a same-day control (never ``same_as``: the point is a new measurement)."""

    return dict(name=name, question=question, block=block, groups=groups, pattern=pattern, layout=layout,
                counterpart=counterpart or name, snc4_only=snc4_only, same_as=same_as, event_set=event_set,
                note=note, note_quadrant=note_quadrant, note_snc4=note_snc4, control_of=control_of)


Q3_CORES = (4, 6, 8, 10, 12, 14)
Q3_DDR_CORES = (4, 8, 14)


def _in_q3(kind: str, tier: str, k: int, d: int) -> str | None:
    """The Q3 spread case with ``d`` domains of ``k`` cores on local ``tier``, if Q3 has it (the same members)."""

    if tier == "hbm" and kind in ("read", "triad") and k in Q3_CORES:
        return f"q3_{kind}_hbm_k{k:02d}_d{d}_spread_random"
    if tier == "ddr" and kind == "read" and d == 4 and k in Q3_DDR_CORES:
        return f"q3_read_ddr_k{k:02d}_d4_spread_random"
    return None


def _q1() -> list[dict[str, Any]]:
    out = []
    for kind in STREAM_KINDS:
        for tier in ("hbm", "ddr"):
            role = f"local_{tier}"
            for k in (1, 2, 4, 7, 10, 14):
                out.append(_spec(f"q1_{kind}_{tier}_k{k:02d}_d1_random", "Q1", "q1", _domains(1, k, role, kind),
                                 layout="packed" if k < 14 else None, same_as=_in_q3(kind, tier, k, 1),
                                 note_quadrant=f"Quadrant: {k} cores of the first 14-CPU block (s0v0) on the socket's {tier.upper()} node"))
            out.append(_spec(f"q1_{kind}_{tier}_k14_d4_random", "Q1", "q1", _domains(4, 14, role, kind),
                             same_as=_in_q3(kind, tier, 14, 4),
                             note_quadrant=f"Quadrant: 56 cores as 4 blocks of 14, one process each, on the socket's {tier.upper()} node"))
    return out


def _q2() -> list[dict[str, Any]]:
    out = []
    for kind in ("read", "triad"):
        for d in (1, 2, 3, 4):
            out.append(_spec(f"q2_{kind}_hbm_k14_d{d}_random", "Q2", "q2q5", _domains(d, 14, "local_hbm", kind),
                             same_as=_in_q3(kind, "hbm", 14, d),
                             note_quadrant=f"Quadrant: {d} block(s) of 14 cores on the socket's HBM node, against its 56-core socket"))
    return out


def _packed(total: int, kind: str, mem_role: str = "local_hbm") -> list[dict[str, Any]]:
    """Cores 0..total-1 of socket 0: one process per domain (block), each on its local memory."""

    groups, index = [], 0
    while total > 0:
        groups.append(_group(index, min(14, total), mem_role, kind))
        total -= 14
        index += 1
    return groups


def _q3(kind: str, block: str) -> list[dict[str, Any]]:
    out = []
    for k in Q3_CORES:
        for d in (1, 2, 3, 4):
            out.append(_spec(f"q3_{kind}_hbm_k{k:02d}_d{d}_spread_random", "Q3", block,
                             _domains(d, k, "local_hbm", kind), layout="spread",
                             note_quadrant=f"Quadrant: {k} cores in each of {d} 14-CPU block(s), one process per block, on the socket's HBM node"))
    for total in (16, 24, 32, 40, 48, 56):
        same = f"q3_{kind}_hbm_k14_d4_spread_random" if total == 56 else None
        out.append(_spec(f"q3_{kind}_hbm_t{total:02d}_packed_random", "Q3", block, _packed(total, kind),
                         layout="packed", same_as=same,
                         note=f"cores 0-{total - 1} of socket 0; one process per domain (block) holding them, each on its local HBM"))
    return out


def _q3_ddr() -> list[dict[str, Any]]:
    return [_spec(f"q3_read_ddr_k{k:02d}_d4_spread_random", "Q3", "q3b", _domains(4, k, "local_ddr"), layout="spread",
                  note="DDR power-point control") for k in Q3_DDR_CORES]


def _q4() -> list[dict[str, Any]]:
    local = "q4_read_hbm_local_k14_d1_random"
    one_node = ("Quadrant: socket_hbm is the socket's one HBM node, so this interleave is the binding of "
                f"{local} (the hardware interleave)")
    out = [
        _spec(local, "Q4", "q4", _domains(1, 14, "local_hbm"), same_as=_in_q3("read", "hbm", 14, 1)),
        _spec("q4_read_hbm_tile_k14_d1_random", "Q4", "q4", _domains(1, 14, "tile_hbm"), snc4_only=SKIP_TILE,
              counterpart=local,
              note=f"cross-tile read; closest Quadrant equivalent: {local} on the socket node, whose hardware "
                   "interleave already sends most of a block's traffic to the other quadrants"),
        _spec("q4_read_hbm_remote_k14_d1_random", "Q4", "q4", _domains(1, 14, "remote_hbm")),
    ]
    for thp in ("on", "off"):
        out.append(_spec(f"q4_read_hbm_interleave_k14_d1_thp{thp}_random", "Q4", "q4",
                         _domains(1, 14, "socket_hbm", policy="interleave", thp=thp),
                         note_snc4=f"page interleave over the socket's 4 HBM nodes, THP {thp}", note_quadrant=one_node + f", THP {thp}"))
    out.append(_spec("q4_read_hbm_firsttouch_k56_s0_random", "Q4", "q4",
                     _domains(4, 14, "local_hbm", policy="firsttouch_own"), same_as=_in_q3("read", "hbm", 14, 4),
                     note_snc4="each domain's process first-touches its own HBM node (the binding of the "
                               "membind case: the same command)",
                     note_quadrant="Quadrant: first touch and interleave both place every page on the socket's HBM node; "
                                   "run as named"))
    for thp in ("on", "off"):
        out.append(_spec(f"q4_read_hbm_interleave_k56_s0_thp{thp}_random", "Q4", "q4",
                         [_group(None, 56, "socket_hbm", policy="interleave", thp=thp, cpu_role="socket",
                                 nbytes=4 * DOMAIN_BYTES)],
                         note_snc4=f"one 56-core process, OS page interleave over the socket's 4 HBM nodes, THP {thp}",
                         note_quadrant=f"Quadrant: one 56-core process on the socket's HBM node (hardware interleave), THP {thp}"))
    return out


def _q5() -> list[dict[str, Any]]:
    out = []
    for kind in ("read", "triad"):
        out.append(_spec(f"q5_{kind}_hbm_k14_d8_random", "Q5", "q2q5",
                         _domains(4, 14, "local_hbm", kind, socket=0) + _domains(4, 14, "local_hbm", kind, socket=1)))
        out.append(_spec(f"q5_{kind}_hbm_k14_s1_random", "Q5", "q2q5", _domains(4, 14, "local_hbm", kind, socket=1)))
        out.append(_spec(f"q5_{kind}_hbm_k14_s0_random", "Q5", "q2q5", _domains(4, 14, "local_hbm", kind),
                         same_as=_in_q3(kind, "hbm", 14, 4)))
    return out


def _q6() -> list[dict[str, Any]]:
    out = []
    for place in ("local", "tile", "remote"):
        for tier in ("hbm", "ddr"):
            role = f"{place}_{tier}"
            for n in (0, 4, 13):
                groups = [_group(0, 1, role, "latency", cpu_role="chase", nbytes=CHASE_BYTES)]
                if n:
                    groups.append(_group(0, n, role, "read", offset=1, cpu_role="neighbour"))
                name = f"q6_latency_{place}_{tier}_n{n:02d}"
                if place == "tile":
                    out.append(_spec(name, "Q6", "q6", groups, snc4_only=SKIP_TILE,
                                     counterpart=f"q6_latency_local_{tier}_n{n:02d}",
                                     note="cross-tile latency; closest Quadrant equivalent: the local case on the socket node"))
                else:
                    out.append(_spec(name, "Q6", "q6", groups,
                                     note=f"chase on the domain's first core, {n} streaming neighbours on the next cores"))
    return out


def _q7() -> list[dict[str, Any]]:
    out = []
    for init in ("const", "zero"):
        for name, base, groups in (
            (f"q7_read_hbm_k14_d4_{init}", "q1_read_hbm_k14_d4_random", _domains(4, 14, "local_hbm")),
            (f"q7_read_hbm_k08_d4_spread_{init}", "q3_read_hbm_k08_d4_spread_random", _domains(4, 8, "local_hbm")),
            (f"q7_read_hbm_k14_d1_{init}", "q1_read_hbm_k14_d1_random", _domains(1, 14, "local_hbm")),
        ):
            out.append(_spec(name, "Q7", "q7q8", groups, pattern=init, layout="spread" if "spread" in name else None,
                             note=f"data-pattern control of {base}"))
    return out


def _q8() -> list[dict[str, Any]]:
    out = []
    for tier in ("hbm", "ddr"):
        for i in range(4):
            out.append(_spec(f"q8_read_{tier}_k14_dom{i}_boxes_random", "Q8", "q7q8",
                             [_group(i, 14, f"local_{tier}")], event_set="boxes",
                             note_snc4=f"one domain at a time: which {tier.upper()} boxes carry domain {i}'s traffic",
                             note_quadrant="control: under Quadrant every block's traffic should spread over all boxes"))
    return out


def _q9() -> list[dict[str, Any]]:
    out = []
    for h in (4, 7, 10):
        share = DOMAIN_BYTES // 14 // 4096 * 4096  # per core, as the 14-core domain case
        groups = [_group(0, h, "local_hbm", nbytes=h * share),
                  _group(0, 14 - h, "local_ddr", offset=h, nbytes=(14 - h) * share)]
        out.append(_spec(f"q9_read_hybrid_h{h:02d}_k14_d1_random", "Q9", "q9", groups,
                         note=f"one domain: {h} cores on local HBM, {14 - h} on local DDR (optional)"))
    return out


def _smoke() -> list[dict[str, Any]]:
    return [
        _spec("smoke_read_hbm_k14_d1_random", "Q1", "smoke", _domains(1, 14, "local_hbm")),
        _spec("smoke_latency_local_hbm_n00", "Q6", "smoke",
              [_group(0, 1, "local_hbm", "latency", cpu_role="chase", nbytes=CHASE_BYTES)]),
        _spec("smoke_read_hbm_tile_k14_d1_random", "Q4", "smoke", _domains(1, 14, "tile_hbm"), snc4_only=SKIP_TILE,
              counterpart="smoke_read_hbm_k14_d1_random"),
        _spec("smoke_read_hbm_interleave_k14_d1_random", "Q4", "smoke",
              _domains(1, 14, "socket_hbm", policy="interleave"),
              note="residency check of a page interleave over the socket's HBM node(s)"),
        _spec("smoke_read_hbm_k14_d1_boxes_random", "Q8", "smoke", _domains(1, 14, "local_hbm"), event_set="boxes",
              note="per-box counter session open check"),
    ]


# --------------------------------------------------------------------------- SNC4 gap blocks
#: Where the pages of a ``preferred_spill`` member may land: the local HBM node first (the preferred node), then
#: the socket's other HBM nodes and the local DDR node.  A CPU-less HBM node's fallback order is the kernel's
#: zonelist of that node: SLIT distance, plus one for a node with CPUs and one for a lower-numbered node, so the
#: other HBM nodes of the socket (14) come before the local DDR node (13 + 2); the spill is expected on a tile.
SPILL_ROLE = "local_hbm+socket_hbm+local_ddr"
#: Working set of a whole-socket process: the anchor's 4 x 2 GiB.
SOCKET_BYTES = 4 * DOMAIN_BYTES


def _gap(name: str, question: str, block: str, groups: list[dict[str, Any]], note: str, **extra) -> dict[str, Any]:
    """A gap-block case: SNC4 only (n/a under Quadrant, its counterpart listed outside the case list)."""

    return _spec(name, question, block, groups, snc4_only=SKIP_SNC4_GAP, note=note, **extra)


def _socket_process(mem_role: str, policy: str = "membind", nbytes: int = SOCKET_BYTES) -> list[dict[str, Any]]:
    """One 56-thread process on socket 0."""

    return [_group(None, 56, mem_role, policy=policy, cpu_role="socket", nbytes=nbytes)]


def _spill(gib: int) -> list[dict[str, Any]]:
    return _domains(1, 14, SPILL_ROLE, policy="preferred_spill", nbytes=gib * GIB)


SPILL_NOTE = ("numactl --preferred to the local HBM node (16 GiB); the pages beyond its free memory spill in the "
              "kernel's fallback order (expected: another tile's HBM before the local DDR); the record keeps the split")


def _gsmoke() -> list[dict[str, Any]]:
    """One launch per new mechanism; every launch must be accepted."""

    return [
        _gap("gsmoke_read_hbm_tile2_k14_d1_random", "Q4b", "gsmoke", _domains(1, 14, "tile2_hbm"),
             "mechanism check: the tile2_hbm role (the domain two further on the socket)"),
        _gap("gsmoke_read_hbm_ft56_s0_random", "Q10", "gsmoke", _socket_process("socket_hbm", "firsttouch_bind"),
             "mechanism check: firsttouch_bind residency (one 56-thread process over the socket's 4 HBM nodes, "
             "each thread's pages on its own tile)"),
        _gap("gsmoke_read_ddr_local56_s0_random", "Q10", "gsmoke", _socket_process("socket_ddr", "local"),
             "mechanism check: local residency (no memory flag; each thread's pages on its own CPU's DDR node)"),
        _gap("gsmoke_read_both_k14_d1_random", "Q10", "gsmoke", _domains(1, 14, "local_both"),
             "mechanism check: membind over the domain's own DDR and HBM nodes (local_both)"),
        _gap("gsmoke_read_hbm_spill20_k14_d1_random", "Q11", "gsmoke", _spill(20),
             "mechanism check: preferred_spill residency at 20 GiB; " + SPILL_NOTE),
    ]


def _gtile() -> list[dict[str, Any]]:
    """Q4b/Q6b: cross-tile geometry (every domain to every other tile), tile latency, Q1b: socket 1's domains."""

    out = []
    for i in range(4):
        for n in (1, 2, 3):
            out.append(_gap(f"gtile_read_hbm_s0d{i}_tile{n}_k14_random", "Q4b", "gtile", [_group(i, 14, f"tile{n}_hbm")],
                            f"cross-tile HBM read matrix: s0d{i}'s 14 cores reading the HBM of the domain {n} further "
                            "on the socket",
                            same_as="q4_read_hbm_tile_k14_d1_random" if (i, n) == (0, 1) else None))
    for n in (1, 2, 3):
        for tier in ("hbm", "ddr"):
            out.append(_gap(f"gtile_latency_tile{n}_{tier}_n00", "Q6b", "gtile",
                            [_group(0, 1, f"tile{n}_{tier}", "latency", cpu_role="chase", nbytes=CHASE_BYTES)],
                            f"idle latency from s0d0 to the {tier.upper()} of the domain {n} further on the socket",
                            same_as=f"q6_latency_tile_{tier}_n00" if n == 1 else None))
    for n in (1, 2):
        out.append(_gap(f"gtile_read_hbm_k14_d4_tile{n}_random", "Q4b", "gtile", _domains(4, 14, f"tile{n}_hbm"),
                        f"all socket traffic crossing tiles: each of the 4 domains reading the HBM of the domain {n} "
                        "further on, against the all-local anchor"))
    for i in range(4):
        out.append(_gap(f"gtile_read_hbm_s1d{i}_local_k14_random", "Q1b", "gtile", [_group(i, 14, "local_hbm", socket=1)],
                        f"per-domain ceiling on the second socket: s1d{i}'s 14 cores on their local HBM"))
    return out


def _gplace() -> list[dict[str, Any]]:
    """Q10: software placement of one domain and of the socket; Q11: capacity beyond one HBM node."""

    out = [
        _gap("gplace_read_both_k14_d1_random", "Q10", "gplace", _domains(1, 14, "local_both"),
             "membind over the domain's own DDR and HBM nodes: where the kernel puts the pages (prediction: all on "
             "the DDR node, the CPUs' own node)"),
        _gap("gplace_read_hbm_interleave_hd_k14_d1_random", "Q10", "gplace",
             _domains(1, 14, "local_both", policy="interleave"),
             "page interleave over the domain's HBM and DDR nodes (half the pages on DDR)"),
    ]
    for gib in (12, 20, 28):
        out.append(_gap(f"gplace_read_hbm_spill{gib}_k14_d1_random", "Q11", "gplace", _spill(gib),
                        f"capacity: {gib} GiB; " + SPILL_NOTE))
    out += [
        _gap("gplace_read_hbm_two20_k14_d1_random", "Q11", "gplace",
             _domains(1, 14, "local_hbm+tile1_hbm", nbytes=20 * GIB),
             "capacity: 20 GiB bound to the local HBM and the next tile's HBM node; the kernel fills the nearer "
             "(local) node first, so the split between local and cross-tile pages is recorded, not half and half"),
        _gap("gplace_read_hbm_ft56_s0_random", "Q10", "gplace", _socket_process("socket_hbm", "firsttouch_bind"),
             "one 56-thread process bound to the socket's 4 HBM nodes: each thread first-touches its pages on its "
             "own tile (against the anchor's 4 processes)"),
        _gap("gplace_read_hbm_one56_s0_random", "Q10", "gplace", _socket_process("local_hbm"),
             "one 56-thread process bound to s0d0's HBM node only (the Quadrant habit of binding to the HBM node)"),
        _gap("gplace_read_ddr_local56_s0_random", "Q10", "gplace", _socket_process("socket_ddr", "local"),
             "one 56-thread process with no memory policy (the naive set-up): the OS default puts each thread's "
             "pages on its own DDR node"),
        _gap("gplace_read_hbm_ft112_random", "Q10", "gplace",
             [_group(None, 112, "socket_hbm", socket=None, policy="firsttouch_bind", cpu_role="node",
                     nbytes=2 * SOCKET_BYTES)],
             "one 112-thread process over both sockets bound to all 8 HBM nodes: each thread first-touches on its "
             "own tile"),
        _gap("gplace_read_hbm_ft56_48g_s0_random", "Q11", "gplace",
             _socket_process("socket_hbm", "firsttouch_bind", nbytes=48 * GIB),
             "capacity: 48 GiB first-touched over the socket's 4 HBM nodes (12 GiB per node; fits)"),
    ]
    return out


def _hybrid_domain(index: int, h: int) -> list[dict[str, Any]]:
    """Domain ``index`` of socket 0: h cores on local HBM, 14 - h on local DDR, each core's share as in q9."""

    share = DOMAIN_BYTES // 14 // 4096 * 4096
    return [_group(index, h, "local_hbm", nbytes=h * share),
            _group(index, 14 - h, "local_ddr", offset=h, nbytes=(14 - h) * share)]


def _ghybrid() -> list[dict[str, Any]]:
    """Q9b: concurrent HBM + DDR readers, one domain and the whole socket."""

    out = []
    for h in (12, 13):
        out.append(_gap(f"ghybrid_read_h{h:02d}_k14_d1_random", "Q9b", "ghybrid", _hybrid_domain(0, h),
                        f"one domain: {h} cores on local HBM, {14 - h} on local DDR (q9 has 4, 7 and 10)"))
    for h in (7, 10, 12, 13):
        out.append(_gap(f"ghybrid_read_h{h:02d}_k14_d4_random", "Q9b", "ghybrid",
                        [g for i in range(4) for g in _hybrid_domain(i, h)],
                        f"whole socket: each of the 4 domains with {h} cores on local HBM and {14 - h} on local DDR, "
                        "against the HBM-only anchor (h = 14)"))
    # Q1c, labelled diagnostic added after q1: the one-domain DDR read steps from 37 GB/s at k = 2 to 40 at k = 4
    # and 68 at k = 7; the missing core counts locate the step and THP off tests the physical page layout.
    for k in (3, 5, 6):
        out.append(_gap(f"ghybrid_read_ddr_k{k:02d}_d1_random", "Q1c", "ghybrid", _domains(1, k, "local_ddr"),
                        f"diagnostic: one domain, {k} cores on local DDR, between q1's k = 2, 4 and 7"))
    out.append(_gap("ghybrid_read_ddr_k04_d1_thpoff_random", "Q1c", "ghybrid", _domains(1, 4, "local_ddr", thp="off"),
                    "diagnostic: q1's k = 4 one-domain DDR read with 4 KiB pages"))
    return out


def _ddr_readers(offset: int, cpu_role: str = "domain", k: int = 4) -> dict[str, Any]:
    """k cores of s0d0 reading its local DDR, from the domain's CPU ``offset`` on (q6 calls them "neighbour")."""

    return _group(0, k, "local_ddr", offset=offset, cpu_role=cpu_role)


def _chaser(index: int, offset: int, mem_role: str) -> dict[str, Any]:
    """One dependent-load chase on CPU ``offset`` of domain ``index`` of socket 0 (a 1 GiB ring on ``mem_role``)."""

    return _group(index, 1, mem_role, "latency", offset=offset, cpu_role="chase", nbytes=CHASE_BYTES)


def _gddr() -> list[dict[str, Any]]:
    """Q1d, labelled diagnostic added after the campaign (docs/TWO_MODES.md section 3.3).

    Four cores reading s0d0's local DDR give 39.8 GB/s on CPUs 0-3 (q1, q3b, ghybrid) but 56.1 on CPUs 1-4 next to
    a DDR chase on CPU 0 (q6).  The cases separate the CPUs the readers use from the chase next to them, the
    memory the chase reads, and the domain it runs in.  The two earlier cases are repeated as same-day controls.
    """

    return [
        _gap("gddr_read_ddr_c00_k04_d1_random", "Q1d", "gddr", [_ddr_readers(0)],
             "control: q1's 4 DDR readers on CPUs 0-3, alone", control_of="q1_read_ddr_k04_d1_random"),
        _gap("gddr_read_ddr_c01_k04_d1_random", "Q1d", "gddr", [_ddr_readers(1)],
             "placement: 4 DDR readers on CPUs 1-4, alone (q6's readers without the chase)"),
        _gap("gddr_read_ddr_c10_k04_d1_random", "Q1d", "gddr", [_ddr_readers(10)],
             "placement: 4 DDR readers on CPUs 10-13, alone (q9's DDR members without the HBM readers)"),
        _gap("gddr_read_ddr_c01_k04_chase00ddr", "Q1d", "gddr", [_chaser(0, 0, "local_ddr"), _ddr_readers(1, "neighbour")],
             "control: q6's 4 DDR readers on CPUs 1-4 next to a local-DDR chase on CPU 0",
             control_of="q6_latency_local_ddr_n04"),
        _gap("gddr_read_ddr_c00_k04_chase04ddr", "Q1d", "gddr", [_ddr_readers(0), _chaser(0, 4, "local_ddr")],
             "chase: 4 DDR readers on CPUs 0-3 next to a local-DDR chase on CPU 4"),
        _gap("gddr_read_ddr_c01_k04_chase00hbm", "Q1d", "gddr", [_chaser(0, 0, "local_hbm"), _ddr_readers(1)],
             "chase target: 4 DDR readers on CPUs 1-4 next to a chase on CPU 0 reading the domain's HBM"),
        _gap("gddr_read_ddr_c00_k04_chase14ddr", "Q1d", "gddr", [_ddr_readers(0), _chaser(1, 0, "local_ddr")],
             "chase scope: 4 DDR readers on CPUs 0-3 (s0d0) next to a chase on CPU 14 reading s0d1's own DDR"),
    ]


#: gsweep: the domains and windows of the CPU-set sweep (docs/TWO_MODES.md section 3.4).
SWEEP_STRIDED = ((0, 2), (1, 2), (0, 4))  # (first CPU, stride) of the 4-reader strided sets on s0d0
SWEEP_OTHER = ((0, 1), (1, 0))  # (socket, domain index) whose first four and shifted four are read
#: Sweep cases that repeat an earlier launch exactly: launched again as same-day controls.
SWEEP_CONTROLS = {
    "gsweep_read_ddr_s0d0_c00_k01": "q1_read_ddr_k01_d1_random",
    "gsweep_read_ddr_s0d0_c00_k03": "ghybrid_read_ddr_k03_d1_random",
    "gsweep_read_ddr_s0d0_c00_k04": "q1_read_ddr_k04_d1_random",
    "gsweep_read_ddr_s0d0_c01_k04": "gddr_read_ddr_c01_k04_d1_random",
    "gsweep_read_ddr_s0d0_c10_k04": "gddr_read_ddr_c10_k04_d1_random",
}


def sweep_name(socket: int, index: int, offset: int, k: int, stride: int = 1) -> str:
    return f"gsweep_read_ddr_s{socket}d{index}_c{offset:02d}_k{k:02d}" + (f"_s{stride}" if stride > 1 else "")


def _sweep_case(socket: int, index: int, offset: int, k: int, stride: int, note: str) -> dict[str, Any]:
    name = sweep_name(socket, index, offset, k, stride)
    group = _group(index, k, "local_ddr", socket=socket, offset=offset, stride=stride)
    return _gap(name, "Q1e", "gsweep", [group], note, control_of=SWEEP_CONTROLS.get(name))


def _gsweep() -> list[dict[str, Any]]:
    """Q1e, labelled sweep after gddr: which CPU sets of a domain read its local DDR near 40 GB/s with 3-4 readers.

    On s0d0: every CPU alone, every 3 and every 4 consecutive CPUs, and three strided 4-CPU sets; on s0d1 and
    s1d0: the first four CPUs and the four from the second.  One process per case, 2 GiB, as q1.
    """

    out = [_sweep_case(0, 0, c, 1, 1, f"one reader on CPU {c} (s0d0)") for c in range(14)]
    out += [_sweep_case(0, 0, c, 3, 1, f"three readers on CPUs {c}-{c + 2} (s0d0)") for c in range(12)]
    out += [_sweep_case(0, 0, c, 4, 1, f"four readers on CPUs {c}-{c + 3} (s0d0)") for c in range(11)]
    out += [_sweep_case(0, 0, c, 4, st, f"four readers on CPUs {c}, {c + st}, {c + 2 * st}, {c + 3 * st} (s0d0)")
            for c, st in SWEEP_STRIDED]
    out += [_sweep_case(s, i, c, 4, 1, f"four readers from the domain's CPU {c} (s{s}d{i}), its own DDR")
            for s, i in SWEEP_OTHER for c in (0, 1)]
    return out


#: gfill: the DDR readers of the 42 + 14 split, by domain of a socket, as positions inside the domain.  Striped:
#: the CPUs of the Quadrant reference (bandwidth_search s0_striped_h42, every fourth CPU of the socket: 3, 7, ... 55),
#: which puts 3 or 4 of them in each domain.  Contiguous: the same counts on each domain's last CPUs.
STRIPED_DDR = {i: tuple(c - 14 * i for c in range(3, 56, 4) if c // 14 == i) for i in range(4)}
CONTIGUOUS_DDR = {i: tuple(range(14 - len(p), 14)) for i, p in STRIPED_DDR.items()}


def _split_42(ddr: dict[int, tuple[int, ...]], sockets: Iterable[int] = (0,)) -> list[dict[str, Any]]:
    """42 HBM and 14 DDR readers per socket, every reader on its own domain's memory, each core's share as in q9."""

    share = DOMAIN_BYTES // 14 // 4096 * 4096
    out = []
    for s in sockets:
        for i, picks in ddr.items():
            hbm = [c for c in range(14) if c not in picks]
            out += [_group(i, len(hbm), "local_hbm", socket=s, picks=hbm, nbytes=len(hbm) * share),
                    _group(i, len(picks), "local_ddr", socket=s, picks=picks, nbytes=len(picks) * share)]
    return out


def _gfill() -> list[dict[str, Any]]:
    """Q12: the SNC4 cells of the Quadrant/SNC4 reference tables that no earlier block measured (section 3.5).

    A chase beside 55 streaming cores, the whole socket reading the other socket's memory, one process
    interleaved over all 8 HBM nodes, and the 42 + 14 HBM/DDR split.  Each mirrors a Quadrant measurement.
    """

    out = []
    for tier in ("hbm", "ddr"):
        role = f"local_{tier}"
        out.append(_gap(f"gfill_latency_local_{tier}_n55", "Q12", "gfill",
                        [_chaser(0, 0, role), _group(0, 13, role, offset=1, cpu_role="neighbour")]
                        + [_group(i, 14, role, cpu_role="neighbour") for i in (1, 2, 3)],
                        f"loaded latency: a chase on s0d0's {tier.upper()} beside 55 cores streaming the same tier, each on "
                        "its own domain's node (Quadrant: loaded_latency_n55; q6 has the 13 cores of the domain)"))
    for tier in ("hbm", "ddr"):
        out.append(_gap(f"gfill_read_{tier}_remote_k14_d4_random", "Q12", "gfill", _domains(4, 14, f"remote_{tier}"),
                        f"cross-socket: socket 0's 56 cores reading socket 1's {tier.upper()}, domain by domain "
                        "(Quadrant: remote_repeat at 56 threads)"))
    out.append(_gap("gfill_read_hbm_remote_k04_d4_random", "Q12", "gfill", _domains(4, 4, "remote_hbm"),
                    "cross-socket: 16 cores over the 4 domains, reaching all 4 remote HBM nodes (q4's 14 cores of one "
                    "domain reach one; Quadrant peaks at 14 to 28 threads and drops at 56)"))
    for thp in ("on", "off"):
        out.append(_gap(f"gfill_read_hbm_interleave_k112_thp{thp}_random", "Q12", "gfill",
                        [_group(None, 112, "socket_hbm", socket=None, policy="interleave", cpu_role="node",
                                nbytes=2 * SOCKET_BYTES, thp=thp)],
                        f"one 112-thread process page-interleaved over all 8 HBM nodes, THP {thp} (Quadrant: "
                        "span_hbm_interleave; gplace has the first-touch process)"))
    out += [
        _gap("gfill_read_h42_striped_d4_random", "Q12", "gfill", _split_42(STRIPED_DDR),
             "42 HBM + 14 DDR readers on the CPUs of the Quadrant reference s0_striped_h42 (every fourth CPU reads DDR), "
             "against the HBM-only anchor"),
        _gap("gfill_read_h42_contiguous_d4_random", "Q12", "gfill", _split_42(CONTIGUOUS_DDR),
             "42 HBM + 14 DDR readers, the DDR readers on each domain's last 3 or 4 CPUs: the layout alone changes"),
        _gap("gfill_read_h84_striped_d8_random", "Q12", "gfill", _split_42(STRIPED_DDR, (0, 1)),
             "the striped split on both sockets (Quadrant: s01_striped_h42)"),
    ]
    return out


ANCHOR = "anchor"


def _anchor(block: str) -> dict[str, Any]:
    """The block's drift anchor: the 56-core HBM read of socket 0 (4 domains x 14 cores, local HBM).

    It is launched in every block, first in the block's list, under a per-block name and never as
    ``same_as``: the blocks run on different days and nodes drift (uncore clock, power, thermal state),
    so each block measures the same fixed case again and the drift between blocks is a measured number
    to hold against the ~5% threshold before results of different blocks are compared.  In q3a it
    repeats ``q3_read_hbm_k14_d4_spread_random`` of the same block, deliberately.
    """

    return _spec(f"anchor_{block}_read_hbm_k14_d4_random", ANCHOR, block, _domains(4, 14, "local_hbm"),
                 counterpart=f"anchor_{block}_read_hbm_k14_d4_random",
                 snc4_only=SKIP_SNC4_GAP if block in GAP_BLOCKS else None,
                 note="cross-block drift anchor: the 56-core HBM read of socket 0, launched in every block")


def specs() -> list[dict[str, Any]]:
    """Every case of the campaign in roles, in block order (the design's order inside a block).

    Each block starts with its drift anchor (:func:`_anchor`).
    """

    by_block = {
        "smoke": _smoke(), "q3a": _q3("read", "q3a"), "q3b": _q3("triad", "q3b") + _q3_ddr(), "q1": _q1(),
        "q2q5": _q2() + _q5(), "q4": _q4(), "q6": _q6(), "q7q8": _q7() + _q8(), "q9": _q9(),
        "gsmoke": _gsmoke(), "gtile": _gtile(), "gplace": _gplace(), "ghybrid": _ghybrid(), "gddr": _gddr(), "gsweep": _gsweep(),
        "gfill": _gfill(),
    }
    return [spec for block in BLOCK_ORDER for spec in [_anchor(block), *by_block[block]]]


def blocks() -> dict[str, list[str]]:
    """Case names per block, blocks in run order (skipped and same-as cases included)."""

    out: dict[str, list[str]] = {block: [] for block in BLOCK_ORDER}
    for spec in specs():
        out[spec["block"]].append(spec["name"])
    return out


# --------------------------------------------------------------------------- resolution
def domain_id(topo: dict[str, Any], socket: int, index: int) -> str:
    """The id of domain ``index`` of ``socket``: an SNC4 domain, or a Quadrant 14-CPU block."""

    mode = topo.get("numa_mode")
    if mode == "snc4":
        return f"s{socket}d{index}"
    if mode == "quadrant":
        return f"s{socket}v{index}"
    raise ValueError(f"the two-mode campaign needs Flat Quadrant or SNC4; numa_mode is {mode}")


def _sockets(topo: dict[str, Any]) -> list[int]:
    return sorted(s["socket"] for s in topo["sockets"])


def _member(topo: dict[str, Any], group: dict[str, Any], pattern: str) -> dict[str, Any]:
    socket = group["socket"]
    if socket is None:  # one process over every socket: each socket's first k/sockets cores and its role's nodes
        sockets = _sockets(topo)
        if group["index"] is not None:
            raise ValueError("a node-wide group takes whole sockets (index None)")
        if group["k"] % len(sockets):
            raise ValueError(f"{group['k']} cores do not split evenly over {len(sockets)} sockets")
        domain = "+".join(f"s{s}" for s in sockets)
        cpus = [cpu for s in sockets for cpu in roles.cores(topo, f"s{s}", group["k"] // len(sockets), "packed")]
        nodes = list(dict.fromkeys(node for s in sockets
                                   for node in roles.role_nodes(topo, domain_id(topo, s, 0), group["mem_role"])))
    elif group["index"] is None:
        domain = f"s{socket}"
        cpus = roles.cores(topo, domain, group["k"], "packed")
        nodes = roles.role_nodes(topo, domain_id(topo, socket, 0), group["mem_role"])
    else:
        domain = domain_id(topo, socket, group["index"])
        stride = group.get("stride", 1)
        span = group["offset"] + stride * (group["k"] - 1) + 1
        if group.get("picks") is not None:
            block = roles.cores(topo, domain, max(group["picks"]) + 1, "packed")
            cpus = [block[i] for i in group["picks"]]
        else:
            cpus = roles.cores(topo, domain, span, "packed")[group["offset"]::stride]
        nodes = roles.role_nodes(topo, domain, group["mem_role"])
    if group["policy"] == "local":
        # No memory flag: the OS places each thread's pages on its own CPU's node, so those are the nodes.
        cpu_node = {cpu: n["node"] for n in topo["numa_nodes"] for cpu in n["cpus"]}
        own = sorted({cpu_node[cpu] for cpu in cpus})
        if nodes != own:
            raise ValueError(f"{domain} {group['mem_role']}: local placement: nodes {nodes} are not the nodes of its "
                             f"CPUs {own}")
    kind = group["kind"]
    return dict(name=f"{domain}_{kind}_{group['mem_role']}", domain=domain, cpu_role=group["cpu_role"],
                mem_role=group["mem_role"], kind=kind, cpus=cpus, nodes=nodes, policy=group["policy"],
                init=pattern, thp=group["thp"], bytes=group["bytes"],
                chunk_bytes=0 if kind == "latency" else CHUNK_BYTES)


def _resolve(topo: dict[str, Any], spec: dict[str, Any]) -> dict[str, Any]:
    mode = topo.get("numa_mode")
    groups = spec["groups"]
    domain_groups = [g for g in groups if g["index"] is not None]
    sockets = {s for g in groups for s in ([g["socket"]] if g["socket"] is not None else _sockets(topo))}
    if spec["snc4_only"] and mode != "snc4":
        members: list[dict[str, Any]] = []
    else:
        members = [_member(topo, g, spec["pattern"]) for g in groups]
    if any(g["index"] is None for g in groups):
        domains_active = 4 * len(sockets)
    else:
        domains_active = len({(g["socket"], g["index"]) for g in domain_groups})
    per_domain: dict[tuple, int] = {}
    for g in groups:
        key = (g["socket"], g["index"])
        per_domain[key] = per_domain.get(key, 0) + g["k"]
    counts = set(per_domain.values())
    if any(g["index"] is None for g in groups):
        cores_per_domain = groups[0]["k"] // (4 * len(sockets)) if len(groups) == 1 else None
    else:
        cores_per_domain = counts.pop() if len(counts) == 1 else None
    scope = "two_sockets" if len(sockets) > 1 else ("domain" if domains_active == 1 else "socket")
    note = spec["note"]
    if mode == "quadrant" and spec["note_quadrant"]:
        note = spec["note_quadrant"] if not note else f"{note}; {spec['note_quadrant']}"
    if mode == "snc4" and spec["note_snc4"]:
        note = spec["note_snc4"] if not note else f"{note}; {spec['note_snc4']}"
    case: dict[str, Any] = dict(
        name=spec["name"], question=spec["question"], block=spec["block"], members=members,
        pattern=spec["pattern"], scope=scope, domains_active=domains_active, cores_per_domain=cores_per_domain,
        total_cores=sum(g["k"] for g in groups), layout=spec["layout"], counterpart=spec["counterpart"],
        note=note, event_set=spec["event_set"],
    )
    if spec["snc4_only"] and mode != "snc4":
        case["skip"] = spec["snc4_only"]
    elif spec["same_as"]:  # a case not launched for a mode's reason does not stand for another
        case["same_as"] = spec["same_as"]
    if spec.get("control_of"):
        case["control_of"] = spec["control_of"]
    return case


def cases(topo: dict[str, Any]) -> list[dict[str, Any]]:
    """Every case resolved for this node's topology (members' CPUs and nodes from :mod:`hwbench.roles`)."""

    return [_resolve(topo, spec) for spec in specs()]


def launchable(case: dict[str, Any]) -> bool:
    return "skip" not in case and "same_as" not in case


def block_cases(topo: dict[str, Any], block: str) -> list[dict[str, Any]]:
    if block not in BLOCK_ORDER:
        raise ValueError(f"unknown block {block!r}; blocks are {', '.join(BLOCK_ORDER)}")
    return [case for case in cases(topo) if case["block"] == block]


def launches(block: str) -> int:
    return BLOCK_LAUNCHES.get(block, LAUNCHES)


def launch_order(names: list[str], count: int = LAUNCHES) -> list[tuple[int, str]]:
    """(launch, case) in run order: launch L rotates the list by (L-1)/count and reverses even launches.

    As ``scripts/run_bandwidth_search.py``: drift over a block is spread over the cases instead of
    landing on the last ones.
    """

    out: list[tuple[int, str]] = []
    for launch in range(1, count + 1):
        shift = (launch - 1) * len(names) // count
        order = names[shift:] + names[:shift]
        if launch % 2 == 0:
            order = list(reversed(order))
        out.extend((launch, name) for name in order)
    return out


def block_launch_order(topo: dict[str, Any], block: str) -> list[tuple[int, str]]:
    return launch_order([c["name"] for c in block_cases(topo, block) if launchable(c)], launches(block))


# --------------------------------------------------------------------------- estimates
#: Wall-time model of one launch (seconds, estimated): six 2 s windows, each started 250 ms after the
#: last participant is ready; process start, shared-window sync, residency read and result collection
#: plus the perf session's start and stop; the turbostat sampler's stop; the gap between launches; first
#: touch at 2 GB/s per thread (8 GiB by one thread in about 4 s, flat-ustreams-20261019T205225Z); a
#: chase's ring set-up and collection.  Calibrated on the first measured launches of this campaign
#: (snc4-twomodes_smoke-20261213T165447Z, end of last window to end of last window): every stream
#: launch took 15.6 s, so the fixed overhead beyond the windows is about 1.7 s (the earlier model's
#: 7.4 s assumed turbostat waits for its 5 s chunk, which it did not); a chase costs about 5 s more,
#: shared between its own launch and the next; the per-box session costs nothing measurable.
WINDOW_LEAD_S = 0.3
LAUNCH_OVERHEAD_S = 0.8
TURBOSTAT_STOP_S = 0.0
GAP_S = 0.9
INIT_BYTES_PER_S_PER_THREAD = 2e9
CHASE_SETUP_S = 5.0
BOX_SESSION_S = 0.0
#: Per block: build and disassembly check, topology, tools probe, node state at start and end (about
#: 30 s in the same smoke block; one minute with margin).
SETUP_S = 60.0


def estimate_seconds(case: dict[str, Any]) -> float:
    """Estimated wall time of one launch of ``case`` (0 for a case that is not launched)."""

    if not launchable(case):
        return 0.0
    init = 0.0
    for m in case["members"]:
        if m["kind"] == "latency":
            init = max(init, CHASE_SETUP_S)
        else:
            init = max(init, m["bytes"] / (len(m["cpus"]) * INIT_BYTES_PER_S_PER_THREAD))
    est = REPETITIONS * (SECONDS + WINDOW_LEAD_S) + LAUNCH_OVERHEAD_S + TURBOSTAT_STOP_S + GAP_S + init
    if case.get("event_set") == "boxes":
        est += BOX_SESSION_S
    return est


def block_estimate_seconds(topo: dict[str, Any], block: str) -> float:
    """Launches of the block plus its set-up (queue wait and the idle wait not included)."""

    by_name = {c["name"]: c for c in block_cases(topo, block)}
    return SETUP_S + sum(estimate_seconds(by_name[name]) for _, name in block_launch_order(topo, block))


#: Slurm time limit of a block: three times its estimate plus the idle wait (up to 10 min) and margin.
TIME_LIMIT_FACTOR = 3
TIME_LIMIT_EXTRA_MIN = 15
MAX_TIME_LIMIT_MIN = 24 * 60 - 1


def time_limit(estimate_s: float) -> str:
    """``HH:MM:00`` for sbatch --time; ValueError at 24 h or more."""

    minutes = math.ceil(TIME_LIMIT_FACTOR * estimate_s / 60) + TIME_LIMIT_EXTRA_MIN
    if minutes > MAX_TIME_LIMIT_MIN:
        raise ValueError(f"time limit {minutes} min is not under 24 h")
    return f"{minutes // 60:02d}:{minutes % 60:02d}:00"


# --------------------------------------------------------------------------- per-box counters
HBM_PMU = re.compile(r"uncore_type_14_(\d+)")
IMC_PMU = re.compile(r"uncore_imc_(\d+)")
#: A per-box column of the per-box session: ``hbm_rd_b07`` (HBM box 7 read CAS), ``ddr_wr_i03`` (IMC 3 write CAS).
BOX_COLUMN = re.compile(r"(hbm|ddr)_(rd|wr)_[bi](\d+)$")
BOX_TOTALS = {"hbm_cas_rd": "hbm_rd_b", "hbm_cas_wr": "hbm_wr_b", "ddr_cas_rd": "ddr_rd_i", "ddr_cas_wr": "ddr_wr_i"}


def box_events(pmus: Iterable[str], base: dict[str, str]) -> dict[str, str]:
    """The per-box event set: ``base`` without its merged CAS events, plus read and write CAS per box.

    ``pmus`` are the PMU device names of the node (``/sys/bus/event_source/devices``).  HBM boxes are
    ``uncore_type_14_<N>`` and DDR controllers ``uncore_imc_<N>`` (the free-running IMC PMUs are not
    boxes).  perf still aggregates per socket; each box keeps its own column, so the box group that
    carries a domain's traffic is visible.  The merged totals are rebuilt by :func:`add_box_totals`.
    """

    hbm = sorted((int(m.group(1)), p) for p in pmus for m in [HBM_PMU.fullmatch(p)] if m)
    imc = sorted((int(m.group(1)), p) for p in pmus for m in [IMC_PMU.fullmatch(p)] if m)
    if not hbm or not imc:
        raise ValueError(f"per-box counters need uncore_type_14_* and uncore_imc_* PMUs; found {len(hbm)} and {len(imc)}")
    events = {name: event for name, event in base.items() if name not in BOX_TOTALS}
    for prefix, boxes in (("hbm", hbm), ("ddr", imc)):
        for number, pmu in boxes:
            for op, umask in (("rd", "0xcf"), ("wr", "0xf0")):
                tag = "b" if prefix == "hbm" else "i"
                name = f"{prefix}_{op}_{tag}{number:02d}"
                events[name] = f"{pmu}/event=0x05,umask={umask},name={name}/"
    return events


def add_box_totals(parsed: dict[str, Any]) -> dict[str, Any]:
    """Add the merged CAS columns (sum over boxes, per socket and interval) to a parsed per-box session."""

    for store in ("counts", "run_ns"):
        for columns in (parsed.get(store) or {}).values():
            for total, prefix in BOX_TOTALS.items():
                boxes = [column for name, column in columns.items() if name.startswith(prefix)]
                if not boxes or total in columns:
                    continue
                if store == "run_ns":
                    columns[total] = [None if None in values else min(values) for values in zip(*boxes)]
                else:
                    columns[total] = [None if None in values else float(sum(values)) for values in zip(*boxes)]
    return parsed


# --------------------------------------------------------------------------- checks
def hbm_bytes_per_node(case: dict[str, Any], topo: dict[str, Any]) -> dict[int, float]:
    """Bytes the case places on each HBM node (an interleaved member counts evenly on each of its nodes).

    A ``preferred_spill`` member is not counted: its pages beyond the preferred node's free memory spill to its
    other nodes (that is the case), so it cannot exhaust a node.
    """

    hbm = {n["node"] for n in topo["numa_nodes"] if n.get("memory_tier") == "hbm"}
    out: dict[int, float] = {}
    for m in case["members"]:
        if m["policy"] == "preferred_spill":
            continue
        for node in m["nodes"]:
            if node in hbm:
                out[node] = out.get(node, 0.0) + m["bytes"] / len(m["nodes"])
    return out


def cpu_ranges(cpus: Iterable[int]) -> str:
    """``0-13,28-41`` for a CPU list."""

    out: list[str] = []
    cpus = sorted(cpus)
    start = prev = None
    for cpu in cpus + [None]:  # type: ignore[operator]
        if start is not None and (cpu is None or cpu != prev + 1):
            out.append(f"{start}-{prev}" if prev != start else str(start))
            start = None
        if cpu is not None and start is None:
            start = cpu
        prev = cpu
    return ",".join(out)
