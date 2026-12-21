"""Two memory modes, one protocol: tables and prediction checks for the Quadrant and SNC4 campaign.

The campaign runs one case list, written in roles, on a Flat/Quadrant node and a Flat/SNC4 node; a case
has the same name on both (``hwbench.two_modes``). This module turns the per-launch records of the campaigns
listed in ``configs/two_modes.json`` into the tables the questions of ``docs/TWO_MODES.md`` need, and checks
the frozen predictions of its section 3 against them.

Rules it keeps (the bandwidth search's, ``hwbench.bandwidth_search``):

- every record is summarised again with :func:`hwbench.groups.summarize_group`; a record that fails, or that
  does not match its campaign's declared record set, stays in the audit table with its reason. Nothing is
  dropped silently, selected or rerun;
- a configuration's rate is the median of its launch medians, shown with the full observed [min–max]
  envelope over every steady window of every launch; only configurations with three accepted launches rank
  or decide a prediction;
- records are grouped and compared by mode: the mode comes from the record and must agree with the
  campaign's ``topology.json`` and with the manifest list it is in;
- synthetic records (``"synthetic": true``, written by the dry-run generator) never share a table with
  real ones unless the caller asks for it;
- useful bytes rank; controller (CAS) bytes are a diagnostic and never rank;
- every column has a label (``COLUMN_LABELS``): measured, derived, modelled or estimated.

The 5% day-to-day level is the effect threshold: a ratio within 5% of 1 is "no difference".

Telemetry columns of a launch are those of the sockets the case streams on. ``pkg_w`` is their package
power (perf RAPL, else turbostat), ``pcu_clip`` the PCU power-limit fraction, ``uncore_ghz`` the uncore clock
(perf CHA clockticks, else turbostat), ``bzy_mhz`` turbostat's busy clock, ``ctrl_gbs`` the controller (CAS)
rate of both sockets; ``ctrl_per_ghz`` = ``ctrl_gbs`` / (uncore GHz x active sockets) and
``pj_per_useful_byte`` = active packages' W / useful GB/s (the socket package energy of prediction P3c).
``pj_per_useful_byte_node`` is both packages' W / useful GB/s, from the same power source (perf RAPL, else
turbostat) as ``pj_per_useful_byte``: the idle socket's power follows the busy one's state, so the two scopes are
reported separately and never mixed.

Per-box controller traffic (question Q8) comes from the per-box perf session of the record (columns
``hbm_rd_bNN`` / ``hbm_wr_bNN`` / ``ddr_rd_iNN`` / ``ddr_wr_iNN`` of ``record["uncore"]["counts"][socket]``, as
``hwbench.two_modes.box_events`` names them), summed over the steady windows; see :data:`BOX_COLUMN`.

A case the campaign does not launch is declared with ``skip`` (the role does not exist in the mode) or
``same_as`` (it repeats another case exactly); a ``same_as`` case gets the referenced case's rows under its
own name (column ``same_as``), so the questions join by name, and it never ranks.
"""
from __future__ import annotations

import json
import math
import re
import statistics as st
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Callable, Mapping, Sequence

import pandas as pd

from hwbench.groups import LATENCY_KIND, summarize_group

MODES = ("quadrant", "snc4")
MODE_NAMES = {"quadrant": "Quadrant", "snc4": "SNC4"}
RAW = Path("data/raw/two_modes")
MANIFEST = Path("configs/two_modes.json")
MINIMUM_LAUNCHES = 3
#: The roughly 5% day-to-day level: a ratio within it of 1 is "no difference".
THRESHOLD = 0.05
#: End markers of a campaign directory: the whole declared set ran, or the block ended early.
COMPLETE_MARKERS = ("COMPLETED", "SYNTHETIC")
STOP_MARKERS = ("STOPPED", "ABORT_THERMAL", "FAILED")
#: Blocks whose records are checks, not results: audited, never in a result table.
CHECK_BLOCKS = ("smoke", "gsmoke")
#: Box groups of one SNC4 domain (P8): one HBM stack = 8 of a socket's 32 HBM boxes, 2 of its 8 DDR IMCs.
BOX_GROUP = {"hbm": 8, "ddr": 2}

#: Per-box CAS columns of the per-box perf session (``record["uncore"]["counts"][socket][name]``, one value
#: per interval): ``hbm_rd_b07`` = read CAS of HBM box 7 (PMU ``uncore_type_14_7``), ``ddr_wr_i03`` = write
#: CAS of DDR controller 3 (``uncore_imc_3``). Read + write of a box over the steady windows is its traffic;
#: shares within a tier need no byte scale. A precomputed ``record["uncore_boxes"] = {"hbm": {socket:
#: {box: value}}, "ddr": {...}}`` is used instead when present.
BOX_COLUMN = re.compile(r"^(hbm|ddr)_(rd|wr)_[bi](\d+)$")

COLUMN_LABELS: dict[str, str] = {
    **{k: "measured" for k in (
        "gbs", "low", "high", "latency_ns", "latency_low", "latency_high", "pkg_w", "pcu_clip", "uncore_ghz",
        "bzy_mhz", "ctrl_gbs", "pkg_temp_c", "domain_gbs", "socket_gbs", "member_gbs", "overlap", "windows",
        "neighbour_gbs", "top_share", "top_share_low", "top_share_high", "group_share", "share",
        "hbm_page_share", "local_hbm_page_share", "node_share", "pages_gib", "ctrl_gbs_s0", "ctrl_gbs_s1",
        "uncore_ghz_s0", "uncore_ghz_s1", "pcu_clip_s0", "pcu_clip_s1")},
    **{k: "derived" for k in (
        "ctrl_per_ghz", "pj_per_useful_byte", "pj_per_useful_byte_node", "gbs_per_core", "per_domain_gbs",
        "per_domain_over_one", "socket_over_quadrant56", "ratio", "delta_ns", "ratio_to_idle",
        "random_over_pattern", "both_over_sum", "rank_gbs", "rank_pj")},
}

#: The per-launch telemetry columns (medians over the steady windows, then over launches).
TELEMETRY = ("pkg_w", "pcu_clip", "uncore_ghz", "bzy_mhz", "ctrl_gbs", "ctrl_per_ghz", "pj_per_useful_byte",
             "pj_per_useful_byte_node", "pkg_temp_c", "pkg_w_s0", "pkg_w_s1", "ctrl_gbs_s0", "ctrl_gbs_s1",
             "uncore_ghz_s0", "uncore_ghz_s1", "pcu_clip_s0", "pcu_clip_s1")
#: Columns of the core table, each shown for both modes with the ratio SNC4 / Quadrant.
CORE_METRICS = ("gbs", "pkg_w", "pcu_clip", "uncore_ghz", "bzy_mhz", "ctrl_per_ghz", "pj_per_useful_byte")
DESCRIPTORS = ("question", "block", "pattern", "scope", "domains_active", "cores_per_domain", "total_cores",
               "layout", "counterpart", "note", "kind", "stream_kind", "tier", "mem_role", "locality", "policy",
               "thp", "neighbours", "hbm_cores", "ddr_cores", "sockets", "domain_set", "result")
AUDIT_COLUMNS = ["mode", "campaign", "block", "record", "case", "launch", "synthetic", "accepted", "reason"]

SYNTHETIC_LABEL = "modelled (synthetic)"
ANCHOR_QUESTION = "anchor"
#: Page-residency columns of a launch (``/proc/<pid>/numa_maps`` read during the launch): share of the pages on
#: HBM nodes, on the member domains' own HBM node, per node, and the total in GiB (all measured).
PAGE_COLUMNS = ("hbm_page_share", "local_hbm_page_share", "node_share", "pages_gib")

MODE_COLORS = {"quadrant": "#52514E", "snc4": "#E34948"}
LAYOUT_DASH = {"spread": "solid", "packed": "dot", None: "solid"}


COLUMN_LABELS.update({
    **{k: "measured" for k in (
        "quadrant_ref", "quadrant_ref_min", "quadrant_ref_max", "quadrant_value", "quadrant_min", "quadrant_max",
        "quadrant_uncore_ghz", "quadrant_pkg_w", "quadrant_pcu_clip", "snc4_value", "snc4_low", "snc4_high",
        "hbm_gbs", "ddr_gbs", "both_gbs", "both_low", "both_high", "s0_gbs", "s1_gbs", "anchor_gbs", "base_gbs",
        "idle_pkg_w", "uncore_ghz_at_rest", "other_hbm_share", "ddr_page_share", "quadrant_ref_both",
        "quadrant_ref_s1", "both_socket_gbs", "pkg_w_s0", "pkg_w_s1", "mixed_gbs", "mixed_low", "mixed_high",
        "alone_gbs", "snc4_ctrl_gbs", "quadrant_ctrl_gbs",
        "decomposition_quadrant_value", "decomposition_quadrant_uncore", "read_gbs", "triad_gbs", "read_uncore_ghz",
        "triad_uncore_ghz")},
    **{k: "derived" for k in ("per_domain_over_one", "ratio_previous", "within_5pct", "per_core_ratio",
                              "decomposition_ratio", "clock_factor", "per_ghz_factor", "bytes_factor", "factor_product",
                              "residual", "uncore_diff_ghz",
                              "snc4_ctrl_over_useful", "quadrant_ctrl_over_useful", "triad_over_read",
                              "read_ctrl_over_useful", "triad_ctrl_over_useful", "ctrl_over_useful",
                              "ctrl_over_useful_low", "ctrl_over_useful_high", "added_per_core",
                              "effective_latency_ns", "mixed_per_core", "alone_per_core", "mixed_over_alone",
                              "slowdown")},
    "cases_needed": "derived",
    **{k: "estimated" for k in ("confound_bound", "ref_confound_bound", "mechanism", "lines_per_core", "evidence",
                                "resolution", "clock_reading", "per_ghz_reading")},
    "idle_ns": "measured",
    **{k: "measured" for k in ("gbs_min", "gbs_max", "gbs_median", "node_gib", "alone_pcu_clip", "alone_uncore_ghz",
                               "s0_gbs", "s1_gbs", "s0_uncore_ghz", "s1_uncore_ghz", "s0_pcu_clip", "s1_pcu_clip")},
    **{k: "derived" for k in ("gbs_ratio", "uncore_ratio", "s0_ctrl_per_ghz", "s1_ctrl_per_ghz", "per_ghz_ratio")},
    **{k: "derived" for k in ("ratio_min", "ratio_max")},
})


def label_of(column: str) -> str | None:
    """Label of a table column, including the ``quadrant_`` / ``snc4_`` / ``ratio_`` forms."""

    if column in COLUMN_LABELS:
        return COLUMN_LABELS[column]
    if column.startswith("ratio_") or column.startswith("diff_"):
        return "derived"
    for prefix in ("quadrant_", "snc4_", "random_"):
        if column.startswith(prefix):
            column = column[len(prefix):]
    return COLUMN_LABELS.get(column)


def label_table(*frames: pd.DataFrame, synthetic: bool = False) -> pd.DataFrame:
    """Column | label for every labelled column of the frames (each column once).

    For synthetic records every would-be measurement is modelled (``SYNTHETIC_LABEL``).
    """

    columns = dict.fromkeys(c for frame in frames for c in frame.columns)
    rows = [dict(column=c, label=SYNTHETIC_LABEL if synthetic and label_of(c) == "measured" else label_of(c))
            for c in columns if label_of(c)]
    return pd.DataFrame(rows, columns=["column", "label"])


# --------------------------------------------------------------------------- case attributes
def _tier(role: str | None) -> str | None:
    """``hbm`` or ``ddr``; ``ddr+hbm`` for a role over both (``local_both``, or roles joined by "+")."""

    if not role:
        return None
    tiers = set()
    for part in role.split("+"):
        if part.endswith("_both"):
            tiers |= {"hbm", "ddr"}
        elif part.endswith(("_hbm", "_ddr")):
            tiers.add(part[-3:])
    return "+".join(sorted(tiers)) or None


def _sockets_of(domain: Any) -> list[int]:
    """The sockets of a member's domain: ``s0d2`` -> [0]; a process over both sockets, ``s0+s1`` -> [0, 1]."""

    return [int(s) for s in re.findall(r"(?:^|\+)s(\d+)", str(domain or ""))]


def _domain_key(domain: Any) -> str:
    """``s0d2`` (SNC4) and ``s0v2`` (a Quadrant 14-CPU block) are the same CPUs: ``s0.2``."""

    match = re.match(r"^s(\d+)[a-z](\d+)$", str(domain or ""))
    return f"s{match.group(1)}.{match.group(2)}" if match else str(domain)


def case_attributes(case: Mapping[str, Any]) -> dict[str, Any]:
    """The descriptors the tables select on, from the case's own fields and its members."""

    members = list(case.get("members") or [])
    stream = [m for m in members if m.get("kind") != LATENCY_KIND]
    chase = [m for m in members if m.get("kind") == LATENCY_KIND]

    def joined(values) -> str | None:
        values = sorted({str(v) for v in values if v is not None})
        return "+".join(values) if values else None

    roles = [m.get("mem_role") for m in (chase or stream)]
    role = joined(roles)
    tier = joined(_tier(r) for r in roles)
    locality = joined(part.split("_")[0] for r in roles if r for part in r.split("+"))
    sockets = sorted({s for m in members for s in _sockets_of(m.get("domain"))})
    out = {k: case.get(k) for k in ("question", "block", "pattern", "scope", "domains_active", "cores_per_domain",
                                    "total_cores", "layout", "counterpart", "note")}
    out.update(
        kind=LATENCY_KIND if chase else joined(m.get("kind") for m in stream),
        stream_kind=joined(m.get("kind") for m in stream),
        tier=tier, mem_role=role, locality=locality,
        policy=joined(m.get("policy") for m in members),
        thp=joined(m.get("thp") or "default" for m in members),
        neighbours=sum(len(m.get("cpus") or []) for m in stream) if chase else None,
        hbm_cores=sum(len(m.get("cpus") or []) for m in stream if _tier(m.get("mem_role")) == "hbm"),
        ddr_cores=sum(len(m.get("cpus") or []) for m in stream if _tier(m.get("mem_role")) == "ddr"),
        sockets=",".join(map(str, sockets)),
        domain_set=",".join(sorted({_domain_key(m.get("domain")) for m in members})),
        result="latency_ns" if chase else "gbs",
    )
    if out["pattern"] is None:
        out["pattern"] = joined(m.get("init") for m in stream) or "default"
    return out


# --------------------------------------------------------------------------- one launch
def _per_socket(summary: Mapping[str, Any], sockets: Sequence[int], *keys: str) -> list[float] | None:
    """Values of the first key family that has every active socket (perf first, turbostat second)."""

    for key in keys:
        values = [summary.get(f"{key}_s{s}") for s in sockets]
        if values and all(isinstance(v, (int, float)) and not isinstance(v, bool) for v in values):
            return [float(v) for v in values]
    return None


def energy_scope(sockets: Sequence[int], memory_sockets: Sequence[int]) -> str:
    """The packages ``pj_per_useful_byte`` counts, in words, for every table that shows pJ per byte.

    A launch whose CPUs and memory are on different sockets is charged for both packages, and says so:
    "both packages: CPU socket 0, memory socket 1".
    """

    cpu, memory = sorted(set(sockets)), sorted(set(memory_sockets))
    if not cpu:
        return ""
    if len(cpu) > 1:
        return "both packages: CPUs on both sockets"
    if not memory or memory == cpu:
        return f"socket-{cpu[0]} package"
    where = " and ".join(str(m) for m in memory)
    return f"both packages: CPU socket {cpu[0]}, memory socket{'s' if len(memory) > 1 else ''} {where}"


def launch_telemetry(summary: Mapping[str, Any], sockets: Sequence[int],
                     energy_sockets: Sequence[int] | None = None) -> dict[str, float]:
    """Package W, clipping, clocks, controller rate and pJ per useful byte of the active sockets.

    Clipping and clocks describe the requesting sockets (``sockets``). Package W and pJ per byte sum
    ``energy_sockets``: the requesting sockets and every socket whose memory the launch reads, so a
    cross-socket read is charged for the serving package too.
    """

    out: dict[str, float] = {}
    if not sockets:
        return out
    power = _per_socket(summary, list(energy_sockets or sockets), "pkg_power_w", "ts_pkg_power_w")
    clip = _per_socket(summary, sockets, "pcu_power_limit_frac")
    uncore = _per_socket(summary, sockets, "uncore_ghz", "ts_uncore_ghz")
    busy = _per_socket(summary, sockets, "ts_bzy_mhz")
    if power:
        out["pkg_w"] = sum(power)
    if clip:
        out["pcu_clip"] = st.mean(clip)
    if uncore:
        out["uncore_ghz"] = st.mean(uncore)
    if busy:
        out["bzy_mhz"] = st.mean(busy)
    if summary.get("ctrl_bandwidth_gbs") is not None:
        out["ctrl_gbs"] = float(summary["ctrl_bandwidth_gbs"])
        if uncore:
            out["ctrl_per_ghz"] = out["ctrl_gbs"] / (st.mean(uncore) * len(sockets))
    if power and summary.get("gbs"):
        out["pj_per_useful_byte"] = sum(power) / summary["gbs"] * 1e3
    node = _per_socket(summary, [0, 1], "pkg_power_w", "ts_pkg_power_w")
    if node:
        out["pkg_w_s0"], out["pkg_w_s1"] = node
    # Per socket, for the socket-matched factors and the chip spread: the controller rate of each socket's own
    # memory (its share of the controller bytes), its uncore clock and its PCU clipping.
    for k in (0, 1):
        clock = _per_socket(summary, [k], "uncore_ghz", "ts_uncore_ghz")
        clipping = _per_socket(summary, [k], "pcu_power_limit_frac")
        if clock:
            out[f"uncore_ghz_s{k}"] = clock[0]
        if clipping:
            out[f"pcu_clip_s{k}"] = clipping[0]
        part, whole = summary.get(f"ctrl_bytes_s{k}"), summary.get("ctrl_bytes")
        if part is not None and whole and summary.get("ctrl_bandwidth_gbs") is not None:
            out[f"ctrl_gbs_s{k}"] = float(summary["ctrl_bandwidth_gbs"]) * float(part) / float(whole)
    if node and summary.get("gbs"):
        out["pj_per_useful_byte_node"] = sum(node) / summary["gbs"] * 1e3
    elif summary.get("pj_per_useful_byte") is not None:
        out["pj_per_useful_byte_node"] = float(summary["pj_per_useful_byte"])
    if summary.get("ts_pkg_temp_c") is not None:
        out["pkg_temp_c"] = float(summary["ts_pkg_temp_c"])
    return out


def box_traffic(record: Mapping[str, Any]) -> dict[str, dict[int, dict[int, float]]]:
    """``{tier: {socket: {box: read + write CAS over the steady windows}}}`` of a per-box record."""

    if record.get("uncore_boxes"):
        return {tier: {int(sock): {int(box): float(v) for box, v in (boxes.items() if isinstance(boxes, Mapping)
                                                                     else enumerate(boxes))}
                       for sock, boxes in per_socket.items()}
                for tier, per_socket in record["uncore_boxes"].items() if tier in BOX_GROUP}
    uncore_result = record.get("uncore")
    results = record.get("results") or []
    if not uncore_result or not results:
        return {}
    from hwbench import uncore

    out: dict[str, dict[int, dict[int, float]]] = {}
    for window in uncore.windows(uncore_result, results[0])[1:]:
        for sock, counts in ((window or {}).get("counts") or {}).items():
            for name, value in counts.items():
                match = BOX_COLUMN.match(name)
                if match:
                    boxes = out.setdefault(match.group(1), {}).setdefault(int(sock), {})
                    boxes[int(match.group(3))] = boxes.get(int(match.group(3)), 0.0) + value
    return out


def box_shares(record: Mapping[str, Any], tier: str, socket: int) -> dict[str, Any] | None:
    """Share of the socket's ``tier`` controller traffic per box, the top group's share and its boxes.

    The top group is the ``BOX_GROUP[tier]`` boxes with the most traffic (no box-to-domain map is assumed:
    that is what Q8 measures); ``contiguous_group`` is the best aligned block of the same size.
    """

    boxes = box_traffic(record).get(tier, {}).get(socket)
    if not boxes:
        return None
    values = [boxes.get(i, 0.0) for i in range(max(boxes) + 1)]
    total = sum(values)
    if not values or total <= 0:
        return None
    size = BOX_GROUP[tier]
    order = sorted(range(len(values)), key=lambda i: -values[i])
    top = sorted(order[:size])
    groups = [sum(values[g * size:(g + 1) * size]) for g in range(math.ceil(len(values) / size))]
    best = max(range(len(groups)), key=lambda g: groups[g])
    return dict(shares=[v / total for v in values], top_boxes=top, top_share=sum(values[i] for i in top) / total,
                contiguous_group=best, group_share=groups[best] / total, boxes=len(values))


def page_residency(record: Mapping[str, Any], case: Mapping[str, Any], topology: Mapping[str, Any],
                   role_map: Mapping[str, Any] | None = None) -> dict[str, Any]:
    """Where a launch's pages were: share on HBM nodes, on each member's own HBM node, per node; total GiB.

    ``record["resident_pages"]`` holds one ``{node: 4 KiB pages}`` map per member process (numa_maps counts
    THP pages in base pages). ``local_hbm_page_share`` is defined only when every member belongs to one
    domain of ``role_map`` (a whole-socket process has no single local node).
    """

    per_member = record.get("resident_pages") or []
    members = list(case.get("members") or [])
    tiers = {int(n["node"]): n.get("memory_tier") for n in topology.get("numa_nodes", [])}
    totals: dict[int, int] = {}
    for pages in per_member:
        for node, count in (pages or {}).items():
            totals[int(node)] = totals.get(int(node), 0) + int(count)
    total = sum(totals.values())
    if not total:
        return {}
    out: dict[str, Any] = dict(
        hbm_page_share=sum(v for n, v in totals.items() if tiers.get(n) == "hbm") / total,
        node_share={str(n): v / total for n, v in sorted(totals.items())},
        pages_gib=total * 4096 / 2**30)
    role_map = role_map or {}
    if members and len(per_member) == len(members) and all(m.get("domain") in role_map for m in members):
        local = sum(count for pages, m in zip(per_member, members) for node, count in (pages or {}).items()
                    if int(node) in set(role_map[m["domain"]].get("local_hbm") or []))
        out["local_hbm_page_share"] = local / total
    return out


# --------------------------------------------------------------------------- loading
def _read_manifest(root: Path, manifest: Mapping[str, Any] | str | Path | None) -> dict[str, Any]:
    if manifest is None:
        manifest = root / MANIFEST
    if isinstance(manifest, (str, Path)):
        manifest = json.loads(Path(manifest).read_text())
    campaigns = manifest.get("campaigns") or {}
    unknown = set(campaigns) - set(MODES)
    if unknown:
        raise ValueError(f"manifest lists unknown modes {sorted(unknown)}; expected {list(MODES)}")
    return dict(manifest)


def _topology(base: Path) -> dict[str, Any]:
    for path in (base / "topology.json", base / "system" / "topology.json"):
        if path.exists():
            return json.loads(path.read_text())
    raise ValueError(f"{base.name}: no topology.json (the mode cross-check needs it)")


def declared_records(metadata: Mapping[str, Any]) -> dict[str, tuple[dict[str, Any], int]]:
    """``{"<case>_r<launch>.json": (case, launch)}`` declared by a campaign's ``campaign.json``.

    ``cases`` (or ``matrix``) lists the campaign's cases and ``launches`` their launch count; a case with
    ``skip`` or ``same_as`` is declared but not launched, so it has no records.
    """

    cases = metadata.get("cases", metadata.get("matrix"))
    if cases is None:
        raise ValueError("campaign.json declares no cases")
    launches = int(metadata.get("launches", MINIMUM_LAUNCHES))
    return {f"{case['name']}_r{launch}.json": (case, launch) for case in cases if launched(case)
            for launch in range(1, launches + 1)}


def launched(case: Mapping[str, Any]) -> bool:
    return not case.get("skip") and not case.get("same_as")


def discover_campaigns(directory: str | Path) -> dict[str, Any]:
    """A manifest of every campaign under ``directory`` (any depth), by the mode of its topology.

    For synthetic or freshly fetched records that are not (yet) in ``configs/two_modes.json``; ids are paths
    relative to ``directory``, so pass it as ``raw`` to :func:`load_campaigns`.
    """

    directory = Path(directory)
    campaigns: dict[str, list[str]] = {mode: [] for mode in MODES}
    for path in sorted(directory.rglob("campaign.json")):
        base = path.parent
        mode = _topology(base).get("numa_mode")
        if mode not in campaigns:
            raise ValueError(f"{base}: topology mode {mode!r} is neither of {list(MODES)}")
        campaigns[mode].append(str(base.relative_to(directory)))
    return dict(campaigns=campaigns, notes=f"discovered under {directory}")


def _empty_runs() -> pd.DataFrame:
    return pd.DataFrame(columns=["mode", "campaign", "block", "record", "launch", "synthetic", "name", *DESCRIPTORS,
                                 "gbs", "low", "high", "latency_ns", "latency_low", "latency_high", *TELEMETRY])


def load_campaigns(root: str | Path, manifest: Mapping[str, Any] | str | Path | None = None, *,
                   raw: str | Path | None = None, mix_synthetic: bool = False) -> tuple[pd.DataFrame, pd.DataFrame]:
    """Accepted launches (one row each) and the audit of every record of the listed campaigns.

    ``manifest`` is ``{"campaigns": {"quadrant": [ids], "snc4": [ids]}}`` (default
    ``configs/two_modes.json``); campaigns live in ``raw`` (default ``data/raw/two_modes``) as
    ``<id>/campaign.json``, ``<id>/topology.json`` and ``<id>/records/*.json``.

    A campaign's end marker decides what is expected. ``COMPLETED`` (or ``SYNTHETIC``, the dry-run
    generator's): the record set must equal the declared one. ``STOPPED``, ``ABORT_THERMAL`` or ``FAILED``
    (a stop condition ended the block; the marker's text is the reason): each missing record is audited as
    not run. No marker: the campaign is audited as incomplete and skipped. A record outside the declared
    set, a topology in another mode than the manifest list, or synthetic records next to real ones (unless
    ``mix_synthetic``) raise ValueError.
    """

    root = Path(root)
    manifest = _read_manifest(root, manifest)
    raw = Path(raw) if raw is not None else root / RAW
    rows: list[dict[str, Any]] = []
    audit: list[dict[str, Any]] = []
    aliases: dict[str, dict[str, dict[str, Any]]] = {mode: {} for mode in MODES}
    for mode in MODES:
        for campaign in manifest["campaigns"].get(mode) or []:
            base = raw / campaign
            if not base.is_dir():
                raise ValueError(f"{campaign}: listed under {mode} but {base} does not exist")
            topology = _topology(base)
            if topology.get("numa_mode") != mode or topology.get("memory_mode") != "flat":
                raise ValueError(f"{campaign}: listed under {mode} but its topology is "
                                 f"{topology.get('memory_mode')}/{topology.get('numa_mode')}")
            metadata = json.loads((base / "campaign.json").read_text())
            complete = any((base / marker).exists() for marker in COMPLETE_MARKERS)
            stopped = next((f"{marker}: {' '.join((base / marker).read_text().split())}".rstrip(": ")
                            for marker in STOP_MARKERS if (base / marker).exists()), None)
            if not complete and stopped is None:
                audit.append(dict(mode=mode, campaign=campaign, block=metadata.get("block"), record="", case="",
                                  launch=None, synthetic=bool(metadata.get("synthetic")), accepted=False,
                                  reason="campaign incomplete"))
                continue
            expected = declared_records(metadata)
            listed = metadata.get("expected_records")
            if listed is not None and {f"{name}.json" for name in listed} != expected.keys():
                raise ValueError(f"{campaign}: expected_records differ from the launched cases of campaign.json")
            for case in metadata.get("cases", metadata.get("matrix")) or []:
                if case.get("same_as") and not case.get("skip"):
                    aliases[mode][case["name"]] = case
            actual = {p.name for p in (base / "records").glob("*.json")}
            extra = actual - expected.keys()
            missing = expected.keys() - actual
            if extra or (missing and (complete or stopped is None)):
                raise ValueError(f"{campaign}: record set differs from the declared cases "
                                 f"({len(extra)} undeclared, {len(missing)} missing)")
            for name in sorted(missing):
                case, launch = expected[name]
                audit.append(dict(mode=mode, campaign=campaign, block=case.get("block", metadata.get("block")),
                                  record=name, case=case["name"], launch=launch,
                                  synthetic=bool(metadata.get("synthetic")), accepted=False,
                                  reason=f"not run: block ended early ({stopped})"))
            for path in sorted((base / "records").glob("*.json")):
                record = json.loads(path.read_text())
                case, launch = expected[path.name]
                synthetic = bool(record.get("synthetic") or metadata.get("synthetic"))
                entry = dict(mode=mode, campaign=campaign, block=case.get("block", metadata.get("block")),
                             record=path.name, case=case["name"], launch=launch, synthetic=synthetic)
                try:
                    summary = _check_record(record, case, launch, campaign, topology)
                except (ValueError, KeyError, TypeError, ZeroDivisionError) as exc:
                    reason = str(exc) if isinstance(exc, ValueError) else f"malformed record: {exc!r}"
                    audit.append(dict(entry, accepted=False, reason=reason))
                    continue
                attrs = case_attributes(case)
                sockets = [int(s) for s in attrs["sockets"].split(",") if s]
                row = dict(entry, name=case["name"], source=str(path), **attrs)
                for key in ("gbs", "low", "high", "latency_ns", "latency_low", "latency_high", "windows", "overlap"):
                    row[key] = summary.get(key)
                row["domain_gbs"] = dict(summary.get("domain_gbs") or {})
                row["socket_gbs"] = dict(summary.get("socket_gbs") or {})
                row["member_gbs"] = {m["name"]: m.get("gbs", m.get("ns_per_load")) for m in summary["members"]}
                row["member_cpus"] = {m["name"]: list(m.get("cpus") or []) for m in case["members"] if m.get("name")}
                node_socket = {n["node"]: n.get("socket") for n in topology.get("numa_nodes", [])}
                memory_sockets = {node_socket.get(node) for m in case["members"] for node in m.get("nodes", [])}
                energy_sockets = sorted(set(sockets) | {s for s in memory_sockets if s is not None})
                row.update(launch_telemetry(summary, sockets, energy_sockets))
                row["energy_scope"] = energy_scope(sockets, [s for s in memory_sockets if s is not None])
                row.update(page_residency(record, case, topology, metadata.get("role_map") or record.get("role_map")))
                if attrs["question"] == "Q8" and attrs["tier"] in BOX_GROUP and len(sockets) == 1:
                    row["boxes"] = box_shares(record, attrs["tier"], sockets[0])
                rows.append(row)
                audit.append(dict(entry, accepted=True, reason=""))
    runs = pd.DataFrame(rows) if rows else _empty_runs()
    for column in _empty_runs().columns:
        if column not in runs:
            runs[column] = None
    # Declared, not launched: they repeat another case exactly (case_table joins them by name).
    runs.attrs["aliases"] = aliases
    audit_frame = pd.DataFrame(audit, columns=AUDIT_COLUMNS)
    kinds = set(audit_frame.synthetic.dropna().astype(bool)) if len(audit_frame) else set()
    if kinds == {True, False} and not mix_synthetic:
        raise ValueError("synthetic and real records in one analysis; list them separately or pass mix_synthetic")
    return runs, audit_frame


def _check_record(record: Mapping[str, Any], case: Mapping[str, Any], launch: int, campaign: str,
                  topology: Mapping[str, Any]) -> dict[str, Any]:
    """The record's summary, or ValueError with the reason it is rejected."""

    if record.get("case") != case or record.get("launch") != launch:
        raise ValueError("Recorded case or launch differs from the campaign's declared cases")
    if record.get("campaign_id") not in (None, Path(campaign).name):
        raise ValueError(f"Record belongs to campaign {record.get('campaign_id')}")
    mode = record.get("mode") or {}
    if mode.get("numa_mode") != topology.get("numa_mode") or mode.get("memory_mode") != "flat":
        raise ValueError(f"mode mismatch: record {mode.get('memory_mode')}/{mode.get('numa_mode')}, "
                         f"topology.json flat/{topology.get('numa_mode')}")
    if record.get("error"):
        raise ValueError(f"launch error: {record['error']}")
    summary = summarize_group(record)
    if record.get("rejected"):
        raise ValueError(f"rejected at run time: {record['rejected']} (the recomputed summary accepts it; review)")
    return summary


# --------------------------------------------------------------------------- per case
def _median(values) -> float:
    values = [float(v) for v in values if v is not None and not (isinstance(v, float) and math.isnan(v))]
    return st.median(values) if values else math.nan


def _dict_median(dicts) -> dict[str, float]:
    keys = sorted({k for d in dicts if isinstance(d, Mapping) for k in d})
    return {k: _median([d.get(k) for d in dicts if isinstance(d, Mapping)]) for k in keys}


def _row_labels(row: Mapping[str, Any]) -> str:
    present = [c for c in row if label_of(c) and _present(row[c])]
    parts = []
    for label in ("measured", "derived"):
        names = [c for c in present if label_of(c) == label]
        if names:
            shown = SYNTHETIC_LABEL if row.get("synthetic") and label == "measured" else label
            parts.append(f"{shown}: {', '.join(names)}")
    return "; ".join(parts)


def _present(value: Any) -> bool:
    if value is None:
        return False
    if isinstance(value, float):
        return not math.isnan(value)
    if isinstance(value, Mapping):
        return bool(value)
    return True


def case_table(runs: pd.DataFrame, minimum_launches: int = MINIMUM_LAUNCHES,
               exclude_blocks: Sequence[str] = CHECK_BLOCKS,
               aliases: Mapping[str, Mapping[str, Mapping[str, Any]]] | None = None) -> pd.DataFrame:
    """One row per (mode, case): median of the launch medians, [min–max] envelope, launches, rates, telemetry.

    ``rankable`` marks rows with at least ``minimum_launches`` accepted launches; only those rank or decide
    a prediction. A case name must mean the same case in every listed campaign of a mode. ``aliases``
    (default ``runs.attrs["aliases"]`` from :func:`load_campaigns`) are the declared ``same_as`` cases.
    """

    columns = ["mode", "name", *DESCRIPTORS, "same_as", "campaigns", "launches", "rankable", "synthetic", "gbs", "low", "high",
               "latency_ns", "latency_low", "latency_high", "gbs_per_core", "per_domain_gbs", "domain_gbs",
               "socket_gbs", "member_gbs", "member_cpus", *TELEMETRY, "energy_scope", *PAGE_COLUMNS, "labels"]
    if runs.empty:
        return pd.DataFrame(columns=columns)
    data = runs[~runs.block.isin(exclude_blocks)]
    out = []
    for (mode, name), group in data.groupby(["mode", "name"], sort=True):
        first = group.iloc[0]
        definitions = {json.dumps({k: launch[k] for k in DESCRIPTORS if k != "block"}, sort_keys=True, default=str)
                       for _, launch in group.iterrows()}
        if len(definitions) != 1:
            raise ValueError(f"{mode}/{name}: one case name, different definitions across campaigns")
        row: dict[str, Any] = dict(mode=mode, name=name, **{k: first[k] for k in DESCRIPTORS})
        row.update(campaigns=";".join(sorted(group.campaign.unique())), launches=len(group),
                   synthetic=bool(group.synthetic.any()))
        row["rankable"] = row["launches"] >= minimum_launches
        if group.gbs.notna().any():
            row.update(gbs=_median(group.gbs), low=float(group.low.min()), high=float(group.high.max()))
            if row.get("total_cores") and first["result"] == "gbs":
                row["gbs_per_core"] = row["gbs"] / float(row["total_cores"])
        if group.latency_ns.notna().any():
            row.update(latency_ns=_median(group.latency_ns), latency_low=float(group.latency_low.min()),
                       latency_high=float(group.latency_high.max()))
        for key in ("domain_gbs", "socket_gbs", "member_gbs"):
            row[key] = _dict_median(list(group[key]))
        if "member_cpus" in group:
            row["member_cpus"] = first["member_cpus"]  # one definition per case name (checked above)
        if row["domain_gbs"]:
            row["per_domain_gbs"] = st.mean(row["domain_gbs"].values())
        for key in TELEMETRY:
            if key in group and group[key].notna().any():
                row[key] = _median(group[key])
        for key in ("hbm_page_share", "local_hbm_page_share", "pages_gib"):
            if key in group and group[key].notna().any():
                row[key] = _median(group[key])
        if "energy_scope" in group and group.energy_scope.notna().any():
            row["energy_scope"] = "; ".join(sorted(set(group.energy_scope.dropna())))
        if "node_share" in group:
            row["node_share"] = _dict_median(list(group["node_share"]))
        row["labels"] = _row_labels(row)
        out.append(row)
    measured = {(row["mode"], row["name"]): row for row in out}
    for mode, cases in (aliases or runs.attrs.get("aliases") or {}).items():
        for name, case in cases.items():
            target = measured.get((mode, case["same_as"]))
            if target is not None and (mode, name) not in measured:
                # The same launches under the declared name; never ranked twice.
                out.append({**target, "name": name, **case_attributes(case), "same_as": case["same_as"]})
    frame = pd.DataFrame(out)
    for column in columns:
        if column not in frame:
            frame[column] = None
    return frame[columns]


def _difference(ratio: float, threshold: float = THRESHOLD) -> str:
    if ratio is None or not math.isfinite(ratio):
        return "n/a"
    if abs(ratio - 1) < threshold:
        return "no difference"
    return "SNC4 higher" if ratio > 1 else "SNC4 lower"


def pair_modes(cases: pd.DataFrame, metrics: Sequence[str] = ("gbs",),
               threshold: float = THRESHOLD) -> pd.DataFrame:
    """Each case next to its counterpart in the other mode, matched by name (or the case's ``counterpart``).

    Columns ``quadrant_<m>``, ``snc4_<m>``, ``ratio_<m>`` (SNC4 / Quadrant, derived) for every metric, the
    envelopes and launches of both, and ``<m>_verdict``: "no difference" within ``threshold``, "SNC4 higher"
    / "SNC4 lower" beyond it, "fewer than 3 launches" or "no counterpart".
    """

    if cases.empty:
        return pd.DataFrame()
    q = cases[cases["mode"] == "quadrant"].set_index("name")
    s = cases[cases["mode"] == "snc4"].set_index("name")
    pairs: list[tuple[str | None, str | None]] = []
    used_q: set[str] = set()
    for name, row in s.iterrows():
        partner = name if name in q.index else (row.get("counterpart") if row.get("counterpart") in q.index else None)
        pairs.append((partner, name))
        if partner:
            used_q.add(partner)
    pairs += [(name, None) for name in q.index if name not in used_q]
    out = []
    for qname, sname in pairs:
        base = s.loc[sname] if sname else q.loc[qname]
        row: dict[str, Any] = dict(name=sname or qname, quadrant_name=qname, snc4_name=sname)
        row.update({k: base.get(k) for k in DESCRIPTORS if k not in ("block",)})
        for mode, frame, key in (("quadrant", q, qname), ("snc4", s, sname)):
            for metric in (*metrics, "low", "high", "launches"):
                value = frame.at[key, metric] if key is not None and metric in frame.columns else None
                row[f"{mode}_{metric}"] = value
        for metric in metrics:
            a, b = row.get(f"snc4_{metric}"), row.get(f"quadrant_{metric}")
            ok = _present(a) and _present(b) and float(b) != 0
            ratio = float(a) / float(b) if ok else math.nan
            row[f"ratio_{metric}"] = ratio
            if not (qname and sname):
                verdict = "no counterpart"
            elif (row["quadrant_launches"] or 0) < MINIMUM_LAUNCHES or (row["snc4_launches"] or 0) < MINIMUM_LAUNCHES:
                verdict = "fewer than 3 launches"
            else:
                verdict = _difference(ratio, threshold)
            row[f"{metric}_verdict"] = verdict
        out.append(row)
    return pd.DataFrame(out)


_ORDER = ["kind", "tier", "layout", "domains_active", "total_cores", "name"]


def _sorted(frame: pd.DataFrame, keys: Sequence[str] = _ORDER) -> pd.DataFrame:
    keys = [k for k in keys if k in frame]
    if frame.empty or not keys:
        return frame.reset_index(drop=True)
    # Mixed None/str/number columns sort as text; numbers sort as numbers, missing values last.
    return frame.sort_values(keys, key=lambda c: c if pd.api.types.is_numeric_dtype(c) else c.astype(str),
                             na_position="last").reset_index(drop=True)


def core_table(cases: pd.DataFrame, threshold: float = THRESHOLD) -> pd.DataFrame:
    """Q3, the power operating point: every point in both modes, side by side.

    GB/s, package W, PCU clipping, uncore GHz, core busy MHz, controller GB/s per uncore GHz and pJ per
    useful byte for Quadrant and SNC4, the ratio SNC4 / Quadrant of each, and the 5% verdict on GB/s and
    pJ/B ("no difference" within it).
    """

    q3 = cases[cases.question.eq("Q3")] if not cases.empty else cases
    return _sorted(pair_modes(q3, CORE_METRICS, threshold))


def rank_operating_points(cases: pd.DataFrame, question: str = "Q3",
                          threshold: float = THRESHOLD) -> pd.DataFrame:
    """Rank a question's operating points by useful GB/s and, separately, by pJ per useful byte.

    Within each (mode, kind, tier); only rows with three accepted launches, and a ``same_as`` row (the same
    launches under a second name) never. Controller bytes never rank.
    ``tied_gbs`` / ``tied_pj``: within the threshold of the best (no difference from it).
    """

    columns = ["mode", "kind", "tier", "name", "layout", "domains_active", "cores_per_domain", "total_cores",
               "gbs", "low", "high", "rank_gbs", "tied_gbs", "pj_per_useful_byte", "rank_pj", "tied_pj", "launches"]
    if cases.empty:
        return pd.DataFrame(columns=columns)
    sel = cases[cases.question.eq(question) & cases.rankable.astype(bool) & cases.result.eq("gbs")
                & cases.same_as.isna()].copy()
    if sel.empty:
        return pd.DataFrame(columns=columns)
    sel["pj_per_useful_byte"] = pd.to_numeric(sel["pj_per_useful_byte"], errors="coerce")
    sel["gbs"] = pd.to_numeric(sel["gbs"], errors="coerce")
    grouped = sel.groupby(["mode", "kind", "tier"])
    sel["rank_gbs"] = grouped.gbs.rank(ascending=False, method="min")
    sel["rank_pj"] = grouped.pj_per_useful_byte.rank(ascending=True, method="min")
    sel["tied_gbs"] = sel.gbs >= (1 - threshold) * grouped.gbs.transform("max")
    best_pj = grouped.pj_per_useful_byte.transform("min")
    sel["tied_pj"] = sel.pj_per_useful_byte.notna() & (sel.pj_per_useful_byte <= (1 + threshold) * best_pj)
    return sel.sort_values(["mode", "kind", "tier", "rank_gbs"])[columns].reset_index(drop=True)


# --------------------------------------------------------------------------- selection
SOCKET_HBM = dict(mem_role="local_hbm", total_cores=56, domains_active=4, sockets="0", pattern="random",
                  policy="membind", thp="default")
DOMAIN_HBM = dict(mem_role="local_hbm", total_cores=14, domains_active=1, domain_set="s0.0", pattern="random",
                  policy="membind", thp="default")


def select(cases: pd.DataFrame, mode: str | None = None, **attrs: Any) -> pd.DataFrame:
    """Rows of ``cases`` whose descriptors equal ``attrs`` (a tuple or list means any of)."""

    if cases.empty:
        return cases
    mask = pd.Series(True, index=cases.index)
    if mode:
        mask &= cases["mode"].eq(mode)
    for key, value in attrs.items():
        if isinstance(value, (tuple, list, set)):
            mask &= cases[key].isin(list(value))
        else:
            mask &= cases[key].eq(value)
    return cases[mask]


def pick(cases: pd.DataFrame, mode: str, questions: Sequence[str] = (), **attrs: Any) -> tuple[pd.Series | None, str]:
    """The one case matching ``attrs``, preferring ``questions`` in order; else None and why."""

    matches = select(cases, mode, **attrs)
    if "question" not in attrs and len(matches):
        # The drift anchor repeats a case of its block; it answers no question.
        matches = matches[~matches.question.eq(ANCHOR_QUESTION)]
    for question in questions:
        sub = matches[matches.question.eq(question)]
        if len(sub):
            matches = sub
            break
    if matches.empty:
        return None, f"{MODE_NAMES[mode]}: no case with {attrs}"
    if len(matches) > 1 and "same_as" in matches:
        # A same_as row is the same launches under a second name: prefer the measured name.
        measured = matches[matches.same_as.isna()]
        matches = measured if len(measured) else matches
    if len(matches) > 1:
        return None, f"{MODE_NAMES[mode]}: ambiguous ({', '.join(matches.name)})"
    return matches.iloc[0], ""


# --------------------------------------------------------------------------- questions
def q1_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q1: core scaling on one domain (1–14 cores) and the 56-core socket, read/Triad/Copy, HBM and DDR."""

    q1 = cases[cases.question.eq("Q1")] if not cases.empty else cases
    return _sorted(pair_modes(q1, ("gbs", "gbs_per_core")), ["kind", "tier", "domains_active", "total_cores"])


def q2_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q2: 1–4 domains of socket 0 with 14 cores each on local HBM; per-domain and per-socket rates.

    The 1- and 4-domain points are Q1 cases (joined by their descriptors). ``per_domain_over_one`` is the
    per-domain rate over one domain alone, ``socket_over_quadrant56`` the socket rate over Quadrant's 56-core
    socket of the same kind (both derived).
    """

    rows = []
    for mode in MODES:
        for kind in ("read", "triad"):
            alone, _ = pick(cases, mode, ("Q2", "Q1"), kind=kind, **DOMAIN_HBM)
            quad, _ = pick(cases, "quadrant", ("Q1", "Q2", "Q3"), kind=kind, **SOCKET_HBM)
            for domains in (1, 2, 3, 4):
                attrs = dict(kind=kind, mem_role="local_hbm", domains_active=domains, total_cores=14 * domains,
                             sockets="0", pattern="random", policy="membind", thp="default")
                row, why = pick(cases, mode, ("Q2", "Q1", "Q3"), **attrs)
                if row is None:
                    continue
                per_domain = row["per_domain_gbs"] if _present(row["per_domain_gbs"]) else row["gbs"] / domains
                rows.append(dict(
                    mode=mode, kind=kind, domains_active=domains, name=row["name"], socket_gbs=row["gbs"],
                    low=row["low"], high=row["high"], launches=row["launches"], per_domain_gbs=per_domain,
                    domain_gbs=row["domain_gbs"],
                    per_domain_over_one=per_domain / alone["gbs"] if alone is not None else math.nan,
                    socket_over_quadrant56=row["gbs"] / quad["gbs"] if quad is not None else math.nan))
    return pd.DataFrame(rows, columns=["mode", "kind", "domains_active", "name", "socket_gbs", "low", "high",
                                       "launches", "per_domain_gbs", "domain_gbs", "per_domain_over_one",
                                       "socket_over_quadrant56"])


def q4_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q4: locality. 14-core reads over the domain's local HBM (``ratio`` to local), 56-core reads over the
    first-touch case (``ratio`` to first touch).

    ``energy_scope`` names the packages ``pj_per_useful_byte`` counts: a cross-socket read keeps both packages
    ("both packages: CPU socket 0, memory socket 1").
    """

    rows = []
    if cases.empty:
        return pd.DataFrame()
    for mode in MODES:
        q4 = select(cases, mode, question="Q4")
        local, _ = pick(cases, mode, ("Q4", "Q1"), kind="read", **DOMAIN_HBM)
        first_touch = q4[q4.policy.eq("firsttouch_own") & q4.total_cores.eq(56)]
        first_touch = first_touch.iloc[0] if len(first_touch) == 1 else None
        for _, row in q4.iterrows():
            reference = local if row["total_cores"] == 14 else first_touch
            ratio = row["gbs"] / reference["gbs"] if reference is not None and _present(row["gbs"]) else math.nan
            rows.append(dict(mode=mode, name=row["name"], total_cores=row["total_cores"], mem_role=row["mem_role"],
                             policy=row["policy"], thp=row["thp"], gbs=row["gbs"], low=row["low"], high=row["high"],
                             launches=row["launches"], pj_per_useful_byte=row.get("pj_per_useful_byte"),
                             energy_scope=row.get("energy_scope"),
                             pj_per_useful_byte_node=row.get("pj_per_useful_byte_node"),
                             reference=None if reference is None else reference["name"],
                             ratio_kind="to local" if row["total_cores"] == 14 else "to first touch", ratio=ratio))
    return _sorted(pd.DataFrame(rows), ["mode", "total_cores", "mem_role", "policy", "thp"])


def q4_thp_pairs(cases: pd.DataFrame) -> pd.DataFrame:
    """Q4: THP on against THP off for the same placement (page-interleaved reads)."""

    rows = []
    if cases.empty:
        return pd.DataFrame()
    q4 = cases[cases.question.eq("Q4")]
    for (mode, cores, role, policy), group in q4.groupby(["mode", "total_cores", "mem_role", "policy"]):
        on, off = group[group.thp.eq("on")], group[group.thp.eq("off")]
        if len(on) == 1 and len(off) == 1:
            on, off = on.iloc[0], off.iloc[0]
            ratio = on["gbs"] / off["gbs"]
            rows.append(dict(mode=mode, total_cores=cores, mem_role=role, policy=policy, on_name=on["name"],
                             off_name=off["name"], on_gbs=on["gbs"], off_gbs=off["gbs"], ratio=ratio,
                             verdict=_difference(ratio).replace("SNC4 ", "THP on ")))
    return pd.DataFrame(rows)


def q5_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q5: both sockets at once against each socket alone (socket 0 alone is the Q1 56-core case)."""

    rows = []
    for mode in MODES:
        for kind in ("read", "triad"):
            base = dict(kind=kind, mem_role="local_hbm", pattern="random", policy="membind", thp="default")
            s0, _ = pick(cases, mode, ("Q5", "Q1"), **base, total_cores=56, sockets="0")
            s1, _ = pick(cases, mode, ("Q5",), **base, total_cores=56, sockets="1")
            both, _ = pick(cases, mode, ("Q5",), **base, total_cores=112, sockets="0,1")
            if both is None and s1 is None:
                continue
            alone = sum(x["gbs"] for x in (s0, s1) if x is not None) if s0 is not None and s1 is not None else (
                2 * s0["gbs"] if s0 is not None else math.nan)
            ratio = both["gbs"] / alone if both is not None and alone == alone else math.nan
            rows.append(dict(mode=mode, kind=kind,
                             s0_gbs=None if s0 is None else s0["gbs"], s1_gbs=None if s1 is None else s1["gbs"],
                             both_gbs=None if both is None else both["gbs"],
                             both_low=None if both is None else both["low"],
                             both_high=None if both is None else both["high"],
                             both_socket_gbs=None if both is None else both["socket_gbs"],
                             both_over_sum=ratio, verdict=_difference(ratio).replace("SNC4 ", "both ")
                             .replace("higher", "above the sum").replace("lower", "below the sum"),
                             launches=min(int(x["launches"]) for x in (s0, s1, both) if x is not None)))
    return pd.DataFrame(rows)


def q6_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q6: dependent-load latency by target and streaming neighbours; differences to local and ratios to idle."""

    if cases.empty:
        return pd.DataFrame()
    q6 = cases[cases.question.eq("Q6") & cases.result.eq("latency_ns")].copy()
    if q6.empty:
        return pd.DataFrame()
    rows = []
    for _, row in q6.iterrows():
        local = q6[q6["mode"].eq(row["mode"]) & q6.tier.eq(row["tier"]) & q6.locality.eq("local")
                   & q6.neighbours.eq(row["neighbours"])]
        idle = q6[q6["mode"].eq(row["mode"]) & q6.mem_role.eq(row["mem_role"]) & q6.neighbours.eq(0)]
        rows.append(dict(mode=row["mode"], name=row["name"], tier=row["tier"], locality=row["locality"],
                         neighbours=row["neighbours"], latency_ns=row["latency_ns"], latency_low=row["latency_low"],
                         latency_high=row["latency_high"], neighbour_gbs=row["gbs"], launches=row["launches"],
                         delta_ns=row["latency_ns"] - local.latency_ns.iloc[0] if len(local) == 1 else math.nan,
                         ratio_to_idle=row["latency_ns"] / idle.latency_ns.iloc[0] if len(idle) == 1 else math.nan))
    order = {"local": 0, "tile": 1, "remote": 2}
    frame = pd.DataFrame(rows)
    frame["_o"] = frame.locality.map(order)
    return frame.sort_values(["mode", "tier", "_o", "neighbours"]).drop(columns="_o").reset_index(drop=True)


_PATTERN_FREE = ("kind", "mem_role", "domains_active", "cores_per_domain", "total_cores", "layout", "scope",
                 "policy", "thp", "domain_set")


def q7_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q7: constants and zeros against the same cell with random data (``random_over_pattern``, derived).

    The random base is the block's own anchor when it is the same cell (56 cores, 4 domains: the q7q8 anchor
    ran in the same allocation as the constants), else the q1/q3 random case of that cell.
    """

    if cases.empty:
        return pd.DataFrame()
    rows = []
    for _, row in cases[cases.question.eq("Q7")].iterrows():
        attrs = {k: row[k] for k in _PATTERN_FREE if _present(row[k])}
        anchor = cases[cases.name.eq(f"anchor_{row.get('block')}_read_hbm_k14_d4_random") & cases["mode"].eq(row["mode"])]
        same_cell = len(anchor) == 1 and all(
            k not in anchor or (_present(anchor.iloc[0][k]) and anchor.iloc[0][k] == v)
            for k, v in attrs.items() if k not in ("layout", "cores_per_domain"))
        if same_cell and anchor.iloc[0]["launches"] >= MINIMUM_LAUNCHES:
            random, why = anchor.iloc[0], None
        else:
            random, why = pick(cases, row["mode"], ("Q1", "Q3"), pattern="random", **attrs)
        ratio = random["gbs"] / row["gbs"] if random is not None else math.nan
        rows.append(dict(mode=row["mode"], name=row["name"], pattern=row["pattern"], kind=row["kind"],
                         total_cores=row["total_cores"], gbs=row["gbs"], low=row["low"], high=row["high"],
                         random_name=None if random is None else random["name"],
                         random_gbs=None if random is None else random["gbs"], random_over_pattern=ratio,
                         pkg_w=row["pkg_w"], random_pkg_w=None if random is None else random["pkg_w"],
                         uncore_ghz=row["uncore_ghz"], random_uncore_ghz=None if random is None else random["uncore_ghz"],
                         launches=min(row["launches"], random["launches"]) if random is not None else row["launches"],
                         verdict=_difference(ratio).replace("SNC4 ", "random ") if random is not None else why))
    return pd.DataFrame(rows)


def q8_table(runs: pd.DataFrame, exclude_blocks: Sequence[str] = CHECK_BLOCKS) -> tuple[pd.DataFrame, pd.DataFrame]:
    """Q8: per loaded domain and tier, the share of the socket's controller bytes in its top box group.

    Returns (summary, shares): the summary has the median [min–max] top-group share over launches, the top
    boxes (of the first launch, and whether every launch agrees), the best aligned group and whether the
    top groups of the domains of one mode and tier are disjoint; ``shares`` is per box (median over launches).
    """

    if runs.empty or "boxes" not in runs:
        return pd.DataFrame(), pd.DataFrame()
    q8 = runs[runs.question.eq("Q8") & ~runs.block.isin(exclude_blocks) & runs.boxes.notna()]
    rows, shares = [], []
    for (mode, name), group in q8.groupby(["mode", "name"]):
        boxes = list(group.sort_values("launch").boxes)
        tops = [tuple(b["top_boxes"]) for b in boxes]
        first = group.iloc[0]
        rows.append(dict(mode=mode, name=name, domain=first["domain_set"], tier=first["tier"], launches=len(group),
                         top_share=_median(b["top_share"] for b in boxes),
                         top_share_low=min(b["top_share"] for b in boxes),
                         top_share_high=max(b["top_share"] for b in boxes),
                         top_boxes=list(tops[0]), top_boxes_agree=len(set(tops)) == 1,
                         contiguous_group=boxes[0]["contiguous_group"],
                         group_share=_median(b["group_share"] for b in boxes)))
        for i in range(boxes[0]["boxes"]):
            shares.append(dict(mode=mode, name=name, domain=first["domain_set"], tier=first["tier"], box=i,
                               share=_median(b["shares"][i] for b in boxes if i < len(b["shares"]))))
    summary = pd.DataFrame(rows)
    if not summary.empty:
        disjoint = {}
        for key, group in summary.groupby(["mode", "tier"]):
            sets = [set(t) for t in group.top_boxes]
            disjoint[key] = all(not (a & b) for i, a in enumerate(sets) for b in sets[i + 1:])
        summary["groups_disjoint"] = [disjoint[(m, t)] for m, t in zip(summary["mode"], summary.tier)]
        summary = summary.sort_values(["mode", "tier", "domain"]).reset_index(drop=True)
    return summary, pd.DataFrame(shares)


def q9_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q9 (optional): HBM+DDR splits of one domain's 14 cores; per-member rates."""

    if cases.empty:
        return pd.DataFrame()
    q9 = cases[cases.question.eq("Q9")]
    return _sorted(pair_modes(q9, ("gbs",)), ["hbm_cores"]) if len(q9) else pd.DataFrame()


def drift_table(cases: pd.DataFrame) -> pd.DataFrame:
    """The drift anchor (56-core HBM read on socket 0, opening every block) per mode and block.

    ``ratio`` is the block's anchor rate over the median anchor of its mode; ``drift`` flags a block
    more than the 5% day-to-day threshold away. A flagged block is reported, never dropped or rerun.
    """

    columns = ["mode", "block", "name", "gbs", "low", "high", "launches", "ratio", "drift"]
    if cases.empty or "question" not in cases:
        return pd.DataFrame(columns=columns)
    anchors = cases[cases.question.eq("anchor")].copy()
    if anchors.empty:
        return pd.DataFrame(columns=columns)
    anchors["block"] = anchors.name.str.extract(r"^anchor_([a-z0-9]+)_", expand=False)
    anchors["ratio"] = anchors.gbs / anchors.groupby("mode").gbs.transform("median")
    anchors["drift"] = (anchors.ratio - 1).abs() > THRESHOLD
    return anchors[columns].sort_values(["mode", "block"]).reset_index(drop=True)


def build_tables(runs: pd.DataFrame) -> dict[str, pd.DataFrame]:
    """Every table of notebook 08 from the accepted launches."""

    cases = case_table(runs)
    q8, q8_shares = q8_table(runs)
    return dict(cases=cases, core=core_table(cases), rank_q3=rank_operating_points(cases, "Q3"),
                q1=q1_table(cases), q2=q2_table(cases), q4=q4_table(cases), q4_thp=q4_thp_pairs(cases),
                q4_modes=_sorted(pair_modes(cases[cases.question.eq("Q4")] if len(cases) else cases, ("gbs",))),
                q5=q5_table(cases), q6=q6_table(cases), q7=q7_table(cases), q8=q8, q8_shares=q8_shares,
                q9=q9_table(cases), drift=drift_table(cases))


# --------------------------------------------------------------------------- predictions
@dataclass(frozen=True)
class Prediction:
    id: str
    statement: str
    range: str
    bounds: Mapping[str, Any]


#: docs/TWO_MODES.md section 3, copied exactly (statements without the bold markup); ``bounds`` is the
#: range as numbers. Predicted ranges are estimated.
PREDICTIONS: tuple[Prediction, ...] = (
    Prediction("P1a", "One SNC4 domain, 14 cores, local HBM read is at least the Quadrant read with the same CPUs 0–13",
               "SNC4 215–265 GB/s against Quadrant 225", dict(snc4=(215, 265), quadrant=225)),
    Prediction("P1b", "The engine-derived 172–178 GB/s per domain is below the raw read rate",
               "raw read ≥ 1.15 × the derived value", dict(derived=(172, 178), factor=1.15)),
    Prediction("P1c", "One SNC4 domain, local DDR read, 14 cores",
               "55–75 GB/s; Quadrant socket DDR 14 cores 212", dict(snc4=(55, 75), quadrant=212)),
    Prediction("P2a", "Per-socket HBM read with 4 domains × 14 cores on local HBM ≈ Quadrant 56 cores (no difference at 5%)",
               "SNC4 545–615 GB/s against Quadrant 571", dict(snc4=(545, 615), quadrant=571)),
    Prediction("P2b", "Per-domain rate falls as domains are added (power-shared clock)",
               "4 domains at once: 0.55–0.75 × one domain alone", dict(ratio=(0.55, 0.75))),
    Prediction("P3a", "Quadrant: no reduced core count beats the plateau. No point with 16–48 streaming cores gives "
               "more GB/s than 56 cores by ≥ 5%, spread or packed",
               "best of 16–48 ≤ 1.0 × the 56-core rate; 48–52 within 5%", dict(best=1.0, near=(48, 52))),
    Prediction("P3b", "SNC4: no reduced k beats k = 14 on 4 domains by ≥ 5%",
               "k = 12 within 5% of k = 14; k ≤ 8 lower by > 15%", dict(k12=0.05, k8=0.15)),
    Prediction("P3c", "While the package is clipped, the lowest pJ per byte coincides with the highest GB/s, because "
               "the package power is pinned near 350 W",
               "minimum pJ/B at the GB/s maximum; HBM read at 56 cores, random data, 600–700 pJ per useful byte "
               "(socket package energy)", dict(pj=(600, 700))),
    Prediction("P3d", "The package sits at about 350 W at every tested core count, but clipping is partial at the low "
               "end: the operating point moves from \"power-limited with the uncore near its 2.5 GHz maximum\" (16 "
               "cores) to \"power-limited with the uncore pulled down\" (≥ 32 cores)",
               "clipping ≤ 30% and uncore ≥ 2.3 GHz at 16 cores; clipping ≥ 90% from 32 cores",
               dict(watts=350, clip16=0.30, uncore16=2.3, clip32=0.90)),
    Prediction("P3e", "Controller GB/s per uncore GHz falls as cores are removed, in both modes",
               "Quadrant 350–375 at 52–56 cores, ≤ 260 at 28–32", dict(high=(350, 375), low=260)),
    Prediction("P3f", "At equal streaming cores per socket and full clipping, SNC4's uncore clock is at least Quadrant's",
               "SNC4 − Quadrant uncore clock 0 to +0.15 GHz", dict(diff=(0.0, 0.15))),
    Prediction("P4a", "Cross-tile HBM read, one domain's 14 cores", "0.60–0.85 × local", dict(ratio=(0.60, 0.85))),
    Prediction("P4b", "Cross-socket HBM read, one domain's 14 cores", "0.15–0.35 × local", dict(ratio=(0.15, 0.35))),
    Prediction("P4c", "One domain reading the 4 HBM nodes of its socket page-interleaved",
               "between cross-tile and local: 0.70–0.95 × local", dict(ratio=(0.70, 0.95))),
    Prediction("P4d", "THP on vs off for page-interleaved reads", "no difference (< 5%)", dict(threshold=0.05)),
    Prediction("P4e", "56 cores per-domain first touch ≥ 56 cores OS interleave over the 4 HBM nodes",
               "first touch 1.05–1.25 × interleave", dict(ratio=(1.05, 1.25))),
    Prediction("P4f", "SNC4 OS page interleave (56 cores) is below Quadrant's hardware interleave (56 cores)",
               "0.80–0.97 × Quadrant", dict(ratio=(0.80, 0.97))),
    Prediction("P5", "Two sockets = 2 × one socket within 5%, in both modes",
               "SNC4 8 domains 1,080–1,230 GB/s; Quadrant 1,100–1,200", dict(snc4=(1080, 1230), quadrant=(1100, 1200))),
    Prediction("P6a", "Idle dependent-load latency, SNC4 local HBM below Quadrant local HBM", "SNC4 5–20 ns lower",
               dict(diff=(5, 20))),
    Prediction("P6b", "Latency order local < cross-tile < cross-socket, HBM and DDR",
               "cross-tile +5–25 ns over local; cross-socket +60–120 ns", dict(tile=(5, 25), remote=(60, 120))),
    Prediction("P6c", "13 streaming neighbours raise local HBM latency by 1.3–2.0 × idle in both modes",
               "1.3–2.0 × idle", dict(ratio=(1.3, 2.0))),
    Prediction("P7", "Random data delivers less than constants, in both modes", "3–12% lower", dict(lower=(0.03, 0.12))),
    Prediction("P8", "Each SNC4 domain's HBM traffic lands on its own group of 8 of the socket's 32 HBM boxes, and its "
               "DDR traffic on 2 of the 8 IMCs", "≥ 90% of the domain's controller bytes in its group",
               dict(share=0.90)),
)

YES, NO, INCONCLUSIVE, MANUAL = "yes", "no", "inconclusive", "manual"


def _within(value: float, bounds: Sequence[float]) -> bool:
    return bounds[0] <= value <= bounds[1]


def _fmt(row: pd.Series, key: str = "gbs", unit: str = "GB/s") -> str:
    low, high = ("low", "high") if key == "gbs" else (f"{key.split('_')[0]}_low", f"{key.split('_')[0]}_high")
    text = f"{row[key]:.0f}"
    if low in row and _present(row[low]):
        text += f" [{row[low]:.0f}–{row[high]:.0f}]"
    return f"{text} {unit}"


class _Missing(Exception):
    """A case a prediction needs is missing, ambiguous or has fewer than three accepted launches."""


def _need(cases: pd.DataFrame, mode: str, questions: Sequence[str] = (), **attrs: Any) -> pd.Series:
    row, why = pick(cases, mode, questions, **attrs)
    if row is None:
        raise _Missing(why)
    if not row["rankable"]:
        raise _Missing(f"{MODE_NAMES[mode]} {row['name']}: {row['launches']} accepted launches (3 needed)")
    return row


def _rankable(frame: pd.DataFrame) -> pd.DataFrame:
    return frame[frame.rankable.astype(bool)] if len(frame) else frame


def _q3_points(cases: pd.DataFrame, mode: str) -> pd.DataFrame:
    points = _rankable(select(cases, mode, question="Q3", kind="read", tier="hbm", sockets="0", pattern="random"))
    if points.empty:
        raise _Missing(f"{MODE_NAMES[mode]}: no Q3 HBM read point with 3 launches")
    return points


def _socket56(cases: pd.DataFrame, mode: str, points: pd.DataFrame) -> pd.Series:
    full = points[points.total_cores.eq(56)]
    if len(full):
        spread = full[full.layout.eq("spread")]
        return (spread if len(spread) else full).iloc[0]
    return _need(cases, mode, ("Q1",), kind="read", **SOCKET_HBM)


def _p1a(c, t, b):
    s = _need(c, "snc4", ("Q1",), kind="read", **DOMAIN_HBM)
    q = _need(c, "quadrant", ("Q1",), kind="read", **DOMAIN_HBM)
    ratio = s.gbs / q.gbs
    return (f"SNC4 {_fmt(s)} vs Quadrant {_fmt(q)}; ratio {ratio:.3f}",
            YES if ratio >= 1 - THRESHOLD else NO, _within(s.gbs, b["snc4"]))


def _p1b(c, t, b):
    s = _need(c, "snc4", ("Q1",), kind="read", **DOMAIN_HBM)
    # Statement: the derived 172-178 is below the raw rate (verdict); range: raw >= 1.15 x derived (in_range).
    d_lo, d_hi = b["derived"]
    verdict = YES if s.gbs >= (1 + THRESHOLD) * d_hi else NO if s.gbs <= d_lo else INCONCLUSIVE
    return (f"SNC4 raw read {_fmt(s)} = {s.gbs / 175:.2f} × 175 (derived 172–178)", verdict,
            s.gbs >= b["factor"] * d_hi)


def _p1c(c, t, b):
    s = _need(c, "snc4", ("Q1",), kind="read", **{**DOMAIN_HBM, "mem_role": "local_ddr"})
    q, _ = pick(c, "quadrant", ("Q1",), kind="read", **{**DOMAIN_HBM, "mem_role": "local_ddr"})
    text = f"SNC4 {_fmt(s)}" + (f"; Quadrant 14 cores {_fmt(q)}" if q is not None else "")
    ok = _within(s.gbs, b["snc4"])
    return text, YES if ok else NO, ok


def _p2a(c, t, b):
    s = _need(c, "snc4", ("Q1", "Q2"), kind="read", **SOCKET_HBM)
    q = _need(c, "quadrant", ("Q1", "Q2"), kind="read", **SOCKET_HBM)
    ratio = s.gbs / q.gbs
    return (f"SNC4 {_fmt(s)} vs Quadrant {_fmt(q)}; ratio {ratio:.3f}",
            YES if abs(ratio - 1) < THRESHOLD else NO, _within(s.gbs, b["snc4"]))


def _p2b(c, t, b):
    one = _need(c, "snc4", ("Q2", "Q1"), kind="read", **DOMAIN_HBM)
    four = _need(c, "snc4", ("Q2", "Q1"), kind="read", **SOCKET_HBM)
    per = four.per_domain_gbs if _present(four.per_domain_gbs) else four.gbs / 4
    ratio = per / one.gbs
    return (f"per domain {per:.0f} GB/s with 4 domains vs {one.gbs:.0f} alone; ratio {ratio:.3f}",
            YES if ratio <= 1 - THRESHOLD else NO, _within(ratio, b["ratio"]))


def _p3a(c, t, b):
    points = _q3_points(c, "quadrant")
    ref = _socket56(c, "quadrant", points)
    reduced = points[points.total_cores.between(16, 48)]
    if reduced.empty:
        raise _Missing("Quadrant: no Q3 point with 16–48 cores")
    best = reduced.loc[reduced.gbs.idxmax()]
    ratio = best.gbs / ref.gbs
    near = points[points.total_cores.between(*b["near"])]
    near_ok = all(abs(r / ref.gbs - 1) < THRESHOLD for r in near.gbs)
    return (f"best reduced point {best['name']} {best.gbs:.0f} GB/s = {ratio:.3f} × the 56-core {ref.gbs:.0f}",
            YES if ratio < 1 + THRESHOLD else NO, ratio <= b["best"] and near_ok)


def _p3b(c, t, b):
    points = _q3_points(c, "snc4")
    four = points[points.domains_active.eq(4) & points.layout.isin(["spread", None])]
    ref = four[four.cores_per_domain.eq(14)]
    ref = ref.iloc[0] if len(ref) else _need(c, "snc4", ("Q1",), kind="read", **SOCKET_HBM)
    reduced = four[four.cores_per_domain.lt(14)]
    if reduced.empty:
        raise _Missing("SNC4: no Q3 4-domain point with k < 14")
    ratios = {int(k): g / ref.gbs for k, g in zip(reduced.cores_per_domain, reduced.gbs)}
    best = max(ratios.values())
    in_range = (12 in ratios and abs(ratios[12] - 1) < b["k12"]) and all(
        r < 1 - b["k8"] for k, r in ratios.items() if k <= 8)
    shown = ", ".join(f"k={k}: {r:.3f}" for k, r in sorted(ratios.items()))
    return f"ratio to k = 14 ({ref.gbs:.0f} GB/s): {shown}", YES if best < 1 + THRESHOLD else NO, in_range


def _p3c(c, t, b, modes=MODES):
    texts, verdicts, ranges = [], [], []
    for mode in modes:
        points = _q3_points(c, mode).dropna(subset=["pj_per_useful_byte"])
        if points.empty:
            raise _Missing(f"{MODE_NAMES[mode]}: Q3 points have no package power")
        fastest = points.loc[points.gbs.idxmax()]
        cheapest = points.loc[points.pj_per_useful_byte.idxmin()]
        excess = fastest.pj_per_useful_byte / cheapest.pj_per_useful_byte - 1
        ref = _socket56(c, mode, points)
        texts.append(f"{MODE_NAMES[mode]}: max GB/s {fastest['name']} at {fastest.pj_per_useful_byte:.0f} pJ/B, "
                     f"min pJ/B {cheapest['name']} {cheapest.pj_per_useful_byte:.0f}; 56 cores "
                     f"{ref.pj_per_useful_byte:.0f} pJ/B")
        verdicts.append(excess < THRESHOLD)
        ranges.append(excess < THRESHOLD and _present(ref.pj_per_useful_byte) and _within(ref.pj_per_useful_byte, b["pj"]))
    return "; ".join(texts), YES if all(verdicts) else NO, all(ranges)


def _p3d(c, t, b, modes=MODES):
    texts, holds, ranges = [], [], []
    for mode in modes:
        points = _q3_points(c, mode).dropna(subset=["pkg_w", "pcu_clip", "uncore_ghz"])
        low, high = points[points.total_cores.eq(16)], points[points.total_cores.ge(32)]
        if low.empty or high.empty:
            raise _Missing(f"{MODE_NAMES[mode]}: Q3 telemetry at 16 and ≥ 32 cores needed")
        # "every tested core count" of P3d means the per-socket totals 16-56, not one domain's 4-14 cores.
        socket_points = points[points.total_cores.ge(16)]
        watts = all(abs(w / b["watts"] - 1) < THRESHOLD for w in socket_points.pkg_w)
        ok = (low.pcu_clip.le(b["clip16"]).all() and low.uncore_ghz.ge(b["uncore16"]).all()
              and high.pcu_clip.ge(b["clip32"]).all())
        texts.append(f"{MODE_NAMES[mode]}: package {socket_points.pkg_w.min():.0f}–{socket_points.pkg_w.max():.0f} W at 16–56 cores; 16 cores clip "
                     f"{low.pcu_clip.max():.0%}, uncore {low.uncore_ghz.min():.2f} GHz; ≥ 32 cores clip ≥ {high.pcu_clip.min():.0%}")
        holds.append(watts and ok)
        ranges.append(ok)
    return "; ".join(texts), YES if all(holds) else NO, all(ranges)


def _p3e(c, t, b, modes=MODES):
    texts, falls, ranges = [], [], []
    for mode in modes:
        points = _q3_points(c, mode).dropna(subset=["ctrl_per_ghz"])
        if points.total_cores.nunique() < 2:
            raise _Missing(f"{MODE_NAMES[mode]}: controller rate per GHz at two core counts needed")
        lo_cores, hi_cores = points.total_cores.min(), points.total_cores.max()
        lo = points[points.total_cores.eq(lo_cores)].ctrl_per_ghz.median()
        hi = points[points.total_cores.eq(hi_cores)].ctrl_per_ghz.median()
        falls.append(lo < (1 - THRESHOLD) * hi)
        texts.append(f"{MODE_NAMES[mode]}: {hi:.0f} at {hi_cores:.0f} cores, {lo:.0f} at {lo_cores:.0f}")
        if mode == "quadrant":
            top = points[points.total_cores.between(52, 56)].ctrl_per_ghz
            bottom = points[points.total_cores.between(28, 32)].ctrl_per_ghz
            ranges.append(len(top) > 0 and len(bottom) > 0 and all(_within(v, b["high"]) for v in top)
                          and all(v <= b["low"] for v in bottom))
    return "; ".join(texts), YES if all(falls) else NO, all(ranges)


def _p3f(c, t, b):
    core = t.get("core")
    if core is None or core.empty:
        raise _Missing("no Q3 points in both modes")
    both = core[(core.quadrant_launches.fillna(0) >= 3) & (core.snc4_launches.fillna(0) >= 3)
                & (core.kind == "read") & (core.quadrant_pcu_clip.fillna(0) >= 0.9) & (core.snc4_pcu_clip.fillna(0) >= 0.9)]
    both = both.dropna(subset=["quadrant_uncore_ghz", "snc4_uncore_ghz"])
    if both.empty:
        raise _Missing("no Q3 read point clipped ≥ 90% in both modes")
    diffs = both.snc4_uncore_ghz - both.quadrant_uncore_ghz
    lower = (diffs < -THRESHOLD * both.quadrant_uncore_ghz).any()
    return (f"{len(both)} matched clipped points, SNC4 − Quadrant {diffs.min():+.2f} to {diffs.max():+.2f} GHz",
            NO if lower else YES, bool(diffs.between(*b["diff"]).all()))


def _locality(c, role, thp=None):
    local = _need(c, "snc4", ("Q4", "Q1"), kind="read", **DOMAIN_HBM)
    attrs = dict(question="Q4", kind="read", total_cores=14, domain_set="s0.0", mem_role=role)
    if thp:
        attrs["thp"] = thp
    other = _need(c, "snc4", (), **attrs)
    return local, other, other.gbs / local.gbs


def _range_check(text: str, ratio: float, bounds) -> tuple[str, str, bool]:
    ok = _within(ratio, bounds)
    return f"{text}; ratio {ratio:.3f}", YES if ok else NO, ok


def _p4a(c, t, b):
    local, tile, ratio = _locality(c, "tile_hbm")
    return _range_check(f"cross-tile {_fmt(tile)} vs local {_fmt(local)}", ratio, b["ratio"])


def _p4b(c, t, b):
    local, remote, ratio = _locality(c, "remote_hbm")
    return _range_check(f"cross-socket {_fmt(remote)} vs local {_fmt(local)}", ratio, b["ratio"])


def _p4c(c, t, b):
    local, inter, ratio = _locality(c, "socket_hbm", thp="on")
    _, tile, tile_ratio = _locality(c, "tile_hbm")
    ok = _within(ratio, b["ratio"]) and tile_ratio < ratio < 1
    return f"interleaved {_fmt(inter)} = {ratio:.3f} × local, cross-tile {tile_ratio:.3f} × local", YES if ok else NO, ok


def _p4d(c, t, b):
    pairs = t.get("q4_thp")
    if pairs is None or pairs.empty:
        raise _Missing("no THP on/off pair")
    pairs = pairs[pairs["mode"].eq("snc4")]
    if pairs.empty:
        raise _Missing("SNC4: no THP on/off pair")
    ok = bool((abs(pairs.ratio - 1) < b["threshold"]).all())
    shown = ", ".join(f"{r.total_cores:.0f} cores {r.ratio:.3f}" for r in pairs.itertuples())
    return f"THP on / off: {shown}", YES if ok else NO, ok


def _interleave56(c, mode):
    rows = _rankable(select(c, mode, question="Q4", total_cores=56, mem_role="socket_hbm"))
    rows = rows[~rows.policy.eq("firsttouch_own")]
    if rows.empty:
        raise _Missing(f"{MODE_NAMES[mode]}: no 56-core socket_hbm case with 3 launches")
    return rows


def _p4e(c, t, b):
    first = _need(c, "snc4", (), question="Q4", total_cores=56, policy="firsttouch_own")
    ratios = {r.thp: first.gbs / r.gbs for r in _interleave56(c, "snc4").itertuples()}
    # Statement: first touch >= interleave, a shortfall within the 5% threshold counting as equal (verdict);
    # range: 1.05-1.25 x (in_range).
    holds = all(v >= 1 - THRESHOLD for v in ratios.values())
    ok = all(_within(v, b["ratio"]) for v in ratios.values())
    shown = ", ".join(f"THP {k}: {v:.3f}" for k, v in sorted(ratios.items()))
    return f"first touch {_fmt(first)} over interleave: {shown}", YES if holds else NO, ok


def _p4f(c, t, b):
    ratios = {}
    for r in _interleave56(c, "snc4").itertuples():
        q, _ = pick(c, "quadrant", (), name=r.name)
        if q is None or not q.rankable:
            q = _need(c, "quadrant", ("Q4", "Q1"), kind="read", **SOCKET_HBM)
        ratios[r.name if q["name"] == r.name else f"{r.name} vs {q['name']}"] = r.gbs / q.gbs
    # Statement: SNC4 interleave below Quadrant (verdict: yes beyond the 5% threshold, no at or above parity,
    # inconclusive in between); range: 0.80-0.97 x (in_range).
    values = list(ratios.values())
    verdict = (YES if all(v <= 1 - THRESHOLD for v in values) else NO if any(v >= 1 for v in values)
               else INCONCLUSIVE)
    ok = all(_within(v, b["ratio"]) for v in values)
    return "; ".join(f"{k}: {v:.3f}" for k, v in ratios.items()), verdict, ok


def _p5(c, t, b):
    table = t.get("q5")
    if table is None or table.empty:
        raise _Missing("no two-socket case")
    texts, holds, ranges = [], [], []
    for mode in MODES:
        rows = table[table["mode"].eq(mode) & table.both_over_sum.notna()]
        if rows.empty or (rows.launches < MINIMUM_LAUNCHES).any():
            raise _Missing(f"{MODE_NAMES[mode]}: two-socket comparison incomplete")
        for r in rows.itertuples():
            holds.append(abs(r.both_over_sum - 1) < THRESHOLD)
            texts.append(f"{MODE_NAMES[mode]} {r.kind}: both {r.both_gbs:.0f} GB/s = {r.both_over_sum:.3f} × the sum")
            if r.kind == "read":
                ranges.append(_within(r.both_gbs, b[mode]))
    return "; ".join(texts), YES if all(holds) else NO, bool(ranges) and all(ranges)


def _latency(c, mode, role, neighbours=0):
    return _need(c, mode, ("Q6",), question="Q6", mem_role=role, neighbours=neighbours)


def _p6a(c, t, b):
    s, q = _latency(c, "snc4", "local_hbm"), _latency(c, "quadrant", "local_hbm")
    diff = q.latency_ns - s.latency_ns
    verdict = YES if s.latency_ns <= (1 - THRESHOLD) * q.latency_ns else NO if diff <= 0 else INCONCLUSIVE
    return (f"idle local HBM: SNC4 {_fmt(s, 'latency_ns', 'ns')}, Quadrant {_fmt(q, 'latency_ns', 'ns')}; "
            f"{diff:+.1f} ns", verdict, _within(diff, b["diff"]))


def _p6b(c, t, b):
    texts, holds, ranges = [], [], []
    for mode in MODES:
        for tier in ("hbm", "ddr"):
            local = _latency(c, mode, f"local_{tier}")
            remote = _latency(c, mode, f"remote_{tier}")
            steps = [("remote", remote.latency_ns - local.latency_ns, b["remote"])]
            if mode == "snc4":
                tile = _latency(c, mode, f"tile_{tier}")
                steps.insert(0, ("tile", tile.latency_ns - local.latency_ns, b["tile"]))
                holds.append(local.latency_ns < tile.latency_ns < remote.latency_ns)
            else:
                holds.append(local.latency_ns < remote.latency_ns)
            ranges += [_within(d, bounds) for _, d, bounds in steps]
            texts.append(f"{MODE_NAMES[mode]} {tier.upper()} local {local.latency_ns:.0f} ns, "
                         + ", ".join(f"{name} {d:+.0f}" for name, d, _ in steps))
    return "; ".join(texts), YES if all(holds) else NO, all(ranges)


def _p6c(c, t, b):
    texts, ranges = [], []
    for mode in MODES:
        idle, loaded = _latency(c, mode, "local_hbm"), _latency(c, mode, "local_hbm", 13)
        ratio = loaded.latency_ns / idle.latency_ns
        texts.append(f"{MODE_NAMES[mode]}: {idle.latency_ns:.0f} → {loaded.latency_ns:.0f} ns ({ratio:.2f} ×)")
        ranges.append(_within(ratio, b["ratio"]))
    return "; ".join(texts), YES if all(ranges) else NO, all(ranges)


def _p7(c, t, b):
    table = t.get("q7")
    if table is None or table.empty:
        raise _Missing("no Q7 control cell")
    const = table[table.pattern.eq("const") & table.random_over_pattern.notna()]
    if set(const["mode"]) != set(MODES) or (const.launches < MINIMUM_LAUNCHES).any():
        raise _Missing("Q7 constants against random incomplete in a mode")
    lower = 1 - const.random_over_pattern
    verdict = YES if (lower >= THRESHOLD).all() else NO if (lower <= 0).any() else INCONCLUSIVE
    shown = ", ".join(f"{MODE_NAMES[r.mode]} {r.name} {1 - r.random_over_pattern:+.1%}" for r in const.itertuples())
    return f"random below constants: {shown}", verdict, bool(lower.between(*b["lower"]).all())


def _p8(c, t, b):
    table = t.get("q8")
    if table is None or table.empty:
        raise _Missing("no per-box counts")
    snc4 = table[table["mode"].eq("snc4")]
    if snc4.empty or (snc4.launches < MINIMUM_LAUNCHES).any() or set(snc4.tier) != {"hbm", "ddr"}:
        raise _Missing("SNC4 per-box counts incomplete")
    ok = bool((snc4.top_share >= b["share"]).all() and snc4.groups_disjoint.all())
    shown = ", ".join(f"{r.domain} {r.tier.upper()} {r.top_share:.0%}" for r in snc4.itertuples())
    disjoint = "disjoint" if snc4.groups_disjoint.all() else "overlapping"
    return f"top-group share {shown}; groups {disjoint}", YES if ok else NO, ok


CHECKS: dict[str, Callable[[pd.DataFrame, Mapping[str, pd.DataFrame], Mapping[str, Any]], tuple[str, str, bool]]] = {
    "P1a": _p1a, "P1b": _p1b, "P1c": _p1c, "P2a": _p2a, "P2b": _p2b, "P3a": _p3a, "P3b": _p3b, "P3c": _p3c,
    "P3d": _p3d, "P3e": _p3e, "P3f": _p3f, "P4a": _p4a, "P4b": _p4b, "P4c": _p4c, "P4d": _p4d, "P4e": _p4e,
    "P4f": _p4f, "P5": _p5, "P6a": _p6a, "P6b": _p6b, "P6c": _p6c, "P7": _p7, "P8": _p8,
}


def evaluate_predictions(tables: Mapping[str, pd.DataFrame]) -> pd.DataFrame:
    """P-id | prediction | range | observed | verdict | in_range for the frozen predictions.

    ``verdict`` answers the prediction's statement from the medians of launch medians, with the 5% threshold
    where the statement is about a difference or a tie: yes, no, or inconclusive (a case it needs is missing,
    ambiguous or has fewer than three accepted launches, or the difference lies between zero and the
    threshold where the statement asserts one). ``in_range`` says whether the estimated range held (None when
    inconclusive). A prediction without a mechanical check is "manual".
    """

    cases = tables.get("cases", pd.DataFrame())
    rows = []
    for p in PREDICTIONS:
        check = CHECKS.get(p.id)
        row = dict(id=p.id, prediction=p.statement, range=p.range, label="estimated")
        if check is None:
            row.update(observed="", verdict=MANUAL, in_range=None)
        elif cases.empty:
            row.update(observed="no accepted launches", verdict=INCONCLUSIVE, in_range=None)
        else:
            try:
                observed, verdict, in_range = check(cases, tables, p.bounds)
            except _Missing as exc:
                observed, verdict, in_range = str(exc), INCONCLUSIVE, None
            row.update(observed=observed, verdict=verdict,
                       in_range=None if verdict == INCONCLUSIVE and in_range is None else bool(in_range))
        rows.append(row)
    return pd.DataFrame(rows, columns=["id", "prediction", "range", "label", "observed", "verdict", "in_range"])


# --------------------------------------------------------------------------- figures
def _figure_style(fig, title, x, y, height=490):
    from hwbench.analysis import style

    return style(fig, title, x, y, height)


def q3_figure(cases: pd.DataFrame, label: str = "measured"):
    """GB/s, pJ per useful byte, uncore GHz and PCU clipping against streaming cores per socket (Q3, HBM read).

    ``label`` names what the rates are (measured; "modelled (synthetic)" for a synthetic render), here and in
    the other figures.
    """

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    points = cases[cases.question.eq("Q3") & cases.kind.eq("read") & cases.tier.eq("hbm")]
    panels = [("gbs", f"Useful GB/s ({label})"), ("pj_per_useful_byte", "pJ per useful byte (derived)"),
              ("uncore_ghz", f"Uncore GHz ({label})"), ("pcu_clip", f"PCU power clipping ({label})")]
    fig = make_subplots(rows=2, cols=2, subplot_titles=[p[1] for p in panels], horizontal_spacing=0.1,
                        vertical_spacing=0.16)
    points = points.assign(series=[d if layout == "spread" else 0 for d, layout in zip(points.domains_active, points.layout)])
    for (mode, layout, domains), part in points.groupby(["mode", "layout", "series"], dropna=False):
        part = part.sort_values("total_cores").drop_duplicates("total_cores")
        name = (f"{MODE_NAMES[mode]} · spread over {domains:.0f} domain{'s' if domains != 1 else ''}"
                if layout == "spread" else f"{MODE_NAMES[mode]} · packed")
        for i, (key, _) in enumerate(panels):
            if part[key].isna().all():
                continue
            error = dict(type="data", array=part.high - part.gbs, arrayminus=part.gbs - part.low) if key == "gbs" else None
            fig.add_trace(go.Scatter(
                x=part.total_cores, y=part[key], mode="lines+markers", name=name, legendgroup=name,
                showlegend=i == 0, error_y=error,
                line=dict(color=MODE_COLORS[mode], dash=LAYOUT_DASH.get(layout, "solid"), width=2.5),
                marker=dict(size=7, symbol=["x", "circle", "square", "diamond", "triangle-up"][int(domains or 0)])),
                row=i // 2 + 1, col=i % 2 + 1)
    fig = _figure_style(fig, "Q3 · power operating point, HBM read on socket 0", "Streaming cores on the socket", "",
                        height=820)
    fig.update_yaxes(tickformat=".0%", row=2, col=2)
    return fig


def q1_figure(cases: pd.DataFrame, label: str = "measured"):
    """Useful GB/s against cores on one domain (1–14) and the 56-core socket, per kind and tier (Q1)."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    q1 = cases[cases.question.eq("Q1") & cases.result.eq("gbs")]
    kinds = [k for k in ("read", "triad", "copy") if k in set(q1.kind)]
    fig = make_subplots(rows=1, cols=max(len(kinds), 1), subplot_titles=kinds, shared_yaxes=True)
    for col, kind in enumerate(kinds, start=1):
        for (mode, tier), part in q1[q1.kind.eq(kind)].groupby(["mode", "tier"]):
            part = part.sort_values("total_cores")
            name = f"{MODE_NAMES[mode]} · {tier.upper()}"
            fig.add_trace(go.Scatter(
                x=part.total_cores, y=part.gbs, mode="lines+markers", name=name, legendgroup=name, showlegend=col == 1,
                error_y=dict(type="data", array=part.high - part.gbs, arrayminus=part.gbs - part.low),
                line=dict(color=MODE_COLORS[mode], dash="solid" if tier == "hbm" else "dash", width=2.5)),
                row=1, col=col)
    fig.update_xaxes(type="log")
    return _figure_style(fig, "Q1 · ceilings per domain and per socket", "Streaming cores", f"Useful GB/s ({label})")


def q2_figure(q2: pd.DataFrame, label: str = "measured"):
    """Per-domain and per-socket HBM rates against domains streaming at once (Q2)."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    fig = make_subplots(rows=1, cols=2, subplot_titles=["Per socket", "Per domain"])
    for (mode, kind), part in q2.groupby(["mode", "kind"]):
        name = f"{MODE_NAMES[mode]} · {kind}"
        dash = "solid" if kind == "read" else "dash"
        fig.add_trace(go.Scatter(x=part.domains_active, y=part.socket_gbs, mode="lines+markers", name=name,
                                 legendgroup=name, error_y=dict(type="data", array=part.high - part.socket_gbs,
                                                                arrayminus=part.socket_gbs - part.low),
                                 line=dict(color=MODE_COLORS[mode], dash=dash, width=2.5)), row=1, col=1)
        fig.add_trace(go.Scatter(x=part.domains_active, y=part.per_domain_gbs, mode="lines+markers", name=name,
                                 legendgroup=name, showlegend=False,
                                 line=dict(color=MODE_COLORS[mode], dash=dash, width=2.5)), row=1, col=2)
    return _figure_style(fig, "Q2 · domains streaming at once, 14 cores each, local HBM", "Domains",
                         f"Useful GB/s ({label})")


def q4_figure(q4: pd.DataFrame, label: str = "measured"):
    """Locality ratios (Q4): each placement over local (14 cores) or first touch (56 cores)."""

    import plotly.graph_objects as go

    fig = go.Figure()
    for mode, part in q4.groupby("mode"):
        labels = [f"{r.total_cores:.0f} cores · {r.mem_role} · {r.policy} · THP {r.thp}" for r in part.itertuples()]
        fig.add_trace(go.Bar(x=labels, y=part.ratio, name=MODE_NAMES[mode], marker_color=MODE_COLORS[mode]))
    fig.add_hline(y=1, line=dict(color="#898781", dash="dot"))
    return _figure_style(fig, "Q4 · locality, ratio to local (14 cores) or first touch (56 cores)", "",
                         "Ratio of useful GB/s (derived)", height=560)


def q6_figure(q6: pd.DataFrame, label: str = "measured"):
    """Dependent-load latency by target and neighbours (Q6)."""

    import plotly.graph_objects as go

    fig = go.Figure()
    for (mode, neighbours), part in q6.groupby(["mode", "neighbours"]):
        fig.add_trace(go.Bar(
            x=[f"{r.locality} {r.tier.upper()}" for r in part.itertuples()], y=part.latency_ns,
            name=f"{MODE_NAMES[mode]} · {neighbours:.0f} neighbours", marker_color=MODE_COLORS[mode],
            marker_pattern_shape={0: "", 4: "/", 13: "x"}.get(int(neighbours), "."),
            error_y=dict(type="data", array=part.latency_high - part.latency_ns,
                         arrayminus=part.latency_ns - part.latency_low)))
    fig.update_layout(barmode="group")
    return _figure_style(fig, "Q6 · dependent-load latency", "Target", f"ns per load ({label})")


def q8_figure(shares: pd.DataFrame, label: str = "measured"):
    """Share of the socket's controller bytes per box while one domain streams (Q8)."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    tiers = [t for t in ("hbm", "ddr") if t in set(shares.tier)]
    modes = [m for m in MODES if m in set(shares["mode"])]
    fig = make_subplots(rows=len(modes), cols=len(tiers), subplot_titles=[
        f"{MODE_NAMES[m]} · {t.upper()} boxes" for m in modes for t in tiers])
    for i, mode in enumerate(modes, start=1):
        for j, tier in enumerate(tiers, start=1):
            part = shares[shares["mode"].eq(mode) & shares.tier.eq(tier)]
            grid = part.pivot_table(index="domain", columns="box", values="share")
            fig.add_trace(go.Heatmap(z=grid.values, x=list(grid.columns), y=list(grid.index), zmin=0,
                                     zmax=max(0.25, float(grid.values.max())), colorscale="Oranges",
                                     showscale=i == 1 and j == len(tiers)), row=i, col=j)
    return _figure_style(fig, f"Q8 · share of the socket's controller bytes per box ({label})", "Box",
                         "Loaded domain", height=380 * max(len(modes), 1))


# =========================================================================== SNC4 campaign against the reference
# Only the SNC4 node ran the protocol (docs/SNC4_CAMPAIGN_LOG.md, deviation D1). The Quadrant side of every
# comparison is a historical campaign of the Quadrant node, chosen per SNC4 case in
# analysis/two_modes/quadrant_reference.csv (match quality "close" or "none", never "exact").
REFERENCE_CSV = Path("analysis/two_modes/quadrant_reference.csv")
NODE_STATES_CSV = Path("analysis/two_modes/quadrant_node_states.csv")
#: The Quadrant node's December reconfiguration (no cpufreq driver, C1-only idle, 167-171 W idle package).
DECEMBER_STATE = "2026-12-01"
#: Confound magnitudes, each an estimate built from measured Quadrant differences of the reference notes
#: (analysis/two_modes/QUADRANT_REFERENCE.md). A power-limited cell feels the node state and launch method;
#: an unclipped one barely does.
CONFOUND_BOUNDS = {
    # 56-core HBM read: November 571 GB/s against 9 December 519-521 (same CPUs and pattern).
    "december_state_clipped": 0.097,
    # December const and zero reads 2.7-4.5% below October's same-harness runs.
    "december_state_unclipped": 0.045,
    # 56-core HBM read: Slurm 571 against SSH 534-556.
    "ssh_clipped": 0.065,
    # E6: random against the thesis pattern for HBM reads (+0.4%); E7: NT Triad thesis against random (1.6%).
    "pattern_read": 0.004,
    "pattern_write": 0.016,
}
#: A cell is power-limited when either side clips at least this fraction of the time (or, without clipping
#: telemetry, streams at least this many cores of one socket from HBM).
POWER_LIMITED_CLIP = 0.5
POWER_LIMITED_CORES = 28
VERDICT_SAME = "no difference (within 5%)"
VERDICT_CONFOUNDED = "can't separate mode from node"
VERDICT_NO_REFERENCE = "no reference"
VERDICT_FEW = "fewer than 3 launches"


def few_reference_verdict(launches: float) -> str:
    """The verdict of a comparison whose Quadrant reference has fewer than 3 launches (the ratio is kept)."""

    n = int(launches)
    return f"reference has {n} launch{'' if n == 1 else 'es'}; {VERDICT_CONFOUNDED}"


def is_few_reference(verdict: Any) -> bool:
    return str(verdict).startswith("reference has ")
NO_DATA = "no data yet"
#: Every Quadrant reference campaign ran on cresco8-hbm14 (quadrant_node_states.csv, column ``node``), every
#: SNC4 campaign on cresco8-hbm13. The campaign-to-campaign spread of hbm14 does not bound chip-to-chip
#: variation between two parts of the same SKU, so this confound applies to every cross-mode case, unbounded.
NODE_CONFOUND = ("different node: Quadrant cresco8-hbm14 against SNC4 cresco8-hbm13; chip-to-chip variation "
                 "not bounded (the campaign spreads are of hbm14 alone)")
NOT_SEPARABLE = VERDICT_CONFOUNDED
#: A comparison is "clipped" when both sides clip at least this fraction of the time, "unclipped" when both
#: clip at most ``UNCLIPPED``.
CLIPPED, UNCLIPPED = 0.90, 0.10
#: Quadrant cases whose primary reference has no controller or uncore counters, with a Quadrant campaign of the
#: same harness that has them: (campaign, kernel, threads), from data/processed/measurements.csv.
COUNTER_REFERENCES = {
    "q3_triad_hbm_k14_d4_spread_random": ("flat-ustreams-20261019T205225Z", "triad", 56),
}
#: Same-campaign Quadrant read of the counter references (for the Triad/read ratio).
COUNTER_READ = ("flat-ustreams-20261019T205225Z", "read", 56)
MEASUREMENTS_CSV = Path("data/processed/measurements.csv")
#: A window of a counter reference is steady when its socket-0 package is within 2% of PL1 (the first windows of
#: a launch run above PL1 on the PL2 budget).
PL1_W = 350.0
STEADY_PKG_W = PL1_W * 1.02


def load_reference(root: str | Path, path: str | Path | None = None) -> pd.DataFrame:
    """The Quadrant reference table, one row per SNC4 case (empty when the file is absent)."""

    path = Path(path) if path is not None else Path(root) / REFERENCE_CSV
    if not path.exists():
        return pd.DataFrame(columns=["snc4_case", "quadrant_value", "match_quality"])
    frame = pd.read_csv(path, dtype=str, keep_default_na=False)
    for column in ("quadrant_value", "quadrant_min", "quadrant_max", "n_launches", "cross_campaign_spread_pct",
                   "quadrant_controller_gbs", "quadrant_uncore_ghz", "quadrant_package_w",
                   "quadrant_pcu_power_clip_pct", "dec9_value", "total_cores"):
        if column in frame:
            frame[column] = pd.to_numeric(frame[column].replace("", None), errors="coerce")
    return frame


def load_node_states(root: str | Path, path: str | Path | None = None) -> pd.DataFrame:
    path = Path(path) if path is not None else Path(root) / NODE_STATES_CSV
    return pd.read_csv(path, dtype=str, keep_default_na=False) if path.exists() else pd.DataFrame()


def _num(value: Any) -> float | None:
    try:
        value = float(value)
    except (TypeError, ValueError):
        return None
    return None if math.isnan(value) else value


def reference_confounds(ref: Mapping[str, Any], snc4: Mapping[str, Any] | None = None) -> tuple[list[str], float]:
    """The confounds of one SNC4-against-reference comparison and the largest difference they can explain.

    Returns (descriptions, bound). ``bound`` is the largest quantified confound (estimated from measured
    Quadrant differences, :data:`CONFOUND_BOUNDS`); ``inf`` when a listed confound other than the node cannot
    be bounded (a different kernel or CPU layout). The different node (:data:`NODE_CONFOUND`) is always listed
    first and is unbounded for every case; it is not folded into ``bound`` because it is handled by
    :func:`decompose_ratio` instead.
    """

    snc4 = {} if snc4 is None else dict(snc4)
    differences = str(ref.get("protocol_differences") or "")
    date = str(ref.get("date") or "")
    launch = str(ref.get("launch_method") or "")
    clip_q = _num(ref.get("quadrant_pcu_power_clip_pct"))
    clip_s = _num(snc4.get("pcu_clip"))
    cores = _num(snc4.get("total_cores")) or _num(ref.get("total_cores")) or 0
    if clip_q is not None or clip_s is not None:
        limited = (clip_q or 0) / 100 >= POWER_LIMITED_CLIP or (clip_s or 0) >= POWER_LIMITED_CLIP
    else:
        limited = cores >= POWER_LIMITED_CORES and str(snc4.get("tier") or ref.get("tier")) == "hbm"
    items: list[tuple[str, float]] = [(NODE_CONFOUND, 0.0)]
    if date >= DECEMBER_STATE:
        key = "december_state_clipped" if limited else "december_state_unclipped"
        items.append((f"node state: {date} hbm14 without cpufreq driver, 167-171 W idle, against hbm13 at about "
                      f"139 W ({CONFOUND_BOUNDS[key]:.1%})", CONFOUND_BOUNDS[key]))
    elif date:
        items.append((f"date {date}: hbm14 then had acpi-cpufreq and about 135 W idle, like hbm13 now (0%)", 0.0))
    if launch.startswith("ssh"):
        bound = CONFOUND_BOUNDS["ssh_clipped"] if limited else 0.0
        items.append((f"launch SSH against Slurm ({bound:.1%})", bound))
    spread = _num(ref.get("cross_campaign_spread_pct"))
    if spread:
        items.append((f"Quadrant campaigns disagree by {spread:.1f}% on these CPUs (window, working set, launch, date)",
                      spread / 100))
    if "data pattern" in differences:
        key = "pattern_read" if str(snc4.get("kind") or ref.get("kind")) == "read" else "pattern_write"
        items.append((f"data pattern random against the thesis pattern ({CONFOUND_BOUNDS[key]:.1%})",
                      CONFOUND_BOUNDS[key]))
    match = re.search(r"core count: SNC4 (\d+) vs Quadrant (\d+)", differences)
    if match:
        s, q = int(match.group(1)), int(match.group(2))
        items.append((f"core count {s} against {q} ({abs(q / s - 1):.1%})", abs(q / s - 1)))
    if "CPU ids/layout" in differences:
        items.append(("different CPU layout at the same core count (not bounded under Quadrant)", math.inf))
    if "KERNEL VARIANT" in differences:
        items.append(("different kernel (stream_gap NT loop): not bounded", math.inf))
    for name in ("window length", "working-set size", "process structure", "THP", "neighbour working set"):
        if name in differences:
            items.append((f"{name} (inside the campaign spread)", 0.0))
    if "read/Triad loop" in differences:
        items.append(("4 MiB chunked loop against the unchunked loop, same arithmetic (not quantified)", 0.0))
    return [text for text, _ in items], max((b for _, b in items), default=0.0)


def decompose_ratio(snc4: Mapping[str, Any], quadrant: Mapping[str, Any], sockets: int = 1) -> dict[str, float] | None:
    """Describe a useful-GB/s ratio SNC4 / Quadrant as three factors (all derived from measured values).

    useful GB/s = uncore GHz × (controller GB/s per uncore GHz) × (useful / controller bytes), so

    * ``clock_factor`` = uncore GHz ratio: the clock the package reaches at its power limit;
    * ``per_ghz_factor`` = ratio of controller GB/s per uncore GHz: bytes moved per uncore cycle;
    * ``bytes_factor`` = ratio of useful / controller bytes (the inverse of the ctrl/useful ratios): the
      kernel's byte accounting.

    The split is a description only: it assigns no factor to either mode. The two sockets of one node differ by up
    to 11% in bytes per uncore cycle (:func:`socket_spread_table`), so a chip moves the per-GHz factor as well
    as the clock, and with Quadrant on one node and SNC4 on another neither factor separates mode from node.

    ``snc4`` needs gbs, ctrl_gbs, uncore_ghz and (optionally) ctrl_per_ghz, the median of the per-launch
    values; ``quadrant`` value, ctrl_gbs, uncore_ghz. ``residual`` = measured ratio / product − 1 checks that
    the medians of the three factors reproduce the measured ratio.
    """

    s_g, s_c, s_u = (_num(snc4.get(k)) for k in ("gbs", "ctrl_gbs", "uncore_ghz"))
    q_g, q_c, q_u = (_num(quadrant.get(k)) for k in ("value", "ctrl_gbs", "uncore_ghz"))
    if not all((s_g, s_c, s_u, q_g, q_c, q_u)):
        return None
    s_per = _num(snc4.get("ctrl_per_ghz")) or s_c / (s_u * sockets)
    clock = s_u / q_u
    per_ghz = s_per / (q_c / (q_u * sockets))
    nbytes = (s_g / s_c) / (q_g / q_c)
    product = clock * per_ghz * nbytes
    ratio = s_g / q_g
    return dict(ratio=ratio, clock_factor=clock, per_ghz_factor=per_ghz, bytes_factor=nbytes, product=product,
                residual=ratio / product - 1, snc4_ctrl_over_useful=s_c / s_g, quadrant_ctrl_over_useful=q_c / q_g,
                snc4_per_ghz=s_per, quadrant_per_ghz=q_c / (q_u * sockets))


def _regime(s_clip: float | None, q_clip: float | None) -> str:
    if s_clip is None:
        return "unknown"
    if q_clip is None:
        side = "clipped" if s_clip >= CLIPPED else "unclipped" if s_clip <= UNCLIPPED else "partly clipped"
        return f"SNC4 {side}, Quadrant not recorded"
    if s_clip >= CLIPPED and q_clip >= CLIPPED:
        return "clipped"
    if s_clip <= UNCLIPPED and q_clip <= UNCLIPPED:
        return "unclipped"
    return "partly clipped"


#: The Quadrant campaign whose 56-core reads per socket (one socket at a time and both at once) are the
#: socket-matched references, with its case names: one socket at a time, and both sockets at once.
SOCKET_CAMPAIGN = "flat-bandwidth-search-20261101T112108Z"
SOCKET_CASES = (("one", "s0_split_h56"), ("one", "s1_split_h56"), ("both", "s01_split_h56"))
BANDWIDTH_SEARCH_RAW = Path("data/raw/bandwidth_search")


def quadrant_socket_counters(root: str | Path, campaign: str = SOCKET_CAMPAIGN,
                             cases: Sequence[tuple[str, str]] = SOCKET_CASES) -> dict[tuple[str, int], dict[str, Any]]:
    """Per-socket useful GB/s, controller GB/s, uncore GHz and PCU clipping of the Quadrant 56-core reads.

    ``{(scope, socket): values}``, scope "one" (one socket at a time) or "both" (both sockets at once), each
    value the median over launches of the median over the steady windows (the first window discarded, as in
    :func:`hwbench.bandwidth_search.summarize_record`). Useful GB/s of a socket sums its members' bytes over
    the matched window; controller GB/s is the CAS traffic of that socket's own memory controllers. All
    measured. Empty when the records are absent.
    """

    from hwbench import uncore

    base = Path(root) / BANDWIDTH_SEARCH_RAW / campaign / "records"
    if not base.exists():
        return {}
    out: dict[tuple[str, int], dict[str, Any]] = {}
    for scope, case in cases:
        launches: dict[int, list[dict[str, float]]] = {}
        for path in sorted(base.glob(f"{case}_r*.json")):
            record = json.loads(path.read_text())
            results, members = record.get("results") or [], record["case"]["members"]
            if not record.get("uncore") or not results or any(not r.get("valid") for r in results):
                continue
            n = min(len(r["samples"]) for r in results)
            windows = list(zip(uncore.windows(record["uncore"], results[0]), results[0]["samples"]))[1:n]
            socket_of = [m["socket"] for m in members]
            for k in sorted({x for x in socket_of if x is not None}):
                useful, ctrl, clock, clip = [], [], [], []
                for i in range(1, n):
                    samples = [r["samples"][i] for r in results]
                    duration = (max(x["end_ns"] for x in samples) - min(x["start_ns"] for x in samples)) / 1e9
                    useful.append(sum(x["modeled_bytes"] for x, sk in zip(samples, socket_of) if sk == k) / duration / 1e9)
                for window, sample in windows:
                    fields = uncore.sample_fields(window, sample["elapsed_seconds"], k, k)
                    if fields.get("ctrl_bytes_memory_socket") is not None:
                        ctrl.append(fields["ctrl_bytes_memory_socket"] / sample["elapsed_seconds"] / 1e9)
                    if fields.get(f"uncore_ghz_s{k}") is not None:
                        clock.append(fields[f"uncore_ghz_s{k}"])
                    if fields.get(f"pcu_power_limit_frac_s{k}") is not None:
                        clip.append(fields[f"pcu_power_limit_frac_s{k}"])
                if useful and ctrl and clock:
                    launches.setdefault(k, []).append(dict(value=st.median(useful), ctrl_gbs=st.median(ctrl),
                                                           uncore_ghz=st.median(clock),
                                                           pcu_clip=st.median(clip) if clip else math.nan))
        for k, values in launches.items():
            out[(scope, k)] = {key: st.median(v[key] for v in values) for key in values[0]}
            out[(scope, k)].update(launches=len(values), campaign=campaign, case=case)
    return out


def counter_references(root: str | Path, refs: Mapping[str, tuple[str, str, int]] | None = None,
                       path: str | Path | None = None) -> dict[str, dict[str, Any]]:
    """Quadrant counter values (useful, controller, uncore, clipping, package) for :data:`COUNTER_REFERENCES`.

    Medians over the steady windows (socket-0 package ≤ :data:`STEADY_PKG_W`) of one socket, local HBM, of a
    Quadrant campaign of data/processed/measurements.csv. Empty when the file is absent.
    """

    refs = COUNTER_REFERENCES if refs is None else refs
    path = Path(path) if path is not None else Path(root) / MEASUREMENTS_CSV
    if not refs or not path.exists():
        return {}
    wanted = {c for c, _, _ in refs.values()} | {COUNTER_READ[0]}
    frame = pd.read_csv(path, low_memory=False)
    frame = frame[frame.campaign_id.isin(wanted)]
    out = {}
    for name, key in (*refs.items(), ("_read", COUNTER_READ)):
        campaign, kernel, threads = key
        rows = frame[frame.campaign_id.eq(campaign) & frame.kernel.eq(kernel) & frame.threads.eq(threads)
                     & frame.memory_target.eq("hbm") & frame.locality.eq("local") & frame.socket_scope.eq("single")
                     & frame.ctrl_bandwidth_gbs.notna() & frame.pkg_power_w_s0.le(STEADY_PKG_W)]
        if rows.empty:
            continue
        out[name] = dict(value=rows.bandwidth_gbs.median(), ctrl_gbs=rows.ctrl_bandwidth_gbs.median(),
                         uncore_ghz=rows.uncore_ghz_s0.median(), pcu_clip=rows.pcu_power_limit_frac_s0.median(),
                         pkg_w=rows.pkg_power_w_s0.median(), windows=len(rows), campaign=campaign, kernel=kernel,
                         threads=threads, date=str(rows.timestamp.iloc[0])[:10],
                         launch_method="ssh" if "ustreams" in campaign else "")
    return out


def quadrant_triad_read(root: str | Path, path: str | Path | None = None, threads: int = 56) -> pd.DataFrame:
    """Quadrant campaigns that ran the 56-core HBM read and Triad of hardware.cpp on one socket (local HBM).

    Per campaign the median useful and controller GB/s over its windows (measured), the Triad / read ratio
    and the controller / useful ratio of each kernel (derived). From data/processed/measurements.csv.
    """

    path = Path(path) if path is not None else Path(root) / MEASUREMENTS_CSV
    columns = ["campaign", "date", "read_gbs", "triad_gbs", "triad_over_read", "read_ctrl_over_useful",
               "triad_ctrl_over_useful", "windows"]
    if not path.exists():
        return pd.DataFrame(columns=columns)
    frame = pd.read_csv(path, low_memory=False)
    frame = frame[frame.memory_target.eq("hbm") & frame.threads.eq(threads) & frame.socket_scope.eq("single")
                  & frame.locality.eq("local") & frame.kernel.isin(["read", "triad"])]
    rows = []
    for campaign, group in frame.groupby("campaign_id"):
        kernels = {k: g for k, g in group.groupby("kernel")}
        if set(kernels) != {"read", "triad"}:
            continue
        read, triad = kernels["read"], kernels["triad"]
        ctrl = {k: (g.ctrl_bandwidth_gbs / g.bandwidth_gbs).median() for k, g in kernels.items()}
        rows.append(dict(campaign=campaign, date=str(group.timestamp.iloc[0])[:10],
                         read_gbs=read.bandwidth_gbs.median(), triad_gbs=triad.bandwidth_gbs.median(),
                         triad_over_read=triad.bandwidth_gbs.median() / read.bandwidth_gbs.median(),
                         read_ctrl_over_useful=ctrl["read"], triad_ctrl_over_useful=ctrl["triad"],
                         windows=f"{len(read)} / {len(triad)}"))
    return pd.DataFrame(rows, columns=columns).sort_values("date").reset_index(drop=True)


TRIAD_READ_COLUMNS = ["mode", "source", "date", "read_gbs", "triad_gbs", "triad_over_read", "read_ctrl_over_useful",
                      "triad_ctrl_over_useful", "read_uncore_ghz", "triad_uncore_ghz", "note"]


def triad_read_table(cases: pd.DataFrame, comparison: pd.DataFrame, quadrant_pairs: pd.DataFrame | None = None,
                     counters: Mapping[str, Mapping[str, Any]] | None = None) -> pd.DataFrame:
    """56-core HBM Triad against the 56-core HBM read, SNC4 and Quadrant (GB/s measured, ratios derived).

    Both modes count Triad useful bytes as hardware.cpp does, 24 B per element (two reads and one write, no
    write-allocate); ``*_ctrl_over_useful`` shows whether the controllers carry more (4/3 would mean a full
    write-allocate). The Quadrant rows are the reference pair (two different campaigns), the counter reference
    (steady windows) and every Quadrant campaign that ran both kernels.
    """

    rows = []
    triad = _snc4(cases, name="q3_triad_hbm_k14_d4_spread_random") if cases is not None and len(cases) else pd.DataFrame()
    if len(triad):
        t = triad.iloc[0]
        for read_name, source, note in (
                (f"anchor_{t['block']}_read_hbm_k14_d4_random", f"{t['block']} block", "same block"),
                ("q3_read_hbm_k14_d4_spread_random", "q3b Triad / q3a read", "two blocks, same day")):
            read = _snc4(cases, name=read_name)
            if read.empty:
                continue
            r = read.iloc[0]
            rows.append(dict(mode="snc4", source=source, date="2026-12-13", read_gbs=r.gbs, triad_gbs=t.gbs,
                             triad_over_read=t.gbs / r.gbs, read_ctrl_over_useful=r.ctrl_gbs / r.gbs,
                             triad_ctrl_over_useful=t.ctrl_gbs / t.gbs, read_uncore_ghz=r.uncore_ghz,
                             triad_uncore_ghz=t.uncore_ghz, note=f"{note}; medians of 3 launches"))
    if comparison is not None and len(comparison):
        hit = comparison.set_index("name")
        if {"q3_triad_hbm_k14_d4_spread_random", "q3_read_hbm_k14_d4_spread_random"} <= set(hit.index):
            t, r = hit.loc["q3_triad_hbm_k14_d4_spread_random"], hit.loc["q3_read_hbm_k14_d4_spread_random"]
            if _num(t.quadrant_value) and _num(r.quadrant_value):
                rows.append(dict(mode="quadrant", source=f"reference pair: Triad {t.quadrant_campaign} / read "
                                 f"{r.quadrant_campaign}", date=f"{t.quadrant_date} / {r.quadrant_date}",
                                 read_gbs=r.quadrant_value, triad_gbs=t.quadrant_value,
                                 triad_over_read=t.quadrant_value / r.quadrant_value,
                                 read_ctrl_over_useful=(_num(r.quadrant_ctrl_gbs) or math.nan) / r.quadrant_value,
                                 triad_ctrl_over_useful=math.nan, read_uncore_ghz=r.quadrant_uncore_ghz,
                                 triad_uncore_ghz=t.quadrant_uncore_ghz,
                                 note="two campaigns three weeks apart; the Triad record has no controller counters"))
    if counters and "_read" in counters and "q3_triad_hbm_k14_d4_spread_random" in counters:
        t, r = counters["q3_triad_hbm_k14_d4_spread_random"], counters["_read"]
        rows.append(dict(mode="quadrant", source=f"{t['campaign']} steady windows", date=t["date"], read_gbs=r["value"],
                         triad_gbs=t["value"], triad_over_read=t["value"] / r["value"],
                         read_ctrl_over_useful=r["ctrl_gbs"] / r["value"], triad_ctrl_over_useful=t["ctrl_gbs"] / t["value"],
                         read_uncore_ghz=r["uncore_ghz"], triad_uncore_ghz=t["uncore_ghz"],
                         note=f"the counter reference of the factor split; package ≤ {STEADY_PKG_W:.0f} W"))
    if quadrant_pairs is not None:
        for q in quadrant_pairs.itertuples():
            rows.append(dict(mode="quadrant", source=f"{q.campaign} all windows", date=q.date, read_gbs=q.read_gbs,
                             triad_gbs=q.triad_gbs, triad_over_read=q.triad_over_read,
                             read_ctrl_over_useful=q.read_ctrl_over_useful, triad_ctrl_over_useful=q.triad_ctrl_over_useful,
                             read_uncore_ghz=math.nan, triad_uncore_ghz=math.nan,
                             note=f"same campaign; windows read / Triad {q.windows}"))
    return pd.DataFrame(rows, columns=TRIAD_READ_COLUMNS)


def compare_verdict(ratio: float | None, bound: float, launches: Any = MINIMUM_LAUNCHES,
                    threshold: float = THRESHOLD) -> str:
    """The cross-mode rule: a difference is real only beyond the threshold and beyond every confound."""

    if ratio is None or not math.isfinite(ratio):
        return VERDICT_NO_REFERENCE
    if (_num(launches) or 0) < MINIMUM_LAUNCHES:
        return VERDICT_FEW
    if abs(ratio - 1) < threshold:
        return VERDICT_SAME
    if abs(ratio - 1) <= bound:
        return VERDICT_CONFOUNDED
    return "SNC4 higher" if ratio > 1 else "SNC4 lower"


def _reference_row(reference: pd.DataFrame, name: str, same_as: Any = None) -> Mapping[str, Any] | None:
    if reference is None or reference.empty:
        return None
    for key in (name, same_as):
        if key:
            hit = reference[reference.snc4_case.eq(key)]
            if len(hit):
                return hit.iloc[0].to_dict()
    return None


COMPARISON_COLUMNS = [
    "name", "question", "block", "kind", "tier", "mem_role", "total_cores", "metric", "snc4_value", "snc4_low",
    "snc4_high", "launches", "snc4_pcu_clip", "snc4_uncore_ghz", "snc4_pkg_w", "quadrant_value", "quadrant_min",
    "quadrant_max", "quadrant_launches", "quadrant_uncore_ghz", "quadrant_pkg_w", "quadrant_pcu_clip",
    "ratio", "match_quality", "quadrant_campaign", "quadrant_date", "launch_method", "confounds", "confound_bound",
    "verdict", "same_as", "snc4_ctrl_gbs", "quadrant_ctrl_gbs", "quadrant_total_cores", "per_core_ratio", "regime",
    "node_confound", "decomposition_reference", "decomposition_ratio", "clock_factor", "per_ghz_factor",
    "bytes_factor", "factor_product", "residual",
    "decomposition_quadrant_value", "decomposition_quadrant_uncore", "uncore_diff_ghz", "mechanism", "evidence"]
DECOMPOSITION_KEYS = {"ratio": "decomposition_ratio", "clock_factor": "clock_factor", "per_ghz_factor": "per_ghz_factor",
                      "bytes_factor": "bytes_factor", "product": "factor_product", "residual": "residual"}


def reference_comparison(cases: pd.DataFrame, reference: pd.DataFrame,
                         counters: Mapping[str, Mapping[str, Any]] | None = None) -> pd.DataFrame:
    """Each SNC4 case of a result block next to its Quadrant reference value.

    ``ratio`` is SNC4 / Quadrant (derived); for latency a ratio below 1 is SNC4 faster. Every case carries the
    unbounded different-node confound (:data:`NODE_CONFOUND`), so no difference beyond 5% reads plain "SNC4
    higher". ``verdict``: within 5% "no difference"; "can't separate mode from node" when another confound
    explains the difference (``confound_bound``, estimated; ``inf`` for a different CPU layout or kernel) or
    otherwise "SNC4 higher (× r); can't separate mode from node". A reference with fewer than 3 launches
    (``n_launches``) gives "reference has n launch(es); can't separate mode from node", its ratio kept. Where
    counters exist on both sides the
    ratio is described by :func:`decompose_ratio` (clock × per GHz × bytes), a description that
    assigns no factor to either mode.
    ``counters`` (from :func:`counter_references`) supply Quadrant counters for a case whose reference has
    none; ``decomposition_reference`` names the campaign the factors come from. Unclipped cases are also
    compared per core (``per_core_ratio``). A case without a matching Quadrant run says "no reference".
    """

    if cases is None or cases.empty:
        return pd.DataFrame(columns=COMPARISON_COLUMNS)
    rows = []
    for _, case in cases[cases["mode"].eq("snc4")].iterrows():
        latency = case.get("result") == "latency_ns"
        value = case.get("latency_ns") if latency else case.get("gbs")
        low = case.get("latency_low") if latency else case.get("low")
        high = case.get("latency_high") if latency else case.get("high")
        ref = _reference_row(reference, case["name"], case.get("same_as"))
        row = dict(name=case["name"], question=case.get("question"), block=case.get("block"), kind=case.get("kind"),
                   tier=case.get("tier"), mem_role=case.get("mem_role"), total_cores=case.get("total_cores"),
                   metric="latency_ns" if latency else "useful_gbs", snc4_value=value, snc4_low=low, snc4_high=high,
                   launches=case.get("launches"), snc4_pcu_clip=case.get("pcu_clip"),
                   same_as=case.get("same_as") if _present(case.get("same_as")) else None,
                   snc4_uncore_ghz=case.get("uncore_ghz"), snc4_pkg_w=case.get("pkg_w"))
        q_value = _num(ref.get("quadrant_value")) if ref and ref.get("match_quality") != "none" else None
        if ref is None or q_value is None:
            row.update(match_quality=(ref or {}).get("match_quality") or "none", ratio=math.nan,
                       confounds=(ref or {}).get("needed_quadrant_run") or "no Quadrant run of this case",
                       confound_bound=math.nan, verdict=VERDICT_NO_REFERENCE)
        else:
            confounds, bound = reference_confounds(ref, case)
            ratio = float(value) / q_value if _present(value) and q_value else math.nan
            clip = _num(ref.get("quadrant_pcu_power_clip_pct"))
            cores_match = re.search(r"core count: SNC4 (\d+) vs Quadrant (\d+)", str(ref.get("protocol_differences") or ""))
            s_cores = _num(case.get("total_cores"))
            q_cores = float(cores_match.group(2)) if cores_match else s_cores
            per_core = (ratio * q_cores / s_cores) if s_cores and q_cores and not latency else math.nan
            counter = None
            if not latency and _num(ref.get("quadrant_controller_gbs")) and _num(ref.get("quadrant_uncore_ghz")):
                counter = dict(value=q_value, ctrl_gbs=_num(ref.get("quadrant_controller_gbs")),
                               uncore_ghz=_num(ref.get("quadrant_uncore_ghz")),
                               pcu_clip=None if clip is None else clip / 100, campaign=ref.get("quadrant_campaign"))
            elif not latency and counters:
                counter = counters.get(case["name"]) or (counters.get(case.get("same_as")) if _present(case.get("same_as")) else None)
            sockets = len(str(case.get("sockets") or "0").split(","))
            parts = decompose_ratio(case, counter, sockets) if counter else None
            regime = _regime(_num(case.get("pcu_clip")), _num((counter or {}).get("pcu_clip"))
                             if counter else (None if clip is None else clip / 100))
            row.update(snc4_ctrl_gbs=case.get("ctrl_gbs"), quadrant_ctrl_gbs=(counter or {}).get("ctrl_gbs"),
                       quadrant_total_cores=q_cores, per_core_ratio=per_core, regime=regime,
                       node_confound="unbounded", decomposition_reference=(counter or {}).get("campaign"),
                       decomposition_quadrant_value=(counter or {}).get("value"),
                       decomposition_quadrant_uncore=(counter or {}).get("uncore_ghz"),
                       uncore_diff_ghz=(_num(case.get("uncore_ghz")) - _num((counter or {}).get("uncore_ghz")))
                       if _num(case.get("uncore_ghz")) and _num((counter or {}).get("uncore_ghz")) else math.nan,
                       **({DECOMPOSITION_KEYS[k]: v for k, v in parts.items() if k in DECOMPOSITION_KEYS} if parts else {}))
            row.update(quadrant_value=q_value, quadrant_min=_num(ref.get("quadrant_min")),
                       quadrant_max=_num(ref.get("quadrant_max")), quadrant_launches=_num(ref.get("n_launches")),
                       quadrant_uncore_ghz=_num(ref.get("quadrant_uncore_ghz")),
                       quadrant_pkg_w=_num(ref.get("quadrant_package_w")),
                       quadrant_pcu_clip=None if clip is None else clip / 100, ratio=ratio,
                       match_quality=ref.get("match_quality"), quadrant_campaign=ref.get("quadrant_campaign"),
                       quadrant_date=ref.get("date"), launch_method=ref.get("launch_method"),
                       confounds="; ".join(confounds), confound_bound=bound,
                       verdict=_node_verdict(ratio, bound, case.get("launches"), regime, latency, per_core,
                                             spread=_num(ref.get("cross_campaign_spread_pct"))))
            q_launches = _num(ref.get("n_launches"))
            if q_launches is not None and q_launches < MINIMUM_LAUNCHES and row["verdict"] != VERDICT_FEW:
                # A comparison needs three launches on each side; the reference's ratio stays shown.
                row["verdict"] = few_reference_verdict(q_launches)
        rows.append(row)
    frame = pd.DataFrame(rows)
    for column in COMPARISON_COLUMNS:
        if column not in frame:
            frame[column] = None
    frame["mechanism"] = mechanisms(frame, cases)
    order = {q: i for i, q in enumerate(["anchor", "Q1", "Q2", "Q3", "Q4", "Q5", "Q6", "Q7", "Q8", "Q9"])}
    frame["_o"] = frame.question.map(order).fillna(99)
    return frame.sort_values(["_o", "name"]).drop(columns="_o")[COMPARISON_COLUMNS].reset_index(drop=True)


#: The engine study's cross-socket HBM rate (TinyLlama.c on the same SNC4 node, decode-derived, modelled).
ENGINE_CROSS_SOCKET = ("the engine study's decode-derived cross-socket HBM 34–40 GB/s "
                       "(TinyLlama.c-snc4 docs/research/snc4-design.md, modelled from tok/s) agrees")
#: A one-domain DDR rate this far below Quadrant, with the domain's channels saturated, is the channel count.
DDR_CHANNEL_GAP = 0.25
#: The idle dependent-load latency of local memory per tier, the latency side of the Little's-law mechanism.
LATENCY_CASES = {"hbm": "q6_latency_local_hbm_n00", "ddr": "q6_latency_local_ddr_n00"}
LATENCY_CASE = LATENCY_CASES["hbm"]


def mechanisms(comparison: pd.DataFrame, cases: pd.DataFrame | None = None) -> list[str]:
    """A candidate mechanism (estimated) for a cross-mode difference beyond 5% where one exists, else "".

    The verdict does not change: a case without counters stays "can't separate mode from node". The
    mechanisms name the structural difference between the two modes that would produce the measured ratio:

    * cross-socket HBM read: SNC4 binds one remote HBM node (one stack), Quadrant the remote socket's one
      node hashed over its 4 stacks; UPI routing per SNC domain is a candidate;
    * unclipped local HBM reads on few cores per domain: the lower SNC4 local latency (Q6, idle) raises the
      rate at a fixed number of lines in flight per core (Little's law); the ratio it predicts is given;
    * one-domain DDR read: SNC4 reads its domain's 2 DDR channels, Quadrant hashes over the socket's 8;
    * DDR latency with streaming neighbours: in SNC4 the neighbours stream into the same 2 channels.
    """

    if comparison is None or comparison.empty:
        return []
    latencies = {}
    for tier, name in LATENCY_CASES.items():
        row = comparison[comparison.name.eq(name)]
        if len(row) and _num(row.iloc[0].quadrant_value) and _num(row.iloc[0].snc4_value):
            latencies[tier] = (name, float(row.iloc[0].snc4_value), float(row.iloc[0].quadrant_value))
    channels, saturation = {}, {}
    if cases is not None and len(cases):
        snc4 = cases[cases["mode"].eq("snc4")]
        for _, case in snc4.iterrows():
            channels[case["name"]] = case.get("domains_active")
        one = snc4[snc4.tier.eq("ddr") & snc4.domains_active.eq(1) & snc4.result.eq("gbs")]
        saturation = one.groupby("kind").gbs.max().to_dict() if len(one) else {}
    out = []
    for r in comparison.itertuples():
        ratio = _num(r.ratio)
        text = ""
        if ratio is None or abs(ratio - 1) < THRESHOLD:
            out.append(text)
            continue
        clip = _num(r.snc4_pcu_clip)
        unclipped = clip is not None and clip <= UNCLIPPED
        if r.metric == "useful_gbs" and r.mem_role == "remote_hbm" and ratio < 1:
            text = (f"estimated: one remote HBM node (one stack) against the remote socket's node hashed over its "
                    f"4 stacks, SNC4 {r.snc4_value:.1f} against Quadrant {r.quadrant_value:.1f} GB/s "
                    f"({ratio:.2f} ×); candidate: UPI routing per SNC domain; {ENGINE_CROSS_SOCKET}")
        elif (r.metric == "useful_gbs" and r.mem_role == f"local_{r.tier}" and unclipped and ratio > 1
              and r.tier in latencies):
            name, s_lat, q_lat = latencies[r.tier]
            text = (f"estimated: lower local {str(r.tier).upper()} latency, idle {s_lat:.0f} ns against Quadrant "
                    f"{q_lat:.1f} ns ({name}, Quadrant / SNC4 {q_lat / s_lat:.2f}); at a fixed number of lines in "
                    f"flight per core Little's law gives {q_lat / s_lat:.2f} × the rate, measured {ratio:.2f} ×")
        elif (r.metric == "useful_gbs" and r.tier == "ddr" and str(r.mem_role).startswith("local")
              and ratio < 1 - DDR_CHANNEL_GAP and channels.get(r.name) == 1
              and _num(saturation.get(r.kind)) and r.snc4_value >= 0.9 * saturation[r.kind]):
            text = (f"estimated: one domain reads its own 2 of the socket's 8 DDR channels (they saturate near 68 GB/s, "
                    f"Q1), while Quadrant hashes the same {r.total_cores:.0f} cores' lines over all 8; SNC4 "
                    f"{r.snc4_value:.1f} against Quadrant {r.quadrant_value:.1f} GB/s ({ratio:.2f} ×)")
        elif r.metric == "latency_ns" and r.tier == "ddr" and ratio > 1 and "n00" not in r.name:
            text = ("estimated: the streaming neighbours read the same domain's 2 DDR channels in SNC4 and the "
                    "socket's 8 in Quadrant, so the dependent loads wait behind them")
        out.append(text)
    return out


def _node_verdict(ratio: float, bound: float, launches: Any, regime: str | None = None,
                  latency: bool = False, per_core: float | None = None, spread: float | None = None) -> str:
    """:func:`compare_verdict` with the different-node confound: beyond 5% and every bounded confound a GB/s
    difference keeps its direction and size. Clipped on both sides: "SNC4 higher (× r, beyond the 9.7% Quadrant
    campaign spread); can't separate mode from node" (or "bounded confounds" when the bound is not the campaign
    spread, ``spread`` in percent); otherwise with the per-core ratio. A latency difference reads "can't
    separate mode from node"."""

    verdict = compare_verdict(ratio, bound, launches)
    if verdict not in ("SNC4 higher", "SNC4 lower"):
        return verdict
    if latency:
        return VERDICT_CONFOUNDED
    if regime == "clipped":
        what = ("Quadrant campaign spread" if spread is not None and abs(spread / 100 - bound) < 1e-9
                else "bounded confounds")
        return f"{verdict} (× {ratio:.3f}, beyond the {bound:.1%} {what}); {VERDICT_CONFOUNDED}"
    core = f"; per core {per_core:.3f} ×" if per_core is not None and per_core == per_core else ""
    return f"{verdict} (× {ratio:.3f}{core}); {VERDICT_CONFOUNDED}"


#: Same-node evidence cited from the engine study (not measured here): TinyLlama.c on hbm13 before and after
#: its change from Quadrant to SNC4, 8B HBM decode on one socket with domain ranks.
SAME_NODE_DECODE = ("TinyLlama.c on hbm13 itself, Quadrant then SNC4: 8B HBM decode 1.175 × with domain ranks "
                    "(~/University/TinyLlama.c-snc4/docs/results/snc4-quadrant.md, cited)")
#: The one-domain unclipped reads compared across nodes for evidence (a).
DOMAIN_READS = ("q1_read_hbm_k14_d1_random", "q3_read_hbm_k14_d1_spread_random")


def node_evidence(comparison: pd.DataFrame, spread: pd.DataFrame) -> pd.Series:
    """``evidence`` (estimated) for the clipped cross-mode GB/s cases beyond the bounded confounds: what bounds a
    chip's share of the difference, though nothing separates it formally. Empty elsewhere.

    (a) unclipped one-domain reads agree across the nodes; (b) clipped useful GB/s differs between the sockets of
    one node far less than the case's difference; (c) both sockets of hbm13 move more bytes per uncore cycle than
    either socket of hbm14 (socket-matched); (d) the same-node decode study.
    """

    out = pd.Series([None] * len(comparison), index=comparison.index, dtype=object)
    if comparison is None or comparison.empty:
        return out
    parts_a, parts_b, parts_c, worst = None, None, None, None
    domain = comparison[comparison.name.isin(DOMAIN_READS) & comparison.ratio.notna()]
    if len(domain):
        q14 = float(domain.quadrant_value.iloc[0])
        ratios = list(domain.ratio.astype(float))
        if spread is not None and len(spread):
            s1 = spread[spread.regime.eq("unclipped") & spread.scope.str.contains("one domain")]
            ratios += list(s1.s1_gbs.astype(float) / q14)
        parts_a = (f"(a) unclipped one-domain reads agree across the nodes: SNC4 ÷ Quadrant 14 cores "
                   f"{min(ratios):.3f}–{max(ratios):.3f} (q1/q3 k14 d1 and gtile's socket-1 domains), so the chips are "
                   "alike when not power-bound")
    if spread is not None and len(spread):
        clipped = spread[spread.regime.eq("clipped")]
        if len(clipped):
            worst = (clipped.gbs_ratio - 1).abs().max()
            parts_b = (f"(b) clipped useful GB/s differs between the sockets of one node by ≤ {worst:.1%} on both "
                       "nodes (socket_spread)")
        reads = clipped[clipped.kernel.eq("read")]
        q, s = reads[reads.node.eq("cresco8-hbm14")], reads[reads.node.eq("cresco8-hbm13")]
        matched = []
        for scope in ("one socket at a time", "both sockets at once"):
            a, b = q[q.scope.str.contains(scope)], s[s.scope.str.contains(scope)]
            if len(a) and len(b):
                matched += [float(b[f"s{k}_ctrl_per_ghz"].iloc[0]) / float(a[f"s{k}_ctrl_per_ghz"].iloc[0]) for k in (0, 1)]
        if matched:
            parts_c = (f"(c) both sockets of hbm13 move more bytes per uncore cycle than the same socket of hbm14 "
                       f"({min(matched):.2f}–{max(matched):.2f} ×, socket-matched)")
    for i, r in comparison.iterrows():
        if r.get("metric") != "useful_gbs" or r.get("regime") != "clipped":
            continue
        if not (is_higher(r.get("verdict")) or is_lower(r.get("verdict"))):
            continue
        items = [parts_a]
        if parts_b:
            gap = abs(float(r.ratio) - 1)
            items.append(parts_b + f", {gap / worst:.0f} × smaller than this case's {gap:.0%}" if worst else parts_b)
        items += [parts_c, f"(d) {SAME_NODE_DECODE}"]
        out[i] = "; ".join(x for x in items if x) + ". Indications, not a separation."
    return out


def is_higher(verdict: Any) -> bool:
    return str(verdict).startswith("SNC4 higher")


def is_lower(verdict: Any) -> bool:
    return str(verdict).startswith("SNC4 lower")


REFERENCE_JOIN = {"quadrant_value": "quadrant_ref", "quadrant_min": "quadrant_ref_min",
                  "quadrant_max": "quadrant_ref_max", "ratio": "ratio_to_ref", "match_quality": "ref_quality",
                  "verdict": "ref_verdict", "confound_bound": "ref_confound_bound"}


def with_reference(frame: pd.DataFrame, comparison: pd.DataFrame, on: str = "name") -> pd.DataFrame:
    """``frame`` with the Quadrant reference of each SNC4 case (``quadrant_ref``, ``ratio_to_ref``, verdict)."""

    if frame is None or frame.empty:
        return frame
    if comparison is None or comparison.empty:
        out = frame.copy()
        for column in REFERENCE_JOIN.values():
            out[column] = None
        return out
    right = comparison[["name", *REFERENCE_JOIN]].rename(columns={"name": on, **REFERENCE_JOIN})
    return frame.merge(right, on=on, how="left")


# --------------------------------------------------------------------------- node state, audit, drift
def _grep(text: str, pattern: str) -> str | None:
    match = re.search(pattern, text, re.M)
    return match.group(1).strip() if match else None


def node_state(base: Path) -> dict[str, Any]:
    """The node-state readback of one fetched campaign (``system/node_state_start``), measured.

    Idle package W and the uncore clock at rest come from the start snapshot's perf counters
    (``perf_idle.csv``: energy and CHA clock ticks over the counter's enabled time).
    """

    state = base / "system" / "node_state_start"
    out: dict[str, Any] = dict(campaign=base.name)
    meta = base / "campaign.json"
    if meta.exists():
        metadata = json.loads(meta.read_text())
        out.update(block=metadata.get("block"), node=metadata.get("node"),
                   date=str(metadata.get("started_utc") or "")[:16].replace("T", " "),
                   launch_method=metadata.get("launch_method"))
    node_txt = (state / "node_state.txt").read_text(errors="replace") if (state / "node_state.txt").exists() else ""
    tm_txt = (state / "two_modes_state.txt").read_text(errors="replace") if (state / "two_modes_state.txt").exists() else ""
    text = node_txt + "\n" + tm_txt
    distinct = _grep(text, r"distinct \(driver governor min max\) over all cpus:\s*\n\s*\d+\s+(\S+ \S+)")
    out["cpufreq"] = (distinct or _grep(text, r"scaling_driver: (\S+)") or "none recorded")
    out["microcode"] = _grep(text, r"microcode\s*: (\S+)")
    out["bios"] = _grep(text, r"bios_version: (\S+)")
    pl1 = _grep(text, r"PKG Limit #1: (.*)")
    pl2 = _grep(text, r"PKG Limit #2: (.*)")
    locked = "locked" if re.search(r"MSR_PKG_POWER_LIMIT: \S+ \(locked\)", text) else "not locked"
    out["pl1_pl2"] = f"PL1 {pl1}; PL2 {pl2}; {locked}" if pl1 else "not recorded"
    out["thp"] = _grep(text, r"transparent_hugepage/enabled: (.*)")
    out["zone_reclaim_mode"] = _grep(text, r"zone_reclaim_mode: (\S+)")
    out["numa_balancing"] = _grep(text, r"numa_balancing: (\S+)")
    idle = state / "perf_idle.csv"
    if idle.exists():
        energy, ticks = {}, {}
        for line in idle.read_text().splitlines():
            parts = line.split(",")
            if len(parts) < 6 or not parts[2].replace(".", "", 1).isdigit():
                continue
            socket, value, event, enabled_s = parts[0], float(parts[2]), parts[4], float(parts[5]) / 1e9
            if enabled_s <= 0:
                continue
            if event == "power/energy-pkg/":
                energy[socket] = value / enabled_s
            elif event == "cha_clockticks":
                ticks[socket] = value / enabled_s / 1e9
        out["idle_pkg_w"] = " / ".join(f"{energy[s]:.0f}" for s in sorted(energy)) if energy else None
        out["uncore_ghz_at_rest"] = " / ".join(f"{ticks[s]:.2f}" for s in sorted(ticks)) if ticks else None
    return out


def node_state_table(raw: str | Path, campaigns: Sequence[str]) -> pd.DataFrame:
    """One row per listed SNC4 campaign: its node-state readback (measured; "not recorded" where absent)."""

    rows = [node_state(Path(raw) / c) for c in campaigns if (Path(raw) / c / "system").is_dir()]
    columns = ["campaign", "block", "node", "date", "launch_method", "cpufreq", "idle_pkg_w", "uncore_ghz_at_rest",
               "pl1_pl2", "microcode", "bios", "thp", "zone_reclaim_mode", "numa_balancing"]
    frame = pd.DataFrame(rows)
    for column in columns:
        if column not in frame:
            frame[column] = None
    return frame[columns].fillna("not recorded")


def audit_by_block(audit: pd.DataFrame) -> pd.DataFrame:
    """Accepted, rejected and not-run records per mode, campaign and block, with the distinct reasons."""

    columns = ["mode", "campaign", "block", "records", "accepted", "rejected", "not_run", "reasons"]
    if audit is None or audit.empty:
        return pd.DataFrame(columns=columns)
    rows = []
    for (mode, campaign, block), group in audit.groupby(["mode", "campaign", "block"], dropna=False, sort=False):
        bad = group[~group.accepted.astype(bool)]
        not_run = bad.reason.str.startswith("not run").sum() + bad.reason.eq("campaign incomplete").sum()
        rows.append(dict(mode=mode, campaign=campaign, block=block, records=int(group.record.ne("").sum()),
                         accepted=int(group.accepted.astype(bool).sum()), rejected=int(len(bad) - not_run),
                         not_run=int(not_run), reasons="; ".join(sorted(set(bad.reason))) or ""))
    return pd.DataFrame(rows, columns=columns)


def block_drift(runs: pd.DataFrame, threshold: float = THRESHOLD) -> pd.DataFrame:
    """The drift anchor of every campaign (check blocks included), by start order.

    ``gbs`` is the median of the anchor's launch medians in that campaign, ``low``-``high`` the envelope;
    ``ratio`` is that over the median anchor of the mode (derived) and ``ratio_previous`` over the campaign
    before it. ``drift`` is True beyond the 5% threshold: the block is reported, never dropped or rerun.
    """

    columns = ["mode", "campaign", "block", "name", "launches", "gbs", "low", "high", "pkg_w", "pcu_clip",
               "uncore_ghz", "ratio", "ratio_previous", "drift"]
    if runs is None or runs.empty:
        return pd.DataFrame(columns=columns)
    anchors = runs[runs.question.eq(ANCHOR_QUESTION) & runs.gbs.notna()]
    if anchors.empty:
        return pd.DataFrame(columns=columns)
    rows = []
    for (mode, campaign), group in anchors.groupby(["mode", "campaign"], sort=False):
        rows.append(dict(mode=mode, campaign=campaign, block=group.block.iloc[0], name=group.name.iloc[0],
                         launches=len(group), gbs=_median(group.gbs), low=float(group.low.min()),
                         high=float(group.high.max()), pkg_w=_median(group.get("pkg_w", [])),
                         pcu_clip=_median(group.get("pcu_clip", [])), uncore_ghz=_median(group.get("uncore_ghz", []))))
    frame = pd.DataFrame(rows)
    frame["_t"] = frame.campaign.str.extract(r"(\d{8}T\d{6}Z)", expand=False).fillna(frame.campaign)
    frame = frame.sort_values(["mode", "_t"]).drop(columns="_t").reset_index(drop=True)
    frame["ratio"] = frame.gbs / frame.groupby("mode").gbs.transform("median")
    frame["ratio_previous"] = frame.gbs / frame.groupby("mode").gbs.shift(1)
    frame["drift"] = (frame.ratio - 1).abs() > threshold
    return frame[columns]


def check_campaigns(raw: str | Path, manifest: Mapping[str, Any], blocks: Sequence[str] = CHECK_BLOCKS) -> dict[str, Any]:
    """A manifest of the check-block campaigns on disk that ``manifest`` does not list (audit and drift only)."""

    raw = Path(raw)
    listed = {c for ids in (manifest.get("campaigns") or {}).values() for c in ids or []}
    out: dict[str, list[str]] = {mode: [] for mode in MODES}
    for path in sorted(raw.glob("*/campaign.json")):
        base = path.parent
        if base.name in listed:
            continue
        metadata = json.loads(path.read_text())
        if metadata.get("block") not in blocks or metadata.get("synthetic"):
            continue
        mode = (_topology(base).get("numa_mode") if (base / "topology.json").exists() else None)
        if mode in out:
            out[mode].append(base.name)
    return dict(campaigns=out)


# --------------------------------------------------------------------------- SNC4 question tables
CASE_VIEW = ["name", "question", "block", "kind", "tier", "mem_role", "policy", "thp", "layout", "domains_active",
             "cores_per_domain", "total_cores", "gbs", "low", "high", "launches", "gbs_per_core"]


def _snc4(cases: pd.DataFrame, **attrs: Any) -> pd.DataFrame:
    if cases is None or cases.empty:
        return pd.DataFrame()
    return select(cases, "snc4", **attrs)


def _view(frame: pd.DataFrame, columns: Sequence[str]) -> pd.DataFrame:
    return frame[[c for c in columns if c in frame]].reset_index(drop=True)


def snc4_q1_table(cases: pd.DataFrame, comparison: pd.DataFrame) -> pd.DataFrame:
    """Q1: 1-14 cores on s0d0 and 56 cores, read/Triad/Copy, local HBM and DDR; with the Quadrant reference."""

    q1 = _snc4(cases, question="Q1")
    if q1.empty:
        return pd.DataFrame()
    q1 = _sorted(q1, ["kind", "tier", "domains_active", "total_cores"])
    return with_reference(_view(q1, CASE_VIEW), comparison)


def snc4_q2_table(cases: pd.DataFrame, comparison: pd.DataFrame) -> pd.DataFrame:
    """Q2: 1-4 domains at 14 cores; per-domain rate over one domain alone; with the reference."""

    q2 = q2_table(cases)
    q2 = q2[q2["mode"].eq("snc4")] if len(q2) else q2
    return with_reference(q2.drop(columns=["socket_over_quadrant56"]).reset_index(drop=True), comparison) if len(q2) else pd.DataFrame()


Q3_VIEW = ["name", "kind", "tier", "layout", "domains_active", "cores_per_domain", "total_cores", "gbs", "low", "high",
           "launches", "pkg_w", "pcu_clip", "uncore_ghz", "bzy_mhz", "ctrl_gbs", "ctrl_per_ghz",
           "pj_per_useful_byte", "energy_scope", "pj_per_useful_byte_node", "pkg_temp_c", "same_as"]


def snc4_q3_table(cases: pd.DataFrame, comparison: pd.DataFrame) -> pd.DataFrame:
    """Q3: every SNC4 operating point with its telemetry, both pJ scopes, and the Quadrant reference.

    ``pj_per_useful_byte`` is socket 0's package energy per useful byte (the streaming socket, P3c's scope);
    ``pj_per_useful_byte_node`` both packages'. The reference columns carry the Quadrant run's package W,
    clipping and uncore clock where it recorded them.
    """

    q3 = _snc4(cases, question="Q3")
    if q3.empty:
        return pd.DataFrame()
    view = _view(_sorted(q3, ["kind", "tier", "layout", "domains_active", "total_cores"]), Q3_VIEW)
    out = with_reference(view, comparison)
    extra = comparison[["name", "quadrant_pkg_w", "quadrant_pcu_clip", "quadrant_uncore_ghz"]] if len(comparison) else None
    return out.merge(extra, on="name", how="left") if extra is not None else out


def snc4_table(cases: pd.DataFrame, comparison: pd.DataFrame, question: str,
               columns: Sequence[str] = CASE_VIEW, order: Sequence[str] = _ORDER) -> pd.DataFrame:
    """The SNC4 cases of one question with the reference (generic)."""

    frame = _snc4(cases, question=question)
    if frame.empty:
        return pd.DataFrame()
    return with_reference(_view(_sorted(frame, order), columns), comparison)


def _local_domain(cases: pd.DataFrame, socket: int, index: int, tier: str = "hbm") -> pd.Series | None:
    """The 14-core local read of one domain, from whichever block measured it (prefer three-launch cases)."""

    rows = _snc4(cases, kind="read", mem_role=f"local_{tier}", total_cores=14, domains_active=1,
                 domain_set=f"s{socket}.{index}", pattern="random", policy="membind")
    if rows.empty:
        return None
    rows = rows[~rows.question.eq(ANCHOR_QUESTION)]
    order = {q: i for i, q in enumerate(["Q1", "Q3", "Q2", "Q4", "Q1b", "Q8"])}
    rows = rows.assign(_r=~rows.rankable.astype(bool), _a=rows.same_as.notna(), _o=rows.question.map(order).fillna(9))
    return rows.sort_values(["_r", "_a", "_o"]).iloc[0] if len(rows) else None


def q1b_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q1b: every domain's 14-core local HBM read (socket 1 from ``gtile``) against s0d0's (G1)."""

    base = _local_domain(cases, 0, 0)
    rows = []
    for socket in (0, 1):
        for index in range(4):
            row = _local_domain(cases, socket, index)
            if row is None:
                continue
            rows.append(dict(domain=f"s{socket}d{index}", name=row["name"], question=row["question"], gbs=row["gbs"],
                             low=row["low"], high=row["high"], launches=row["launches"],
                             ratio=row["gbs"] / base["gbs"] if base is not None else math.nan,
                             within_5pct=bool(abs(row["gbs"] / base["gbs"] - 1) <= THRESHOLD) if base is not None else None))
    frame = pd.DataFrame(rows)
    if frame.empty or not frame.domain.str.startswith("s1").any():
        return pd.DataFrame()
    return frame


SOCKET_SPREAD_COLUMNS = [
    "node", "mode", "kernel", "scope", "regime", "s0_case", "s1_case", "s0_gbs", "s1_gbs", "gbs_ratio",
    "s0_uncore_ghz", "s1_uncore_ghz", "uncore_ratio", "s0_ctrl_per_ghz", "s1_ctrl_per_ghz", "per_ghz_ratio",
    "s0_pcu_clip", "s1_pcu_clip"]
#: The SNC4 (hbm13) pairs of the chip spread: (kernel, scope, socket-0 case, socket-1 case); "·half" takes the
#: socket's half of the two-socket case.
SNC4_SOCKET_PAIRS = (
    ("read", "56 cores, one socket at a time (block q2q5)", "anchor_q2q5_read_hbm_k14_d4_random", "q5_read_hbm_k14_s1_random"),
    ("read", "56 cores per socket, both sockets at once", "q5_read_hbm_k14_d8_random·half", "q5_read_hbm_k14_d8_random·half"),
    ("triad", "56 cores, one socket at a time (s0 block q3b, s1 block q2q5)", "q3_triad_hbm_k14_d4_spread_random",
     "q5_triad_hbm_k14_s1_random"),
    ("triad", "56 cores per socket, both sockets at once", "q5_triad_hbm_k14_d8_random·half", "q5_triad_hbm_k14_d8_random·half"),
)


def _socket_side(cases: pd.DataFrame, name: str, k: int) -> dict[str, Any] | None:
    """Useful GB/s, uncore GHz, controller GB/s and clipping of socket ``k`` in an SNC4 case (its half when
    ``name`` ends in "·half")."""

    half = name.endswith("·half")
    hit = cases[cases.name.eq(name.removesuffix("·half")) & cases["mode"].eq("snc4")]
    if hit.empty:
        return None
    row = hit.iloc[0]
    if half:
        socket_gbs = row.get("socket_gbs") or {}
        useful = _num(socket_gbs.get(f"s{k}")) if isinstance(socket_gbs, Mapping) else None
    else:
        useful = _num(row.get("gbs"))
    clock = _num(row.get(f"uncore_ghz_s{k}")) or (None if half else _num(row.get("uncore_ghz")))
    ctrl = _num(row.get(f"ctrl_gbs_s{k}")) or (None if half else _num(row.get("ctrl_gbs")))
    clip = _num(row.get(f"pcu_clip_s{k}"))
    clip = clip if clip is not None else (None if half else _num(row.get("pcu_clip")))
    return dict(case=row["name"] + (f" (socket {k})" if half else ""), gbs=useful, uncore_ghz=clock, ctrl_gbs=ctrl,
                pcu_clip=clip)


def socket_spread_table(cases: pd.DataFrame, quadrant_sockets: Mapping[tuple[str, int], Mapping[str, Any]] | None = None,
                        q1b: pd.DataFrame | None = None) -> pd.DataFrame:
    """The chip spread: the two sockets of one node under the same protocol (all measured; ratios derived).

    Per node and kernel where both sockets were measured: useful GB/s, uncore GHz and controller GB/s per uncore
    GHz of each socket (ratio of the medians), and socket 1 ÷ socket 0. hbm14 (Quadrant) from the reference
    campaign's 56-core reads (:func:`quadrant_socket_counters`), one socket at a time and both at once; hbm13
    (SNC4) from block q2q5 (and q3b's socket-0 Triad), one socket at a time and both at once; and the unclipped
    one-domain reads of every domain (Q1b, socket 1 from ``gtile``), useful GB/s only. The measured bound on what
    a chip can change: about 3% in clipped useful GB/s on both nodes, up to 11% in per GHz on hbm13.
    """

    rows = []

    def add(node, mode, kernel, scope, s0, s1):
        if not s0 or not s1 or not s0.get("gbs") or not s1.get("gbs"):
            return
        per = [x["ctrl_gbs"] / x["uncore_ghz"] if x.get("ctrl_gbs") and x.get("uncore_ghz") else math.nan for x in (s0, s1)]
        clips = [_num(x.get("pcu_clip")) for x in (s0, s1)]
        regime = ("clipped" if all(c is not None and c >= CLIPPED for c in clips) else
                  "unclipped" if all(c is not None and c <= UNCLIPPED for c in clips) else "partly clipped")
        u0, u1 = _num(s0.get("uncore_ghz")), _num(s1.get("uncore_ghz"))
        rows.append(dict(node=node, mode=mode, kernel=kernel, scope=scope, regime=regime, s0_case=s0["case"],
                         s1_case=s1["case"], s0_gbs=s0["gbs"], s1_gbs=s1["gbs"], gbs_ratio=s1["gbs"] / s0["gbs"],
                         s0_uncore_ghz=u0, s1_uncore_ghz=u1, uncore_ratio=u1 / u0 if u0 and u1 else math.nan,
                         s0_ctrl_per_ghz=per[0], s1_ctrl_per_ghz=per[1], per_ghz_ratio=per[1] / per[0],
                         s0_pcu_clip=clips[0], s1_pcu_clip=clips[1]))

    quadrant_sockets = quadrant_sockets or {}
    for scope, label in (("one", "56 cores, one socket at a time"), ("both", "56 cores per socket, both sockets at once")):
        sides = [quadrant_sockets.get((scope, k)) for k in (0, 1)]
        if all(sides):
            add("cresco8-hbm14", "quadrant", "read", label,
                *(dict(x, case=f"{x['campaign']} {x['case']}" + (f" (socket {k})" if scope == "both" else ""),
                       gbs=x["value"]) for k, x in enumerate(sides)))
    if cases is not None and len(cases):
        for kernel, scope, a, b in SNC4_SOCKET_PAIRS:
            add("cresco8-hbm13", "snc4", kernel, scope, _socket_side(cases, a, 0), _socket_side(cases, b, 1))
    if q1b is not None and len(q1b):
        by_domain = q1b.set_index("domain")
        for index in range(4):
            if f"s0d{index}" in by_domain.index and f"s1d{index}" in by_domain.index:
                a, b = by_domain.loc[f"s0d{index}"], by_domain.loc[f"s1d{index}"]
                hits = cases[cases.name.isin([a["name"], b["name"]]) & cases["mode"].eq("snc4")].set_index("name")
                add("cresco8-hbm13", "snc4", "read", f"14 cores, one domain (d{index}), local HBM",
                    dict(case=a["name"], gbs=a["gbs"], pcu_clip=hits.pcu_clip.get(a["name"])),
                    dict(case=b["name"], gbs=b["gbs"], pcu_clip=hits.pcu_clip.get(b["name"])))
    return pd.DataFrame(rows, columns=SOCKET_SPREAD_COLUMNS)


def q4b_matrix(cases: pd.DataFrame) -> pd.DataFrame:
    """Q4b: socket 0's 4x4 cross-tile read matrix, tidy: reader domain x HBM node's tile.

    The diagonal is each domain's local read (the block that measured it is named); off the diagonal the
    ``gtile`` reads of tile + 1, + 2, + 3. ``ratio`` is over the reader's own local read when measured, else
    over s0d0's (``ratio_base`` says which).
    """

    rows = []
    s0 = _local_domain(cases, 0, 0)
    for i in range(4):
        local = _local_domain(cases, 0, i)
        base, base_name = (local, f"s0d{i} local") if local is not None else (s0, "s0d0 local")
        if local is not None:
            rows.append(dict(reader=f"s0d{i}", target_tile=i, offset=0, name=local["name"], gbs=local["gbs"],
                             low=local["low"], high=local["high"], launches=local["launches"], ratio=1.0,
                             ratio_base=f"s0d{i} local"))
        for n in (1, 2, 3):
            name = f"gtile_read_hbm_s0d{i}_tile{n}_k14_random"
            hit = _snc4(cases, name=name)
            if hit.empty:
                continue
            hit = hit.iloc[0]
            rows.append(dict(reader=f"s0d{i}", target_tile=(i + n) % 4, offset=n, name=name, gbs=hit["gbs"],
                             low=hit["low"], high=hit["high"], launches=hit["launches"],
                             ratio=hit["gbs"] / base["gbs"] if base is not None else math.nan,
                             ratio_base=base_name if base is not None else None))
    frame = pd.DataFrame(rows)
    if frame.empty or not frame.offset.gt(0).any():
        return pd.DataFrame()
    return frame


Q4B_CLASSES = {0: "local (diagonal)", 1: "tiles 0↔1, 2↔3", 2: "tiles 0↔2, 1↔3", 3: "tiles 0↔3, 1↔2"}


def q4b_classes(matrix: pd.DataFrame, slit: Sequence[Sequence[int]] | None = None) -> pd.DataFrame:
    """Q4b: the 4 × 4 matrix by pair of tiles. Reader i and tile j fall in class i XOR j: the diagonal, and the
    three ways to pair four tiles (0↔1 with 2↔3, 0↔2 with 1↔3, 0↔3 with 1↔2). Per class: the cells, useful
    GB/s min–max and median (measured), ratio to the reader's local read (derived), and the SLIT distance from
    the reader's CPU node to the tile's HBM node (firmware table, from the campaign's topology)."""

    if matrix is None or matrix.empty:
        return pd.DataFrame()
    m = matrix.assign(reader_tile=matrix.reader.str[-1].astype(int))
    m = m.assign(pair_class=[r ^ t for r, t in zip(m.reader_tile, m.target_tile)])
    rows = []
    for cls, part in m.groupby("pair_class"):
        dist = sorted({slit[r][8 + t] for r, t in zip(part.reader_tile, part.target_tile)}) if slit else []
        rows.append(dict(pair_class=Q4B_CLASSES[cls], cells=len(part), gbs_min=part.gbs.min(), gbs_max=part.gbs.max(),
                         gbs_median=part.gbs.median(), ratio_min=part.ratio.min(), ratio_max=part.ratio.max(),
                         slit=", ".join(map(str, dist)) if dist else "not recorded",
                         names=", ".join(part.name)))
    return pd.DataFrame(rows)


def campaign_slit(runs: pd.DataFrame, block: str) -> list[list[int]] | None:
    """The SLIT (node distance matrix) of the first campaign of ``block``, from its topology.json."""

    if runs is None or runs.empty or "source" not in runs:
        return None
    hit = runs[runs.block.eq(block)]
    if hit.empty:
        return None
    topology = Path(hit.iloc[0].source).parent.parent / "topology.json"
    if not topology.exists():
        return None
    nodes = json.loads(topology.read_text()).get("numa_nodes", [])
    return [n.get("distances") for n in sorted(nodes, key=lambda n: n["node"])] or None


def q4b_all_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q4b: the 4 domains all reading tile + 1 or + 2 at once against the block's all-local anchor (G4)."""

    rows = []
    for n in (1, 2):
        hit = _snc4(cases, name=f"gtile_read_hbm_k14_d4_tile{n}_random")
        if hit.empty:
            continue
        hit = hit.iloc[0]
        anchor = _snc4(cases, name="anchor_gtile_read_hbm_k14_d4_random")
        anchor = anchor.iloc[0] if len(anchor) else _local_anchor(cases)
        rows.append(dict(name=hit["name"], offset=n, gbs=hit["gbs"], low=hit["low"], high=hit["high"],
                         launches=hit["launches"], pkg_w=hit["pkg_w"], uncore_ghz=hit["uncore_ghz"],
                         anchor=None if anchor is None else anchor["name"],
                         anchor_gbs=None if anchor is None else anchor["gbs"],
                         ratio=hit["gbs"] / anchor["gbs"] if anchor is not None else math.nan))
    return pd.DataFrame(rows)


def _local_anchor(cases: pd.DataFrame) -> pd.Series | None:
    row, _ = pick(cases, "snc4", ("Q1", "Q3", "Q2", "Q5"), kind="read", **SOCKET_HBM) if len(cases) else (None, "")
    return row


def _block_anchor(cases: pd.DataFrame, block: str) -> pd.Series | None:
    hit = _snc4(cases, name=f"anchor_{block}_read_hbm_k14_d4_random")
    return hit.iloc[0] if len(hit) else _local_anchor(cases)


def q6b_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q6b: idle chase from s0d0 to local and tile + 1, + 2, + 3 HBM and DDR; difference to local (derived)."""

    rows = []
    for tier in ("hbm", "ddr"):
        local = _snc4(cases, question=("Q6",), mem_role=f"local_{tier}", neighbours=0)
        local = local.iloc[0] if len(local) else None
        targets = [(0, local)]
        for n in (1, 2, 3):
            hit = _snc4(cases, name=f"gtile_latency_tile{n}_{tier}_n00")
            if n == 1 and hit.empty:
                hit = _snc4(cases, name=f"q6_latency_tile_{tier}_n00")
            targets.append((n, hit.iloc[0] if len(hit) else None))
        for n, row in targets:
            if row is None:
                continue
            rows.append(dict(tier=tier, offset=n, target=f"local {tier.upper()}" if n == 0 else f"tile + {n} {tier.upper()}",
                             name=row["name"], latency_ns=row["latency_ns"], latency_low=row["latency_low"],
                             latency_high=row["latency_high"], launches=row["launches"],
                             delta_ns=row["latency_ns"] - local["latency_ns"] if local is not None else math.nan))
    frame = pd.DataFrame(rows)
    if frame.empty or not frame.offset.ge(2).any():
        return pd.DataFrame()
    return frame


def _member_tier_gbs(row: Mapping[str, Any]) -> tuple[float, float]:
    members = row.get("member_gbs") or {}
    hbm = sum(v for k, v in members.items() if str(k).endswith("_hbm") and _present(v))
    ddr = sum(v for k, v in members.items() if str(k).endswith("_ddr") and _present(v))
    return hbm, ddr


def hybrid_table(cases: pd.DataFrame, comparison: pd.DataFrame | None = None,
                 questions: Sequence[str] = ("Q9", "Q9b")) -> pd.DataFrame:
    """Q9 and Q9b: h HBM cores and 14 - h DDR cores per domain, one domain or four, with the HBM-only rate.

    ``hbm_gbs`` / ``ddr_gbs`` split the useful rate by the members' tier (measured); ``ratio`` is over the
    HBM-only case of the same scope (h = 14: s0d0's local read, or the block's anchor for four domains).
    """

    rows = []
    for _, row in _snc4(cases, question=tuple(questions)).iterrows() if len(cases) else []:
        domains = int(row["domains_active"] or 1)
        hbm, ddr = _member_tier_gbs(row)
        if domains == 1:
            base = _local_domain(cases, 0, 0)
        else:
            base = _block_anchor(cases, str(row["block"]))
        rows.append(dict(name=row["name"], question=row["question"], block=row["block"], domains=domains,
                         h=int(row["hbm_cores"] or 0) // domains, hbm_cores=row["hbm_cores"], ddr_cores=row["ddr_cores"],
                         gbs=row["gbs"], low=row["low"], high=row["high"], launches=row["launches"], hbm_gbs=hbm,
                         ddr_gbs=ddr, pkg_w=row["pkg_w"], pcu_clip=row["pcu_clip"], uncore_ghz=row["uncore_ghz"],
                         base=None if base is None else base["name"], base_gbs=None if base is None else base["gbs"],
                         ratio=row["gbs"] / base["gbs"] if base is not None else math.nan))
    frame = pd.DataFrame(rows)
    if frame.empty:
        return frame
    frame = frame.sort_values(["domains", "h"]).reset_index(drop=True)
    return with_reference(frame, comparison) if comparison is not None else frame


HYBRID_MEMBER_COLUMNS = ["name", "question", "block", "domains", "h", "tier", "cores_per_domain", "launches",
                         "mixed_gbs", "mixed_low", "mixed_high", "alone_name", "alone_gbs", "mixed_per_core",
                         "alone_per_core", "mixed_over_alone", "slowdown", "pkg_w", "pcu_clip", "uncore_ghz",
                         "alone_pcu_clip", "alone_uncore_ghz", "status"]


def _alone(cases: pd.DataFrame, tier: str, domains: int, k: int) -> pd.Series | None:
    """The local read of ``tier`` by ``k`` cores on each of ``domains`` domains of socket 0, alone (prefer Q1,
    then Q3, three launches, a measured name over an alias)."""

    domain_set = ",".join(f"s0.{i}" for i in range(domains))
    rows = _snc4(cases, kind="read", mem_role=f"local_{tier}", total_cores=k * domains, domains_active=domains,
                 domain_set=domain_set, pattern="random", policy="membind")
    if rows.empty:
        return None
    rows = rows[~rows.question.eq(ANCHOR_QUESTION) & rows.thp.isin(["default", None])]
    order = {q: i for i, q in enumerate(["Q1", "Q3", "Q2", "Q4", "Q8"])}
    rows = rows.assign(_r=~rows.rankable.astype(bool), _a=rows.same_as.notna(), _o=rows.question.map(order).fillna(9))
    return rows.sort_values(["_r", "_a", "_o"]).iloc[0] if len(rows) else None


def hybrid_members_table(cases: pd.DataFrame, runs: pd.DataFrame | None = None,
                         questions: Sequence[str] = ("Q9", "Q9b")) -> pd.DataFrame:
    """Q9 and Q9b per member: the h HBM cores and the 14 - h DDR cores of each domain, mixed against alone.

    ``mixed_gbs`` is the sum of the tier's members in the hybrid launch (median of the launches; ``mixed_low``
    / ``mixed_high`` the launch envelope, measured); ``alone_gbs`` the same cores reading the same tier with
    nothing else on the domain (measured, :func:`_alone`). ``mixed_over_alone`` and ``slowdown`` = alone /
    mixed are derived. A hybrid case not yet measured is absent; a missing alone case says so in ``status``.
    """

    rows = []
    hybrids = _snc4(cases, question=tuple(questions)) if cases is not None and len(cases) else pd.DataFrame()
    for _, row in hybrids.iterrows():
        domains = int(row["domains_active"] or 1)
        h = int(row["hbm_cores"] or 0) // domains
        launches = runs[runs["mode"].eq("snc4") & runs.name.eq(row["name"])] if runs is not None and len(runs) \
            and "member_gbs" in runs else pd.DataFrame()
        for tier, k in (("hbm", h), ("ddr", 14 - h)):
            if k <= 0:
                continue
            mixed = sum(v for m, v in (row["member_gbs"] or {}).items() if str(m).endswith(f"_{tier}") and _present(v))
            per_launch = [sum(v for m, v in (members or {}).items() if str(m).endswith(f"_{tier}") and _present(v))
                          for members in launches.get("member_gbs", [])]
            alone = _alone(cases, tier, domains, k)
            alone_gbs = None if alone is None else float(alone["gbs"])
            rows.append(dict(name=row["name"], question=row["question"], block=row["block"], domains=domains, h=h,
                             tier=tier, cores_per_domain=k, launches=row["launches"], mixed_gbs=mixed,
                             mixed_low=min(per_launch) if per_launch else math.nan,
                             mixed_high=max(per_launch) if per_launch else math.nan,
                             alone_name=None if alone is None else alone["name"], alone_gbs=alone_gbs,
                             mixed_per_core=mixed / (k * domains), alone_per_core=alone_gbs / (k * domains)
                             if alone_gbs else math.nan,
                             mixed_over_alone=mixed / alone_gbs if alone_gbs else math.nan,
                             slowdown=alone_gbs / mixed if alone_gbs and mixed else math.nan,
                             pkg_w=row["pkg_w"], pcu_clip=row["pcu_clip"], uncore_ghz=row["uncore_ghz"],
                             alone_pcu_clip=None if alone is None else alone.get("pcu_clip"),
                             alone_uncore_ghz=None if alone is None else alone.get("uncore_ghz"),
                             status="measured" if alone is not None else f"no alone case for {k} {tier} cores"))
    frame = pd.DataFrame(rows, columns=HYBRID_MEMBER_COLUMNS)
    if frame.empty:
        return frame
    frame["_t"] = frame.tier.map({"hbm": 0, "ddr": 1})
    return frame.sort_values(["domains", "h", "_t"]).drop(columns="_t").reset_index(drop=True)


#: Q10 placements: (scope, case name or callable, label). Ratios are over the scope's reference row.
def placement_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q10: every software placement side by side, one domain (14 cores), one socket (56) and the node (112).

    ``ratio`` is over the scope's reference (one domain: s0d0's local HBM read; one socket: the 4-process
    all-local anchor of the same block; the node: twice the 56-thread first touch). ``hbm_page_share`` is
    the measured share of the pages on HBM nodes.
    """

    if cases is None or cases.empty:
        return pd.DataFrame()
    local_hbm = _local_domain(cases, 0, 0)
    local_ddr = _local_domain(cases, 0, 0, "ddr")
    anchor = _block_anchor(cases, "gplace")
    ft56 = _snc4(cases, name="gplace_read_hbm_ft56_s0_random")
    ft56 = ft56.iloc[0] if len(ft56) else None
    entries = [
        ("domain", local_hbm, "membind local HBM"),
        ("domain", local_ddr, "membind local DDR"),
        ("domain", "gplace_read_both_k14_d1_random", "membind local DDR + HBM"),
        ("domain", "gplace_read_hbm_interleave_hd_k14_d1_random", "interleave local HBM + DDR"),
        ("domain", "q4_read_hbm_tile_k14_d1_random", "membind next tile's HBM"),
        ("domain", "q4_read_hbm_interleave_k14_d1_thpon_random", "interleave socket's 4 HBM nodes (THP on)"),
        ("domain", "q4_read_hbm_remote_k14_d1_random", "membind other socket's HBM"),
        ("socket", anchor, "4 processes, membind local HBM each"),
        ("socket", "gplace_read_hbm_ft56_s0_random", "1 process, first touch over 4 HBM nodes"),
        ("socket", "q4_read_hbm_interleave_k56_s0_thpon_random", "1 process, interleave 4 HBM nodes (THP on)"),
        ("socket", "gplace_read_hbm_one56_s0_random", "1 process, membind s0d0's HBM node"),
        ("socket", "gplace_read_ddr_local56_s0_random", "1 process, no policy (OS default)"),
        ("node", "gplace_read_hbm_ft112_random", "1 process, first touch over 8 HBM nodes"),
    ]
    rows = []
    for scope, ref, label in entries:
        if isinstance(ref, str):
            hit = _snc4(cases, name=ref)
            ref = hit.iloc[0] if len(hit) else None
        if ref is None:
            continue
        base = {"domain": local_hbm, "socket": anchor}.get(scope)
        base_gbs = (2 * ft56["gbs"] if ft56 is not None else math.nan) if scope == "node" else (
            base["gbs"] if base is not None else math.nan)
        rows.append(dict(scope=scope, placement=label, name=ref["name"], policy=ref["policy"], mem_role=ref["mem_role"],
                         total_cores=ref["total_cores"], gbs=ref["gbs"], low=ref["low"], high=ref["high"],
                         launches=ref["launches"], hbm_page_share=ref.get("hbm_page_share"),
                         node_share=ref.get("node_share"), ratio=ref["gbs"] / base_gbs if base_gbs else math.nan,
                         ratio_to=("s0d0 local HBM" if scope == "domain" else "4-process anchor" if scope == "socket"
                                   else "2 x 56-thread first touch")))
    frame = pd.DataFrame(rows)
    if frame.empty or not frame.name.str.startswith("gplace").any():
        return pd.DataFrame()
    return frame


def capacity_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q11: working sets beyond one HBM node; rate over the fitting case and where the pages went (measured).

    ``local_hbm_page_share`` is the share on the domain's own HBM node, ``other_hbm_share`` on the other HBM
    nodes, ``ddr_page_share`` on DDR.
    """

    if cases is None or cases.empty:
        return pd.DataFrame()
    local = _local_domain(cases, 0, 0)
    ft56 = _snc4(cases, name="gplace_read_hbm_ft56_s0_random")
    ft56 = ft56.iloc[0] if len(ft56) else None
    entries = [(f"gplace_read_hbm_spill{g}_k14_d1_random", g, "preferred local HBM, spill", local) for g in (12, 20, 28)]
    entries += [("gplace_read_hbm_two20_k14_d1_random", 20, "membind local + next tile HBM", local),
                ("gplace_read_hbm_ft56_48g_s0_random", 48, "56 threads, first touch over 4 HBM nodes", ft56)]
    rows = []
    for name, gib, label, base in entries:
        hit = _snc4(cases, name=name)
        if hit.empty:
            continue
        row = hit.iloc[0]
        hbm = row.get("hbm_page_share")
        local_share = row.get("local_hbm_page_share")
        rows.append(dict(name=name, gib=gib, placement=label, gbs=row["gbs"], low=row["low"], high=row["high"],
                         launches=row["launches"], pages_gib=row.get("pages_gib"),
                         local_hbm_page_share=local_share,
                         other_hbm_share=(hbm - local_share) if _present(hbm) and _present(local_share) else None,
                         ddr_page_share=(1 - hbm) if _present(hbm) else None, node_share=row.get("node_share"),
                         node_gib=node_gib_text(row), base=None if base is None else base["name"],
                         ratio=row["gbs"] / base["gbs"] if base is not None else math.nan))
    return pd.DataFrame(rows)


def build_snc4_tables(runs: pd.DataFrame, reference: pd.DataFrame | None = None,
                      check_runs: pd.DataFrame | None = None,
                      counters: Mapping[str, Mapping[str, Any]] | None = None,
                      quadrant_pairs: pd.DataFrame | None = None,
                      quadrant_sockets: Mapping[tuple[str, int], Mapping[str, Any]] | None = None
                      ) -> dict[str, pd.DataFrame]:
    """Every table of notebook 08 for the SNC4-only campaign against the Quadrant reference."""

    tables = build_tables(runs)
    tables["runs"] = runs
    cases = tables["cases"]
    comparison = reference_comparison(cases, reference if reference is not None else pd.DataFrame(), counters)
    all_runs = pd.concat([r for r in (check_runs, runs) if r is not None and len(r)], ignore_index=True) \
        if (check_runs is not None and len(check_runs)) else runs
    q8, q8_shares = tables["q8"], tables["q8_shares"]
    q8 = q8[q8["mode"].eq("snc4")].reset_index(drop=True) if len(q8) else q8
    tables.update(
        comparison=comparison,
        drift=block_drift(all_runs),
        snc4_q1=snc4_q1_table(cases, comparison),
        snc4_q2=snc4_q2_table(cases, comparison),
        snc4_q3=snc4_q3_table(cases, comparison),
        snc4_q4=with_reference(tables["q4"][tables["q4"]["mode"].eq("snc4")].reset_index(drop=True), comparison)
        if len(tables["q4"]) else pd.DataFrame(),
        snc4_q5=tables["q5"][tables["q5"]["mode"].eq("snc4")].reset_index(drop=True) if len(tables["q5"]) else pd.DataFrame(),
        snc4_q6=with_reference(tables["q6"][tables["q6"]["mode"].eq("snc4")].reset_index(drop=True), comparison)
        if len(tables["q6"]) else pd.DataFrame(),
        snc4_q7=with_reference(tables["q7"][tables["q7"]["mode"].eq("snc4")].reset_index(drop=True), comparison)
        if len(tables["q7"]) else pd.DataFrame(),
        snc4_q8=q8,
        q9=hybrid_table(cases, comparison, ("Q9",)),
        q9_members=hybrid_members_table(cases, runs),
        q9b=hybrid_table(cases, None, ("Q9b",)),
        q1b=q1b_table(cases), q4b=q4b_matrix(cases), q4b_all=q4b_all_table(cases), q6b=q6b_table(cases),
        q4b_classes=q4b_classes(q4b_matrix(cases), campaign_slit(runs, "gtile")),
        q10=placement_table(cases), q11=capacity_table(cases),
        decomposition=decomposition_table(comparison, cases, quadrant_sockets),
        triad_read=triad_read_table(cases, comparison, quadrant_pairs, counters),
        limitations=limitations_table(runs, comparison),
        ctrl_useful=ctrl_useful_table(runs),
        q1c=q1c_table(cases),
        q1c_context=q1c_context_table(cases),
        q1d=q1d_table(cases),
        q1e=q1e_table(cases),
        q12=q12_table(cases),
        needed_counts=needed_counts_table(comparison, cases, reference),
    )
    tables["node_confound"] = node_confound_table(tables["decomposition"], comparison)
    tables["socket_spread"] = socket_spread_table(cases, quadrant_sockets, tables["q1b"])
    comparison["evidence"] = node_evidence(comparison, tables["socket_spread"])
    if len(tables["snc4_q5"]):
        tables["snc4_q5"] = _q5_reference(tables["snc4_q5"], comparison)
    tables["snc4_q8"] = _q8_reference(q8, comparison) if len(q8) else q8
    return tables


#: Controller bytes per useful byte of the one-domain page interleave, and the local reads it is read against.
CTRL_USEFUL_CASES = (
    ("q4_read_hbm_interleave_k14_d1_thpon_random", "one domain, page interleave over the socket's 4 HBM nodes, THP on"),
    ("q4_read_hbm_interleave_k14_d1_thpoff_random", "one domain, page interleave, THP off"),
    ("q4_read_hbm_interleave_k56_s0_thpon_random", "56 cores, page interleave, THP on"),
    ("q4_read_hbm_interleave_k56_s0_thpoff_random", "56 cores, page interleave, THP off"),
    ("q4_read_hbm_local_k14_d1_random", "one domain, local HBM"),
    *((f"q8_read_hbm_k14_dom{d}_boxes_random", f"Q8: domain s0d{d}, local HBM") for d in range(4)),
)
CTRL_USEFUL_COLUMNS = ["name", "case", "launches", "ctrl_over_useful", "ctrl_over_useful_low", "ctrl_over_useful_high",
                       "label", "reading"]
INTERLEAVE_NOTE = (
    "measured: the one-domain page interleave moves 3–4% fewer controller bytes than useful bytes, mechanism "
    "unknown. Not a missing HBM box: Q8 reads each domain's local HBM at ctrl/useful near 1.00 on all four "
    "domains, and a box missing from the counters would show 7/8 on one domain. Candidate (estimated): LLC hits "
    "in the slices of the three idle tiles, since under SNC4 a line's home slice is on its memory's tile. The "
    "bytes factor of this case is outside 0.98–1.02, so its decomposition gives no shares.")


def ctrl_useful_table(runs: pd.DataFrame) -> pd.DataFrame:
    """Controller GB/s over useful GB/s of the one-domain page interleave against the local reads (derived from
    measured rates): median of the launches and the launch [min–max]."""

    if runs is None or runs.empty or "ctrl_gbs" not in runs:
        return pd.DataFrame(columns=CTRL_USEFUL_COLUMNS)
    rows = []
    for name, what in CTRL_USEFUL_CASES:
        group = runs[runs["mode"].eq("snc4") & runs.name.eq(name)]
        values = (pd.to_numeric(group.ctrl_gbs, errors="coerce") / pd.to_numeric(group.gbs, errors="coerce")).dropna()
        if values.empty:
            continue
        one_domain = "interleave_k14_d1" in name
        rows.append(dict(name=name, case=what, launches=len(values), ctrl_over_useful=float(values.median()),
                         ctrl_over_useful_low=float(values.min()), ctrl_over_useful_high=float(values.max()),
                         label="derived (measured useful and controller GB/s)",
                         reading=INTERLEAVE_NOTE if one_domain else ""))
    return pd.DataFrame(rows, columns=CTRL_USEFUL_COLUMNS)


LIMITATION_COLUMNS = ["limitation", "snc4", "quadrant", "label", "effect"]


def _streaming_package_w(runs: pd.DataFrame) -> pd.Series:
    """The package W of the one streaming socket of each one-socket launch (``pkg_w_s0`` or ``pkg_w_s1``)."""

    one = runs[runs.sockets.astype(str).isin(["0", "1"])]
    return pd.Series([r[f"pkg_w_s{r['sockets']}"] for _, r in one.iterrows()], index=one.index, dtype=float)


def limitations_table(runs: pd.DataFrame, comparison: pd.DataFrame) -> pd.DataFrame:
    """Measurement limitations that hold in both modes and change no verdict.

    Package power above PL1 while the PCU clips (clipping ≥ 90%), measured: the package of the streaming socket
    of every one-socket launch (a launch whose memory sits on the other socket still counts only its CPU
    socket's package here), and, separately, each package of the two-socket launches. Quadrant per reference
    campaign.
    """

    rows = []
    usable = runs is not None and len(runs) and "pcu_clip" in runs and "pkg_w_s0" in runs
    clipped = runs[runs["mode"].eq("snc4") & runs.pcu_clip.ge(CLIPPED)] if usable else pd.DataFrame()
    snc4 = _streaming_package_w(clipped).dropna() if len(clipped) else pd.Series(dtype=float)
    both = clipped[clipped.sockets.astype(str).eq("0,1")] if len(clipped) else pd.DataFrame()
    quadrant = []
    if comparison is not None and len(comparison):
        clipped = comparison[comparison.quadrant_pcu_clip.astype(float).ge(CLIPPED) & comparison.quadrant_pkg_w.notna()]
        for campaign, group in clipped.groupby("quadrant_campaign"):
            w = group.quadrant_pkg_w.astype(float)
            quadrant.append(f"{w.min():.1f}–{w.max():.1f} W ({campaign})")
    if len(snc4) or quadrant:
        rows.append(dict(
            limitation=f"package power of the streaming socket reads above PL1 = {PL1_W:.0f} W while the PCU clips "
                       "(one-socket launches)",
            snc4=f"{snc4.min():.1f}–{snc4.max():.1f} W over {len(snc4)} clipped one-socket launches" if len(snc4) else "—",
            quadrant="; ".join(quadrant) or "—", label="measured (RAPL package energy over the windows)",
            effect="the same in both modes on the Slurm campaigns (the SSH stream_gap campaign reads 350–352 W); "
                   "cause not identified; not a mode effect. No verdict changes."))
    if len(both):
        rows.append(dict(
            limitation="each package of a two-socket launch reads above PL1 while the PCU clips",
            snc4="; ".join(f"package {k} {both[f'pkg_w_s{k}'].min():.1f}–{both[f'pkg_w_s{k}'].max():.1f} W" for k in (0, 1))
                 + f" over {len(both)} clipped two-socket launches",
            quadrant="—", label="measured (RAPL package energy over the windows, per package)",
            effect="each package on its own limit, as in the one-socket launches; figure q5_packages. "
                   "No verdict changes."))
    return pd.DataFrame(rows, columns=LIMITATION_COLUMNS)


DECOMPOSITION_COLUMNS = [
    "name", "socket", "kind", "total_cores", "regime", "snc4_value", "decomposition_quadrant_value",
    "decomposition_reference", "decomposition_ratio", "snc4_uncore_ghz", "decomposition_quadrant_uncore",
    "uncore_diff_ghz", "clock_factor", "per_ghz_factor", "bytes_factor", "factor_product", "residual",
    "resolution", "clock_reading", "per_ghz_reading",
    "snc4_ctrl_over_useful", "quadrant_ctrl_over_useful", "confounds", "verdict"]
#: The resolution of the clock and per-GHz factors (estimated): on hbm13 the cooler first launch (about 59 °C)
#: reads about 1.1% faster at a lower uncore clock than launches 2 and 3, and the CHA and turbostat uncore clocks
#: differ by up to about 4%, so a factor within 1 ± 0.04 is not resolved from 1.
FACTOR_RESOLUTION = 0.04
WITHIN_RESOLUTION = "within resolution"
BEYOND_RESOLUTION = "beyond resolution"


def _resolution_reading(factor: Any) -> str | None:
    value = _num(factor)
    if value is None:
        return None
    return WITHIN_RESOLUTION if abs(value - 1) <= FACTOR_RESOLUTION + 1e-9 else BEYOND_RESOLUTION


def _with_resolution(frame: pd.DataFrame) -> pd.DataFrame:
    frame = frame.copy()
    frame["resolution"] = FACTOR_RESOLUTION
    frame["clock_reading"] = [_resolution_reading(v) for v in frame.clock_factor]
    frame["per_ghz_reading"] = [_resolution_reading(v) for v in frame.per_ghz_factor]
    return frame
#: The two-socket read whose per-socket halves are matched against the Quadrant two-socket halves.
TWO_SOCKET_READ = "q5_read_hbm_k14_d8_random"
#: The cases of the factor figure, socket-matched: socket 0 (the q2q5 anchor, the 56-core read and Triad, the
#: packed 40 and 48 cores, its half of the two-socket read) and socket 1 (alone, and its half).
DECOMPOSITION_FIGURE_CASES = (
    "anchor_q2q5_read_hbm_k14_d4_random", "q3_read_hbm_k14_d4_spread_random", "q5_read_hbm_k14_d8_random · socket 0 half",
    "q3_triad_hbm_k14_d4_spread_random", "q3_read_hbm_t40_packed_random", "q3_read_hbm_t48_packed_random",
    "q3_triad_hbm_t40_packed_random", "q3_triad_hbm_t48_packed_random",
    "q5_read_hbm_k14_s1_random", "q5_read_hbm_k14_d8_random · socket 1 half")
#: Neutral tones for the three factors: a description, so no mode or node colour.
FACTOR_COLORS = {"clock_factor": "#A6A6A6", "per_ghz_factor": "#4A4A4A", "bytes_factor": "#DCDCDC"}


def decomposition_table(comparison: pd.DataFrame, cases: pd.DataFrame | None = None,
                        quadrant_sockets: Mapping[tuple[str, int], Mapping[str, Any]] | None = None) -> pd.DataFrame:
    """Socket-matched descriptions of the useful-GB/s ratios as clock × per-GHz × byte factors (all derived).

    One row per SNC4 case with controller and uncore counters on both sides (aliases left out; the q2q5 anchor
    kept as the socket-0 row of the block that also ran socket 1), each against the Quadrant run on the same
    socket (``socket``): socket 0 against Quadrant socket 0, socket 1 against Quadrant socket 1, and the two
    halves of the two-socket read (:data:`TWO_SOCKET_READ`) against the halves of the Quadrant two-socket read
    (``quadrant_sockets``, from :func:`quadrant_socket_counters`). ``factor_product`` reproduces
    ``decomposition_ratio`` up to ``residual``. ``resolution`` (±4%, :data:`FACTOR_RESOLUTION`, estimated) is
    the resolution of the clock and per-GHz factors; ``clock_reading`` and ``per_ghz_reading`` flag a factor
    within 1 ± 0.04 as "within resolution". A description only: it assigns no factor to either mode.
    """

    if comparison is None or comparison.empty or "per_ghz_factor" not in comparison:
        return pd.DataFrame(columns=DECOMPOSITION_COLUMNS)
    anchor = comparison.name.eq("anchor_q2q5_read_hbm_k14_d4_random")
    rows = comparison[comparison.per_ghz_factor.notna() & comparison.same_as.isna()
                      & (comparison.question.ne(ANCHOR_QUESTION) | anchor)].copy()
    if rows.empty:
        return pd.DataFrame(columns=DECOMPOSITION_COLUMNS)
    sockets = dict(zip(cases.name, cases.sockets)) if cases is not None and len(cases) and "sockets" in cases else {}
    rows["socket"] = [str(sockets.get(n) or "0") for n in rows.name]
    rows["snc4_ctrl_over_useful"] = rows.snc4_ctrl_gbs.astype(float) / rows.snc4_value.astype(float)
    rows["quadrant_ctrl_over_useful"] = rows.quadrant_ctrl_gbs.astype(float) / rows.decomposition_quadrant_value.astype(float)
    rows = _with_resolution(rows)
    out = rows[DECOMPOSITION_COLUMNS].reset_index(drop=True)
    halves = _two_socket_halves(comparison, cases, quadrant_sockets)
    return pd.concat([out, _with_resolution(halves)], ignore_index=True)[DECOMPOSITION_COLUMNS] if len(halves) else out


def _two_socket_halves(comparison: pd.DataFrame, cases: pd.DataFrame | None,
                       quadrant_sockets: Mapping[tuple[str, int], Mapping[str, Any]] | None) -> pd.DataFrame:
    """The per-socket halves of the two-socket read, each against the same socket of the Quadrant two-socket read."""

    if cases is None or not len(cases) or not quadrant_sockets:
        return pd.DataFrame(columns=DECOMPOSITION_COLUMNS)
    hit = cases[cases.name.eq(TWO_SOCKET_READ) & cases["mode"].eq("snc4")]
    if hit.empty:
        return pd.DataFrame(columns=DECOMPOSITION_COLUMNS)
    case = hit.iloc[0]
    whole = comparison[comparison.name.eq(TWO_SOCKET_READ)]
    rows = []
    for k in (0, 1):
        quadrant = quadrant_sockets.get(("both", k))
        socket_gbs = case.get("socket_gbs") or {}
        useful = _num(socket_gbs.get(f"s{k}")) if isinstance(socket_gbs, Mapping) else None
        snc4 = dict(gbs=useful, ctrl_gbs=case.get(f"ctrl_gbs_s{k}"), uncore_ghz=case.get(f"uncore_ghz_s{k}"))
        parts = decompose_ratio(snc4, quadrant) if quadrant else None
        if parts is None:
            continue
        s_clip, q_clip = _num(case.get(f"pcu_clip_s{k}")), _num(quadrant.get("pcu_clip"))
        rows.append(dict(name=f"{TWO_SOCKET_READ} · socket {k} half", socket=str(k), kind=case.get("kind"),
                         total_cores=56, regime=_regime(s_clip, q_clip), snc4_value=useful,
                         decomposition_quadrant_value=quadrant["value"],
                         decomposition_reference=f"{quadrant['campaign']} ({quadrant['case']}, socket {k})",
                         decomposition_ratio=parts["ratio"], snc4_uncore_ghz=snc4["uncore_ghz"],
                         decomposition_quadrant_uncore=quadrant["uncore_ghz"],
                         uncore_diff_ghz=float(snc4["uncore_ghz"]) - float(quadrant["uncore_ghz"]),
                         clock_factor=parts["clock_factor"], per_ghz_factor=parts["per_ghz_factor"],
                         bytes_factor=parts["bytes_factor"], factor_product=parts["product"], residual=parts["residual"],
                         snc4_ctrl_over_useful=parts["snc4_ctrl_over_useful"],
                         quadrant_ctrl_over_useful=parts["quadrant_ctrl_over_useful"],
                         confounds=whole.confounds.iloc[0] if len(whole) else None,
                         verdict=whole.verdict.iloc[0] if len(whole) else None))
    return pd.DataFrame(rows, columns=DECOMPOSITION_COLUMNS)


#: The P3f comparison, one row per clipped read in the node-confound table.
P3F_ROW = "P3f: SNC4 − Quadrant uncore clock (GHz)"
NODE_CONFOUND_COLUMNS = ["name", "socket", "regime", "factor", "snc4", "quadrant", "value", "label", "reading"]
#: What the per-GHz factor can and cannot say, after the chip spread (socket_spread).
PER_GHZ_READING = (f"{VERDICT_CONFOUNDED}: the two sockets of one node differ by up to 11% in controller GB/s per "
                   "uncore GHz (socket_spread), so a chip moves this factor too")


def node_confound_table(decomposition: pd.DataFrame, comparison: pd.DataFrame) -> pd.DataFrame:
    """The node-confound section, long form: per socket-matched row of :func:`decomposition_table` the measured
    ratio, its three factors, their product and residual (all derived from measured values; a description,
    no factor assigned to either mode), and for a comparison case without counters on both sides the per-core ratio."""

    if comparison is None or comparison.empty:
        return pd.DataFrame(columns=NODE_CONFOUND_COLUMNS)
    rows = []
    for r in comparison[comparison.verdict.ne(VERDICT_NO_REFERENCE) & comparison.same_as.isna()
                        & comparison.metric.eq("useful_gbs") & comparison.per_ghz_factor.isna()].itertuples():
        rows.append(dict(name=r.name, socket=None, regime=r.regime, factor="useful GB/s per core",
                         snc4=r.snc4_value / r.total_cores, quadrant=r.quadrant_value / r.quadrant_total_cores,
                         value=r.per_core_ratio, label="derived",
                         reading=f"{VERDICT_CONFOUNDED} (no controller or uncore counters on both sides)"))
    for r in (decomposition if decomposition is not None else pd.DataFrame()).itertuples():
        q_value, q_u = float(r.decomposition_quadrant_value), float(r.decomposition_quadrant_uncore)
        s_c, q_c = float(r.snc4_value) * float(r.snc4_ctrl_over_useful), q_value * float(r.quadrant_ctrl_over_useful)
        base = dict(name=r.name, socket=r.socket, regime=r.regime)
        rows += [
            dict(base, factor="useful GB/s ratio", snc4=r.snc4_value, quadrant=q_value, value=r.decomposition_ratio,
                 label="derived (measured values)", reading=f"reference {r.decomposition_reference}; {r.verdict}"),
            dict(base, factor="uncore clock factor", snc4=r.snc4_uncore_ghz, quadrant=q_u, value=r.clock_factor,
                 label="derived", reading=NOT_SEPARABLE),
            dict(base, factor="controller GB/s per uncore GHz factor", snc4=s_c / float(r.snc4_uncore_ghz),
                 quadrant=q_c / q_u, value=r.per_ghz_factor, label="derived", reading=PER_GHZ_READING),
            dict(base, factor="useful / controller bytes factor", snc4=r.snc4_value / s_c, quadrant=q_value / q_c,
                 value=r.bytes_factor, label="derived", reading="the kernel's byte accounting"),
            dict(base, factor="product of the three factors", snc4=None, quadrant=None, value=r.factor_product,
                 label="derived", reading=f"residual against the measured ratio {r.residual:+.2%}"),
        ]
        if r.regime == "clipped" and r.kind == "read" and " half" not in r.name and not r.name.startswith("anchor"):
            rows.append(dict(base, factor=P3F_ROW, snc4=r.snc4_uncore_ghz, quadrant=q_u, value=r.uncore_diff_ghz,
                             label="derived (measured clocks)",
                             reading=f"{NOT_SEPARABLE}: the clock factor of the node confound (P3f)"))
    return pd.DataFrame(rows, columns=NODE_CONFOUND_COLUMNS)


def _q5_reference(q5: pd.DataFrame, comparison: pd.DataFrame) -> pd.DataFrame:
    out = q5.copy()
    for column, case in (("quadrant_ref_both", "q5_{}_hbm_k14_d8_random"), ("quadrant_ref_s1", "q5_{}_hbm_k14_s1_random")):
        out[column] = [_lookup(comparison, case.format(kind), "quadrant_value") for kind in out.kind]
    out["ratio_both_to_ref"] = out.both_gbs / out.quadrant_ref_both
    out["ref_verdict_both"] = [_lookup(comparison, f"q5_{kind}_hbm_k14_d8_random", "verdict") for kind in out.kind]
    return out


def _q8_reference(q8: pd.DataFrame, comparison: pd.DataFrame) -> pd.DataFrame:
    out = q8.copy()
    out["quadrant_ref"] = [_lookup(comparison, n, "quadrant_value") for n in out.name]
    return out


def _lookup(comparison: pd.DataFrame, name: str, column: str) -> Any:
    if comparison is None or comparison.empty:
        return None
    hit = comparison[comparison.name.eq(name)]
    return hit.iloc[0][column] if len(hit) else None


# --------------------------------------------------------------------------- predictions, SNC4 campaign
#: docs/TWO_MODES.md section 3.1, copied exactly (statements without the bold markup). Ranges are estimated.
GAP_PREDICTIONS: tuple[Prediction, ...] = (
    Prediction("G1", "Socket-1 domains read like socket-0 domains", "each within 5% of s0d0 (223 GB/s)",
               dict(threshold=0.05)),
    Prediction("G2", "The cross-tile read rate depends on the pair of tiles: max / min over the 12 ordered pairs ≥ 1.10",
               "0.55–0.75 × local for each pair", dict(spread=1.10, ratio=(0.55, 0.75))),
    Prediction("G3", "Cross-tile idle latency (tiles + 2, + 3)",
               "+5–25 ns over local HBM for every tile, the tiles within 10 ns of each other",
               dict(delta=(5, 25), tiles=10)),
    Prediction("G4", "4 domains × 14 cores all reading a cross tile at once",
               "0.55–0.80 × the all-local anchor (≈ 390–565 GB/s)", dict(ratio=(0.55, 0.80))),
    Prediction("G5", "membind over the domain's own DDR + HBM nodes puts the pages on DDR",
               "≥ 95% of pages on the DDR node; rate within 5% of the local DDR read", dict(pages=0.95, rate=0.05)),
    Prediction("G6", "Page interleave over the domain's HBM + DDR", "0.45–0.65 × local HBM", dict(ratio=(0.45, 0.65))),
    Prediction("G7", "Capacity spill, one domain: 12 GiB fits; 20 and 28 GiB spill to DDR",
               "12 GiB within 5% of local; 20 GiB 0.80–0.95 ×; 28 GiB 0.65–0.85 ×",
               dict(g12=0.05, g20=(0.80, 0.95), g28=(0.65, 0.85))),
    Prediction("G8", "membind over local + next-tile HBM, 20 GiB", "0.85–0.97 × local", dict(ratio=(0.85, 0.97))),
    Prediction("G9", "One 56-thread process, first touch over the socket's 4 HBM nodes",
               "within 5% of the 4-process anchor; pages within 5% of a quarter per node", dict(rate=0.05, pages=0.05)),
    Prediction("G10", "One 56-thread process bound to one HBM node", "250–400 GB/s", dict(gbs=(250, 400))),
    Prediction("G11", "One 56-thread process with the OS default (no memory policy): the pages land on DDR",
               "0.30–0.40 × the anchor", dict(ratio=(0.30, 0.40))),
    Prediction("G12", "One 112-thread process, first touch over all 8 HBM nodes", "1.90–2.05 × the 56-thread one (G9)",
               dict(ratio=(1.90, 2.05))),
    Prediction("G13", "56-thread first touch at 48 GiB (12 GiB per HBM node)", "within 5% of the 8 GiB case",
               dict(rate=0.05)),
    Prediction("G14", "Hybrid, one domain, h = 12 and 13", "0.90–1.00 × the HBM-only domain", dict(ratio=(0.90, 1.00))),
    Prediction("G15", "Hybrid on the whole socket: no split beats the HBM-only anchor by ≥ 5%",
               "best of h = 7, 10, 12, 13: 0.90–1.05 × anchor; h = 7 below 0.85 ×", dict(best=(0.90, 1.05), h7=0.85)),
    # docs/TWO_MODES.md section 3.2 (Q1c diagnostic, frozen 2026-12-13 19:45 before ghybrid runs).
    Prediction("G16", "The per-core rate drops between k = 2 and k = 4, and from k = 4 each core adds about 10 GB/s "
                      "until the domain's 2 channels saturate",
               "k = 3: 37–45 GB/s; k = 5: 45–56; k = 6: 54–66",
               dict(k3=(37, 45), k5=(45, 56), k6=(54, 66), step=(8.0, 12.0), saturated=0.95)),
    Prediction("G17", "The step does not depend on the page size",
               "k = 4 with THP off within 5% of q1's 39.8 GB/s", dict(rate=0.05)),
    # docs/TWO_MODES.md section 3.3 (Q1d diagnostic, frozen 2026-12-14 18:40 before gddr runs, commit 9ffc917).
    Prediction("G18", "Placement does not lift the readers: 4 readers alone on CPUs 1–4 or 10–13 read what they "
                      "read on CPUs 0–3",
               "1–4 alone and 10–13 alone each 0.95–1.05 × the 0–3 control", dict(ratio=(0.95, 1.05))),
    Prediction("G19", "A chase on the readers' own DDR lifts them by at least 20%, wherever it sits",
               "q6 control (1–4, chase on CPU 0) 1.30–1.50 ×; 0–3 with a chase on CPU 4 1.20–1.50 ×",
               dict(lift=1.20, q6=(1.30, 1.50), moved=(1.20, 1.50))),
    Prediction("G20", "A chase on HBM does not lift DDR readers",
               "1–4 with an HBM chase on CPU 0: 0.95–1.05 × 1–4 alone", dict(ratio=(0.95, 1.05))),
    Prediction("G21", "A chase on another domain's DDR does not lift them",
               "0–3 with a chase on CPU 14 (s0d1's DDR): 0.95–1.05 × the 0–3 control", dict(ratio=(0.95, 1.05))),
    # docs/TWO_MODES.md section 3.4 (Q1e sweep, frozen 2026-12-14 before gsweep runs).
    Prediction("G22", "One reader reads the same on every CPU of the domain",
               "each of CPUs 0–13 alone 0.95–1.05 × CPU 0 alone", dict(ratio=(0.95, 1.05))),
    Prediction("G23", "Four consecutive readers fall into two classes, capped near 40 GB/s or open above 50",
               "each of the 11 windows ≤ 42 or ≥ 52 GB/s, at least 2 in each class",
               dict(cap=42.0, open=52.0, each=2)),
    Prediction("G24", "The one-CPU shift repeats in other domains: the four CPUs from the domain's second read more "
                      "than its first four",
               "s0d1 and s1d0: 1.30–1.50 × the domain's first four", dict(more=1.05, ratio=(1.30, 1.50))),
    Prediction("G25", "Three readers are enough to reach the cap: every capped window of four contains a capped "
                      "window of three",
               "each 4-CPU window ≤ 42 GB/s contains a 3-CPU window ≤ 42 GB/s", dict(cap=42.0)),
    # docs/TWO_MODES.md section 3.5 (Q12, the missing reference cells, frozen 2026-12-21 before gfill runs).
    Prediction("G26", "A chase on local HBM beside 55 HBM readers waits longer than beside its own domain's 13, and less than the Quadrant 209 ns",
               "165–205 ns", dict(ns=(165, 205), above=160.9, below=209.0)),
    Prediction("G27", "A chase on local DDR beside 55 DDR readers waits as long as beside its own domain's 13",
               "0.95–1.10 × the 13-neighbour 410 ns", dict(ratio=(0.95, 1.10))),
    Prediction("G28", "56 cores read the other socket's HBM at a small fraction of the local rate, as in Quadrant",
               "35–65 GB/s", dict(gbs=(35, 65))),
    Prediction("G29", "56 cores read the other socket's DDR faster than its HBM",
               "100–130 GB/s", dict(gbs=(100, 130))),
    Prediction("G30", "16 cores over the four domains read the other socket's HBM faster than all 56",
               "80–120 GB/s", dict(gbs=(80, 120))),
    Prediction("G31", "One 112-thread process interleaved over all 8 HBM nodes loses most of the two-socket rate, whatever the page size",
               "THP on and off each 200–300 GB/s", dict(gbs=(200, 300), most=0.5)),
    Prediction("G32", "The striped 42 HBM + 14 DDR split does not beat 56 HBM readers",
               "0.75–0.95 × the block's anchor", dict(ratio=(0.75, 0.95))),
    Prediction("G33", "At 42 + 14, striped DDR readers give a higher total than contiguous ones",
               "striped 1.03–1.25 × contiguous", dict(ratio=(1.03, 1.25))),
    Prediction("G34", "The striped split adds up over two sockets",
               "1.90–2.05 × one socket", dict(ratio=(1.90, 2.05))),
)

HELD, PARTLY, FAILED = "held", "partly held", "failed"
#: The four verdict levels: the statement and the frozen range both hold; the statement holds but the range is
#: missed (the miss is given); the statement fails; the data cannot decide.
VERDICT_LEVELS = (HELD, PARTLY, FAILED, INCONCLUSIVE)
PREDICTION_LABEL = "measured: GB/s, ns, W, page shares; derived: ratios, differences, pJ/B; range: estimated"


@dataclass
class _Outcome:
    measured: str
    verdict: str
    in_range: bool | None = None
    reason: str = ""
    snc4_half: str | None = None
    miss: str | None = None


def _miss(value: float, bounds: Sequence[float], unit: str = "", digits: int = 3) -> str | None:
    """How far ``value`` lies outside ``bounds`` (None inside)."""

    lo, hi = bounds
    if lo <= value <= hi:
        return None
    side, edge = ("below", lo) if value < lo else ("above", hi)
    unit = f" {unit}" if unit else ""
    return f"{value:.{digits}f}{unit} is {abs(value - edge):.{digits}f}{unit} {side} {lo:.{digits}f}–{hi:.{digits}f}{unit}"


def _misses(values: Mapping[str, float], bounds: Sequence[float], unit: str = "", digits: int = 3) -> str | None:
    """Every value outside ``bounds`` with the size of its miss, "name value is d above lo–hi" (None if all inside)."""

    out = [f"{name} {m}" for name, v in values.items() if (m := _miss(v, bounds, unit, digits))]
    return "; ".join(out) or None


def _missed(in_range: Any) -> bool:
    return in_range is not None and not (isinstance(in_range, float) and math.isnan(in_range)) and not bool(in_range)


def _four_level(verdict: str, in_range: Any, reason: str, miss: str | None, range_text: str) -> tuple[str, str]:
    """held + range missed becomes "partly held", with the miss appended to the reason."""

    if verdict == HELD and _missed(in_range):
        return PARTLY, f"{reason}; frozen range missed: {miss or 'outside ' + range_text}"
    return verdict, reason


def _yes_no(verdict: str) -> str:
    return {YES: HELD, NO: FAILED}.get(verdict, INCONCLUSIVE)


def _legacy(check: Callable, reason_held: str, reason_failed: str) -> Callable:
    """A section-3 check that needs only SNC4 cases: yes/no become held/failed."""

    def run(c, t, b):
        measured, verdict, in_range = check(c, t, b)
        verdict = _yes_no(verdict)
        return _Outcome(measured, verdict, in_range, reason_held if verdict == HELD else reason_failed)

    return run


def _comparison_row(t: Mapping[str, pd.DataFrame], name: str) -> Mapping[str, Any]:
    comparison = t.get("comparison")
    hit = comparison[comparison.name.eq(name)] if comparison is not None and len(comparison) else pd.DataFrame()
    if hit.empty or hit.iloc[0].verdict == VERDICT_NO_REFERENCE:
        raise _Missing(f"{name}: no Quadrant reference")
    return hit.iloc[0]


def _ref_text(row: Mapping[str, Any], unit: str = "GB/s") -> str:
    return (f"SNC4 {row['snc4_value']:.0f} {unit} vs Quadrant reference {row['quadrant_value']:.0f} {unit} "
            f"({row['quadrant_campaign']}, {row['quadrant_date']}); ratio {row['ratio']:.3f}; {row['verdict']}")


def _untested_quadrant(snc4: _Outcome, what: str = "a Quadrant block",
                       why: str = "the reference holds only the prior it was built from") -> _Outcome:
    """A both-modes statement whose Quadrant half needs data the campaign did not take."""

    half = snc4.verdict
    verdict = FAILED if half == FAILED else INCONCLUSIVE
    said = snc4.reason or ""
    if half == HELD and _missed(snc4.in_range):
        # The half's own four-level verdict, named once and with the miss next to it.
        half = PARTLY
        said = "; ".join(x for x in (said, f"frozen range missed: {snc4.miss or 'outside the frozen range'}") if x)
    reason = (f"SNC4 half {half}: {said}; " if said else f"SNC4 half {half}; ") + f"the Quadrant half needs {what} ({why})"
    return _Outcome(snc4.measured, verdict, snc4.in_range, reason, half, snc4.miss)


#: Quadrant ran on hbm14 and SNC4 on hbm13: a cross-node comparison rates nothing, whatever its direction.
CROSS_NODE = (f"{VERDICT_CONFOUNDED}: Quadrant on hbm14, SNC4 on hbm13, so neither a difference nor a 'no "
              "difference' across the nodes is separable from the node")


def _factors_text(row: Mapping[str, Any]) -> str:
    if _num(row.get("per_ghz_factor")) is None:
        return ""
    return (f"; factors (a description, none attributed) clock {row['clock_factor']:.3f} × per GHz "
            f"{row['per_ghz_factor']:.3f} × bytes {row['bytes_factor']:.3f}")


def _g_p1a(c, t, b):
    s = _need(c, "snc4", ("Q1", "Q3"), kind="read", **DOMAIN_HBM)
    row = _comparison_row(t, s["name"])
    lo, hi = b["snc4"]
    # The SNC4 half is the measured one-domain read against its frozen range; the comparison is cross-node.
    inside = _within(s.gbs, b["snc4"])
    half = HELD if inside else FAILED
    return _Outcome(_ref_text(row) + _factors_text(row), FAILED if half == FAILED else INCONCLUSIVE, inside,
                    f"SNC4 half {half}: SNC4 {s.gbs:.0f} GB/s {'inside' if inside else 'outside'} the frozen "
                    f"{lo:.0f}–{hi:.0f}; {CROSS_NODE}", half, _miss(s.gbs, b["snc4"], "GB/s", 0))


def _g_p1b(c, t, b):
    measured, verdict, in_range = _p1b(c, t, b)
    verdict = _yes_no(verdict)
    s = _need(c, "snc4", ("Q1",), kind="read", **DOMAIN_HBM)
    floor = b["factor"] * b["derived"][1]
    return _Outcome(measured, verdict, in_range,
                    "the raw rate exceeds the derived 172–178 by more than 5%" if verdict == HELD else
                    "the raw rate is not above it",
                    miss=None if in_range else f"raw {s.gbs:.0f} GB/s is {floor - s.gbs:.0f} below 1.15 × 178 = {floor:.0f}")


def _g_p2b(c, t, b):
    measured, verdict, in_range = _p2b(c, t, b)
    verdict = _yes_no(verdict)
    ratio = float(measured.rsplit("ratio ", 1)[1])
    return _Outcome(measured, verdict, in_range,
                    "the per-domain rate falls by more than 5%" if verdict == HELD else
                    "the per-domain rate does not fall by 5%", miss=_miss(ratio, b["ratio"]))


def _g_p3b(c, t, b):
    measured, verdict, in_range = _p3b(c, t, b)
    verdict = _yes_no(verdict)
    ratios = dict((int(k), float(v)) for k, v in re.findall(r"k=(\d+): ([0-9.]+)", measured))
    misses = []
    if 12 in ratios and abs(ratios[12] - 1) >= b["k12"]:
        misses.append(f"k = 12 at {ratios[12]:.3f}, {abs(ratios[12] - 1) - b['k12']:.3f} beyond the ±5% band")
    misses += [f"k = {k} at {r:.3f}, not below {1 - b['k8']:.2f}" for k, r in sorted(ratios.items())
               if k <= 8 and r >= 1 - b["k8"]]
    return _Outcome(measured, verdict, in_range, "no reduced k beats k = 14 by 5%" if verdict == HELD else
                    "a reduced k beats k = 14 by 5%", miss="; ".join(misses) or None)


def _g_p2a(c, t, b):
    """P2a: rated on the SNC4 frozen range only (545–615 GB/s): held inside, failed outside. The ratio over
    Quadrant is shown, never rated: across the two nodes neither a difference nor a 'no difference' is separable."""

    s = _need(c, "snc4", ("Q1", "Q2", "Q3"), kind="read", **SOCKET_HBM)
    row = _comparison_row(t, s["name"])
    in_range = _within(s.gbs, b["snc4"])
    lo, hi = b["snc4"]
    where = "inside" if in_range else "outside"
    reason = (f"SNC4 {s.gbs:.0f} {where} the frozen {lo:.0f}–{hi:.0f}; the {row['ratio']:.2f}× over Quadrant is not "
              "separable from the node")
    return _Outcome(_ref_text(row) + _factors_text(row), HELD if in_range else FAILED, in_range, reason,
                    miss=_miss(s.gbs, b["snc4"], "GB/s", 0))


def _g_p4e(c, t, b):
    measured, verdict, in_range = _p4e(c, t, b)
    first = _need(c, "snc4", (), question="Q4", total_cores=56, policy="firsttouch_own")
    ratios = {f"THP {r.thp}": first.gbs / r.gbs for r in _interleave56(c, "snc4").itertuples()}
    verdict = _yes_no(verdict)
    return _Outcome(measured, verdict, in_range,
                    "first touch at least the interleave" if verdict == HELD else "first touch below the interleave",
                    miss=_misses(dict(sorted(ratios.items())), b["ratio"]))


def _g_p3a(c, t, b):
    raise _Missing("Quadrant-only: needs a Quadrant Q3 block on the same protocol (the reference rows are the "
                   "November search and E7c values this prediction was built from)")


def _snc4_only(check: Callable) -> Callable:
    """Run a both-modes section-3 check on the SNC4 cases alone."""

    return lambda c, t, b: check(c[c["mode"].eq("snc4")], t, b, modes=("snc4",))


def _g_p3c(c, t, b):
    measured, verdict, in_range = _snc4_only(_p3c)(c, t, b)
    verdict = _yes_no(verdict)
    pj = float(re.search(r"56 cores ([0-9.]+) pJ/B", measured).group(1))
    return _Outcome(measured + " (socket-0 package)", verdict, in_range,
                    "SNC4 only (the statement names no mode); minimum pJ/B at the GB/s maximum" if verdict == HELD
                    else "SNC4 only; the lowest pJ/B is not at the highest rate", miss=_miss(pj, b["pj"], "pJ/B", 0))


UNCORE_MAX_GHZ = 2.5


def _clip_text(t: Mapping[str, pd.DataFrame], name: str) -> str | None:
    """Median [min–max] of the per-launch PCU clipping of one SNC4 case (measured)."""

    runs = t.get("runs")
    hit = runs[runs["mode"].eq("snc4") & runs.name.eq(name)].pcu_clip.dropna() if runs is not None and len(runs) else []
    if not len(hit):
        return None
    lo, hi = hit.min(), hit.max()
    return f"{hit.median():.0%}" + ("" if round(lo * 100) == round(hi * 100) else f" [{lo:.0%}–{hi:.0%}]")


def _g_p3d(c, t, b):
    """Rated on the read (Q3 is about the read); the Triad clipping at 32 cores is reported beside it.

    Statement: package within 5% of 350 W at 16–56 cores; at 16 cores the uncore within 5% of its 2.5 GHz
    maximum, at every point with ≥ 32 cores pulled below that and power-limited (clipping ≥ 50%). Frozen range:
    clipping ≤ 30% and uncore ≥ 2.3 GHz at 16 cores; clipping ≥ 90% at every point with ≥ 32 cores.
    """

    points = _q3_points(c, "snc4").dropna(subset=["pkg_w", "pcu_clip", "uncore_ghz"])
    low, high = points[points.total_cores.eq(16)], points[points.total_cores.ge(32)]
    if low.empty or high.empty:
        raise _Missing("SNC4: Q3 telemetry at 16 and ≥ 32 cores needed")
    socket_points = points[points.total_cores.ge(16)]
    near = UNCORE_MAX_GHZ * (1 - THRESHOLD)
    statement = (all(abs(w / b["watts"] - 1) < THRESHOLD for w in socket_points.pkg_w)
                 and low.uncore_ghz.min() >= near and (high.uncore_ghz < near).all()
                 and (high.pcu_clip >= POWER_LIMITED_CLIP).all())
    in_range = bool(low.pcu_clip.le(b["clip16"]).all() and low.uncore_ghz.ge(b["uncore16"]).all()
                    and high.pcu_clip.ge(b["clip32"]).all())
    at32 = []
    for kind in ("read", "triad"):
        for name, what in ((f"q3_{kind}_hbm_t32_packed_random", "packed 32"),
                           (f"q3_{kind}_hbm_k08_d4_spread_random", "spread 4 × 8")):
            text = _clip_text(t, name)
            if text:
                at32.append(f"{kind} {what} {text}")
    short = high[high.pcu_clip < b["clip32"]]
    miss = "; ".join(f"read {r.name.split('_', 3)[-1].rsplit('_random', 1)[0]} ({r.total_cores:.0f} cores) clips "
                     f"{r.pcu_clip:.0%}, {b['clip32'] - r.pcu_clip:.1%} short of 90%" for r in short.itertuples())
    lowmiss = [] if low.pcu_clip.le(b["clip16"]).all() and low.uncore_ghz.ge(b["uncore16"]).all() else \
        [f"16 cores clip {low.pcu_clip.max():.0%} / uncore {low.uncore_ghz.min():.2f} GHz"]
    measured = (f"SNC4 read: package {socket_points.pkg_w.min():.0f}–{socket_points.pkg_w.max():.0f} W at 16–56 cores; "
                f"16 cores clip {low.pcu_clip.max():.0%}, uncore {low.uncore_ghz.min():.2f} GHz; ≥ 32 cores uncore "
                f"{high.uncore_ghz.min():.2f}–{high.uncore_ghz.max():.2f} GHz, clip ≥ {high.pcu_clip.min():.0%}. "
                f"Clipping at 32 cores: {', '.join(at32) or '—'}")
    return _Outcome(measured, HELD if statement else FAILED, in_range,
                    "rated on the read, SNC4 only (the statement names no mode): package near 350 W, uncore near "
                    "its maximum at 16 cores and pulled down from 32" if statement else
                    "rated on the read: package, uncore or clipping not as stated",
                    miss="; ".join(lowmiss + ([miss] if miss else [])) or None)


def _g_p3e(c, t, b):
    measured, verdict, _ = _snc4_only(_p3e)(c, t, b)
    points = _q3_points(c, "snc4").dropna(subset=["ctrl_per_ghz"])
    ends = [points[points.total_cores.eq(f(points.total_cores))] for f in (pd.Series.max, pd.Series.min)]
    clip = [_num(e.pcu_clip.astype(float).median()) if "pcu_clip" in e else None for e in ends]
    cores = [int(e.total_cores.iloc[0]) for e in ends]
    state = [f"{'' if (x or 0) >= 0.5 else 'un'}clipped {n}-core point" + ("" if x is None else f" (clip {x:.0%})")
             for n, x in zip(cores, clip)]
    caveat = f"; but it compares the {state[0]} with the {state[1]}, so the fall mixes the core count with the power limit"
    return _untested_quadrant(_Outcome(measured, _yes_no(verdict), None,
                                       ("falls by more than 5%" if verdict == YES else "does not fall") + caveat))


def _g_p3f(c, t, b):
    comparison = t.get("comparison")
    if comparison is None or comparison.empty:
        raise _Missing("no comparison")
    rows = comparison[(comparison.snc4_pcu_clip.astype(float) >= 0.9) & (comparison.quadrant_pcu_clip.astype(float) >= 0.9)
                      & comparison.snc4_uncore_ghz.notna() & comparison.quadrant_uncore_ghz.notna()
                      & comparison.verdict.ne(VERDICT_NO_REFERENCE) & comparison.question.ne(ANCHOR_QUESTION)
                      & comparison.same_as.isna() & comparison.kind.eq("read")]
    if rows.empty:
        raise _Missing("no read point clipped ≥ 90% in SNC4 and in its Quadrant reference, with both uncore clocks")
    shown = []
    for r in rows.itertuples():
        diff = float(r.snc4_uncore_ghz) - float(r.quadrant_uncore_ghz)
        shown.append(f"{r.name}: {r.snc4_uncore_ghz:.2f} vs {r.quadrant_uncore_ghz:.2f} GHz ({diff:+.2f})")
    diffs = rows.snc4_uncore_ghz.astype(float) - rows.quadrant_uncore_ghz.astype(float)
    # The uncore clock reached at the power limit is a factor a different chip of the same SKU shifts; the chip
    # spread (socket_spread) shows the bytes per uncore cycle shift too, so neither factor separates the mode.
    verdict, reason = INCONCLUSIVE, (f"{VERDICT_CONFOUNDED}: the SNC4 − Quadrant uncore clock is the clock factor of "
                                     "the node confound (Quadrant on hbm14, SNC4 on hbm13), and now neither can the "
                                     "per-GHz factor be separated from the node: the two sockets of hbm13 differ by up "
                                     "to 11% in controller GB/s per uncore GHz (socket_spread)")
    outside = [f"{d:+.2f} GHz ({n})" for n, d in zip(rows.name, diffs) if not _within(d, b["diff"])]
    return _Outcome("; ".join(shown), verdict, bool(diffs.between(*b["diff"]).all()), reason,
                    miss=("outside 0 to +0.15 GHz: " + ", ".join(outside)) if outside else None)


def _g_p4f(c, t, b):
    rows = []
    for thp in ("on", "off"):
        try:
            rows.append(_comparison_row(t, f"q4_read_hbm_interleave_k56_s0_thp{thp}_random"))
        except _Missing:
            pass
    if not rows:
        raise _Missing("no 56-core interleave case with a reference")
    return _Outcome("; ".join(_ref_text(r) for r in rows), INCONCLUSIVE,
                    all(_within(r.ratio, b["ratio"]) for r in rows), CROSS_NODE)


def _g_p5(c, t, b):
    table = t.get("q5")
    rows = table[table["mode"].eq("snc4") & table.both_over_sum.notna()] if table is not None and len(table) else []
    if not len(rows) or (rows.launches < MINIMUM_LAUNCHES).any():
        raise _Missing("SNC4 two-socket comparison incomplete")
    holds = all(abs(r.both_over_sum - 1) < THRESHOLD for r in rows.itertuples())
    in_range = all(_within(r.both_gbs, b["snc4"]) for r in rows.itertuples() if r.kind == "read")
    shown = "; ".join(f"{r.kind}: both {r.both_gbs:.0f} GB/s = {r.both_over_sum:.3f} × the sum" for r in rows.itertuples())
    misses = [f"{r.kind} {m}" for r in rows.itertuples() if r.kind == "read" and (m := _miss(r.both_gbs, b["snc4"], "GB/s", 0))]
    return _untested_quadrant(_Outcome(shown, HELD if holds else FAILED, in_range,
                                       "within 5% of the sum" if holds else "beyond 5% of the sum",
                                       miss="; ".join(misses) or None),
                              why="the reference holds only the prior it was built from, and its two-socket and "
                                  "socket-1 Triad references have 1 launch each")


def _g_p6a(c, t, b):
    s = _need(c, "snc4", ("Q6",), question="Q6", mem_role="local_hbm", neighbours=0)
    row = _comparison_row(t, s["name"])
    diff = row.quadrant_value - row.snc4_value
    reason = (f"the Quadrant reference has {_num(row.get('quadrant_launches')) or 0:.0f} launch(es) (3 needed); "
              f"{VERDICT_CONFOUNDED}" if is_few_reference(row.verdict) else CROSS_NODE)
    return _Outcome(_ref_text(row, "ns") + f"; Quadrant − SNC4 {diff:+.1f} ns", INCONCLUSIVE, _within(diff, b["diff"]),
                    reason)


def _g_p6b(c, t, b):
    """P6b names both modes. The SNC4 half is rated (local < cross-tile < cross-socket, with the frozen steps);
    the Quadrant half cannot be: its reference latencies have one launch each and Quadrant has no cross-tile
    role. The reference values are shown, not rated."""

    texts, holds, ranges, misses = [], [], [], []
    for tier in ("hbm", "ddr"):
        local, tile, remote = (_latency(c, "snc4", f"{p}_{tier}") for p in ("local", "tile", "remote"))
        holds.append(local.latency_ns < tile.latency_ns < remote.latency_ns)
        ranges += [_within(tile.latency_ns - local.latency_ns, b["tile"]),
                   _within(remote.latency_ns - local.latency_ns, b["remote"])]
        misses += [f"SNC4 {tier.upper()} {name} {m}" for name, d, bounds in
                   (("cross-tile", tile.latency_ns - local.latency_ns, b["tile"]),
                    ("cross-socket", remote.latency_ns - local.latency_ns, b["remote"]))
                   if (m := _miss(d, bounds, "ns", 1))]
        texts.append(f"SNC4 {tier.upper()} local {local.latency_ns:.0f} ns, tile {tile.latency_ns - local.latency_ns:+.0f}, "
                     f"remote {remote.latency_ns - local.latency_ns:+.0f}")
        try:
            q_local = _comparison_row(t, local["name"])
            q_remote = _comparison_row(t, remote["name"])
            texts.append(f"Quadrant reference {tier.upper()} local {q_local.quadrant_value:.0f} ns, remote "
                         f"{q_remote.quadrant_value - q_local.quadrant_value:+.0f} "
                         f"({_num(q_remote.get('quadrant_launches')) or 0:.0f} launch each, not rated)")
        except _Missing:
            pass
    snc4 = _Outcome("; ".join(texts), HELD if all(holds) else FAILED, all(ranges),
                    "local < cross-tile < cross-socket on both tiers" if all(holds) else "order broken",
                    miss="; ".join(misses) or None)
    return _untested_quadrant(snc4, "a Quadrant block on the same protocol",
                              "the Quadrant reference latencies have 1 launch each and Quadrant has no cross-tile role")


def _g_p6c(c, t, b):
    idle, loaded = _latency(c, "snc4", "local_hbm"), _latency(c, "snc4", "local_hbm", 13)
    ratio = loaded.latency_ns / idle.latency_ns
    ok = _within(ratio, b["ratio"])
    text = f"SNC4 {idle.latency_ns:.0f} → {loaded.latency_ns:.0f} ns ({ratio:.2f} ×)"
    q_idle, q_loaded = (_comparison_row(t, r["name"]) for r in (idle, loaded))
    if _num(q_idle.get("quadrant_value")) and _num(q_loaded.get("quadrant_value")):
        q_ratio = q_loaded["quadrant_value"] / q_idle["quadrant_value"]
        text += (f"; Quadrant reference {q_idle['quadrant_value']:.1f} → {q_loaded['quadrant_value']:.1f} ns "
                 f"({q_ratio:.2f} ×; {q_loaded.get('quadrant_campaign')}, "
                 f"{_num(q_loaded.get('quadrant_launches')) or 1:.0f} launch(es), not the 56-core prior)")
    return _untested_quadrant(_Outcome(text, HELD if ok else FAILED, ok,
                                       "inside 1.3–2.0 ×" if ok else f"outside 1.3–2.0 × ({_miss(ratio, b['ratio'], '×', 2)})"),
                              "a Quadrant block on the same protocol",
                              "the 13-neighbour reference is one SSH launch, and a prediction needs three")


def _g_p7(c, t, b):
    table = t.get("q7")
    const = table[table["mode"].eq("snc4") & table.pattern.eq("const") & table.random_over_pattern.notna()] \
        if table is not None and len(table) else []
    if not len(const) or (const.launches < MINIMUM_LAUNCHES).any():
        raise _Missing("SNC4 constants against random incomplete")
    lower = 1 - const.random_over_pattern
    # Within SNC4 a difference within 5% is "no difference": a cell where random is not lower by 5% fails the
    # statement, whatever its sign.
    verdict = HELD if (lower >= THRESHOLD).all() else FAILED
    shown = ", ".join(f"{r.name} {1 - r.random_over_pattern:+.1%}" for r in const.itertuples())
    beyond = [r.name for r, x in zip(const.itertuples(), lower) if x >= THRESHOLD]
    within = [r.name for r, x in zip(const.itertuples(), lower) if 0 < x < THRESHOLD]
    reason = "random lower by ≥ 5% in every cell" if verdict == HELD else "; ".join(
        x for x in (f"random lower by ≥ 5% only in {', '.join(beyond)}" if beyond else "",
                    f"no difference (within 5%, random lower by less) in {', '.join(within)}" if within else "",
                    "random not lower in " + ", ".join(r.name for r, x in zip(const.itertuples(), lower) if x <= 0)
                    if (lower <= 0).any() else "") if x)
    misses = [f"{r.name} {m}" for r, x in zip(const.itertuples(), lower) if (m := _miss(x * 100, [v * 100 for v in b["lower"]], "%", 1))]
    return _untested_quadrant(_Outcome(f"random below constants: {shown}", verdict,
                                       bool(lower.between(*b["lower"]).all()), reason, miss="; ".join(misses) or None))


def _gname(c, name: str) -> pd.Series:
    hit = _snc4(c, name=name)
    if hit.empty:
        raise _Missing(f"{name}: not measured yet")
    row = hit.iloc[0]
    if not row["rankable"]:
        raise _Missing(f"{name}: {row['launches']} accepted launches (3 needed)")
    return row


def _ratio_outcome(text: str, ratio: float, bounds: Sequence[float]) -> _Outcome:
    ok = _within(ratio, bounds)
    return _Outcome(f"{text}; ratio {ratio:.3f}", HELD if ok else FAILED, ok,
                    "inside the range" if ok else f"outside {bounds[0]:.2f}–{bounds[1]:.2f}", miss=_miss(ratio, bounds))


def _g1(c, t, b):
    table = t.get("q1b")
    if table is None or table.empty:
        raise _Missing("gtile socket-1 reads not measured yet")
    s1 = table[table.domain.str.startswith("s1")]
    if (s1.launches < MINIMUM_LAUNCHES).any():
        raise _Missing("a socket-1 domain has fewer than 3 launches")
    ok = bool((abs(s1.ratio - 1) <= b["threshold"]).all())
    shown = ", ".join(f"{r.domain} {r.gbs:.0f} ({r.ratio:.3f})" for r in s1.itertuples())
    return _Outcome(f"{shown} GB/s against s0d0", HELD if ok else FAILED, ok,
                    "every domain within 5%" if ok else "a domain beyond 5%")


def _g2(c, t, b):
    matrix = t.get("q4b")
    pairs = matrix[matrix.offset.gt(0)] if matrix is not None and len(matrix) else pd.DataFrame()
    if len(pairs) < 12 or (pairs.launches < MINIMUM_LAUNCHES).any():
        raise _Missing(f"{len(pairs)} of 12 cross-tile pairs with 3 launches")
    spread = pairs.gbs.max() / pairs.gbs.min()
    in_range = bool(pairs.ratio.between(*b["ratio"]).all())
    return _Outcome(f"max/min {spread:.3f} ({pairs.gbs.min():.0f}–{pairs.gbs.max():.0f} GB/s); ratios to local "
                    f"{pairs.ratio.min():.2f}–{pairs.ratio.max():.2f}", HELD if spread >= b["spread"] else FAILED,
                    in_range, "the pair matters" if spread >= b["spread"] else "the pairs read alike (< 1.10)",
                    miss=_misses({f"{r.reader} → tile {r.target_tile}": r.ratio for r in pairs.itertuples()}, b["ratio"]))


def _g3(c, t, b):
    table = t.get("q6b")
    if table is None or table.empty:
        raise _Missing("tile latency not measured yet")
    tiles = table[table.offset.ge(2)]
    if (tiles.launches < MINIMUM_LAUNCHES).any() or tiles.delta_ns.isna().any():
        raise _Missing("tile latency or its local reference incomplete")
    ok_delta = bool(tiles.delta_ns.between(*b["delta"]).all())
    spread = table[table.offset.ge(1)].groupby("tier").latency_ns.agg(lambda v: v.max() - v.min())
    ok_tiles = bool((spread <= b["tiles"]).all())
    shown = "; ".join(f"{r.target} {r.delta_ns:+.1f} ns" for r in tiles.itertuples())
    ok = ok_delta and ok_tiles
    return _Outcome(f"{shown}; tile spread {', '.join(f'{k.upper()} {v:.1f} ns' for k, v in spread.items())}",
                    HELD if ok else FAILED, ok, "inside the range" if ok else
                    ("a tile outside +5–25 ns" if not ok_delta else "tiles more than 10 ns apart"))


def _g4(c, t, b):
    table = t.get("q4b_all")
    if table is None or table.empty or (table.launches < MINIMUM_LAUNCHES).any():
        raise _Missing("all-domain cross-tile reads not measured yet")
    ok = bool(table.ratio.between(*b["ratio"]).all())
    shown = "; ".join(f"tile + {r.offset}: {r.gbs:.0f} GB/s = {r.ratio:.3f} × {r.anchor_gbs:.0f}" for r in table.itertuples())
    return _Outcome(shown, HELD if ok else FAILED, ok, "inside the range" if ok else "outside 0.55–0.80")


def _g5(c, t, b):
    row = _gname(c, "gplace_read_both_k14_d1_random")
    ddr = _local_domain(c, 0, 0, "ddr")
    if ddr is None:
        raise _Missing("local DDR read not measured yet")
    share = 1 - float(row["hbm_page_share"]) if _present(row.get("hbm_page_share")) else math.nan
    ratio = row["gbs"] / ddr["gbs"]
    ok = share >= b["pages"] and abs(ratio - 1) <= b["rate"]
    return _Outcome(f"{share:.1%} of pages on DDR; {row['gbs']:.0f} GB/s = {ratio:.3f} × local DDR {ddr['gbs']:.0f}",
                    HELD if ok else FAILED, ok, "pages on DDR, DDR rate" if ok else "pages or rate not as stated")


def _g6(c, t, b):
    row, local = _gname(c, "gplace_read_hbm_interleave_hd_k14_d1_random"), _need(c, "snc4", ("Q1", "Q3"), kind="read", **DOMAIN_HBM)
    return _ratio_outcome(f"{row['gbs']:.0f} GB/s vs local HBM {local['gbs']:.0f}", row["gbs"] / local["gbs"], b["ratio"])


def _g7(c, t, b):
    local = _need(c, "snc4", ("Q1", "Q3"), kind="read", **DOMAIN_HBM)
    parts, oks, misses, ddr_share, local_share = [], [], [], {}, {}
    for gib, bounds in ((12, (1 - b["g12"], 1 + b["g12"])), (20, b["g20"]), (28, b["g28"])):
        row = _gname(c, f"gplace_read_hbm_spill{gib}_k14_d1_random")
        ratio = row["gbs"] / local["gbs"]
        oks.append(_within(ratio, bounds))
        if not oks[-1]:
            misses.append(f"{gib} GiB {_miss(ratio, bounds)}")
        ddr_share[gib] = 1 - float(row["hbm_page_share"]) if _present(row.get("hbm_page_share")) else math.nan
        local_share[gib] = _num(row.get("local_hbm_page_share"))
        parts.append(f"{gib} GiB {row['gbs']:.0f} GB/s = {ratio:.3f} × local; pages {node_gib_text(row)}")
    fits = local_share[12] is not None and local_share[12] >= 0.95
    spills = all(ddr_share[g] > 0.01 for g in (20, 28))
    holds = fits and spills
    if holds:
        reason = "12 GiB on the local HBM node; 20 and 28 GiB spill to DDR"
    elif not spills:
        reason = ("20 and 28 GiB spill to the next tile's HBM, not to DDR (" + ", ".join(
            f"{g} GiB {ddr_share[g]:.0%} on DDR" for g in (20, 28)) + ")")
    else:
        reason = "12 GiB does not fit on the local HBM node"
    return _Outcome("; ".join(parts), HELD if holds else FAILED, all(oks), reason, miss="; ".join(misses) or None)


def node_gib_text(row: Mapping[str, Any]) -> str:
    """Where a launch's pages went, in GiB per NUMA node (measured): "N8 15.97 GiB, N9 4.03 GiB"."""

    shares, total = row.get("node_share") or {}, _num(row.get("pages_gib"))
    if not shares or not total:
        return "not recorded"
    return ", ".join(f"N{k} {v * total:.2f} GiB" for k, v in sorted(shares.items(), key=lambda kv: int(kv[0])) if v)


def _g8(c, t, b):
    row, local = _gname(c, "gplace_read_hbm_two20_k14_d1_random"), _need(c, "snc4", ("Q1", "Q3"), kind="read", **DOMAIN_HBM)
    return _ratio_outcome(f"{row['gbs']:.0f} GB/s vs local {local['gbs']:.0f}", row["gbs"] / local["gbs"], b["ratio"])


def _g9(c, t, b):
    row = _gname(c, "gplace_read_hbm_ft56_s0_random")
    anchor = _block_anchor(c, "gplace")
    if anchor is None:
        raise _Missing("no anchor")
    ratio = row["gbs"] / anchor["gbs"]
    shares = row.get("node_share") or {}
    hbm = {k: v for k, v in shares.items() if v and v > 0.01}
    pages_ok = len(hbm) == 4 and all(abs(v / 0.25 - 1) <= b["pages"] for v in hbm.values())
    ok = abs(ratio - 1) <= b["rate"] and pages_ok
    shown = ", ".join(f"N{k} {v:.1%}" for k, v in sorted(hbm.items(), key=lambda kv: int(kv[0])))
    return _Outcome(f"{row['gbs']:.0f} GB/s = {ratio:.3f} × anchor {anchor['gbs']:.0f}; pages {shown}",
                    HELD if ok else FAILED, ok, "rate and spread as stated" if ok else "rate or page spread off")


def _g10(c, t, b):
    row = _gname(c, "gplace_read_hbm_one56_s0_random")
    ok = _within(row["gbs"], b["gbs"])
    return _Outcome(f"{_fmt(row)}", HELD if ok else FAILED, ok, "inside 250–400" if ok else "outside 250–400")


def _g11(c, t, b):
    row, anchor = _gname(c, "gplace_read_ddr_local56_s0_random"), _block_anchor(c, "gplace")
    if anchor is None:
        raise _Missing("no anchor")
    ddr = 1 - float(row["hbm_page_share"]) if _present(row.get("hbm_page_share")) else math.nan
    out = _ratio_outcome(f"{row['gbs']:.0f} GB/s vs anchor {anchor['gbs']:.0f}; {ddr:.0%} of pages on DDR",
                         row["gbs"] / anchor["gbs"], b["ratio"])
    if not ddr >= 0.95:
        out.verdict, out.reason = FAILED, "pages not on DDR"
    return out


def _g12(c, t, b):
    row, ft56 = _gname(c, "gplace_read_hbm_ft112_random"), _gname(c, "gplace_read_hbm_ft56_s0_random")
    return _ratio_outcome(f"{row['gbs']:.0f} GB/s vs 56-thread {ft56['gbs']:.0f}", row["gbs"] / ft56["gbs"], b["ratio"])


def _g13(c, t, b):
    row, ft56 = _gname(c, "gplace_read_hbm_ft56_48g_s0_random"), _gname(c, "gplace_read_hbm_ft56_s0_random")
    ratio = row["gbs"] / ft56["gbs"]
    return _ratio_outcome(f"48 GiB {row['gbs']:.0f} GB/s vs 8 GiB {ft56['gbs']:.0f}", ratio, (1 - b["rate"], 1 + b["rate"]))


def _g14(c, t, b):
    local = _need(c, "snc4", ("Q1", "Q3"), kind="read", **DOMAIN_HBM)
    rows = [_gname(c, f"ghybrid_read_h{h:02d}_k14_d1_random") for h in (12, 13)]
    ratios = [r["gbs"] / local["gbs"] for r in rows]
    ok = all(_within(r, b["ratio"]) for r in ratios)
    return _Outcome(", ".join(f"h = {h}: {r['gbs']:.0f} GB/s = {q:.3f} ×" for h, r, q in zip((12, 13), rows, ratios))
                    + f" HBM-only {local['gbs']:.0f}", HELD if ok else FAILED, ok,
                    "inside 0.90–1.00" if ok else "outside 0.90–1.00")


def _g15(c, t, b):
    anchor = _block_anchor(c, "ghybrid")
    if anchor is None:
        raise _Missing("no anchor")
    ratios = {h: _gname(c, f"ghybrid_read_h{h:02d}_k14_d4_random")["gbs"] / anchor["gbs"] for h in (7, 10, 12, 13)}
    best = max(ratios.values())
    in_range = _within(best, b["best"]) and ratios[7] < b["h7"]
    holds = best < 1 + THRESHOLD
    return _Outcome(", ".join(f"h = {h}: {r:.3f}" for h, r in ratios.items()) + f" × anchor {anchor['gbs']:.0f} GB/s",
                    HELD if holds else FAILED, in_range,
                    "no split beats the anchor by 5%" if holds else "a split beats the anchor by ≥ 5%",
                    miss="; ".join(m for m in (_miss(best, b["best"]) and f"best {_miss(best, b['best'])}",
                                               None if ratios[7] < b["h7"] else
                                               f"h = 7 at {ratios[7]:.3f}, {ratios[7] - b['h7']:.3f} above 0.85") if m)
                    or None)


#: Q1c: the one-domain local DDR read, k cores, from q1 (k = 1, 2, 4, 7, 10, 14) and ghybrid (k = 3, 5, 6, and
#: k = 4 with THP off).
Q1C_CASES = {1: "q1_read_ddr_k01_d1_random", 2: "q1_read_ddr_k02_d1_random", 3: "ghybrid_read_ddr_k03_d1_random",
             4: "q1_read_ddr_k04_d1_random", 5: "ghybrid_read_ddr_k05_d1_random", 6: "ghybrid_read_ddr_k06_d1_random",
             7: "q1_read_ddr_k07_d1_random", 10: "q1_read_ddr_k10_d1_random", 14: "q1_read_ddr_k14_d1_random"}
Q1C_THP_OFF = "ghybrid_read_ddr_k04_d1_thpoff_random"
#: §3.2's basis for "about 34 lines in flight per core" (18.7 GB/s per core at k ≤ 2): 116 ns is Quadrant's idle
#: local DDR latency, used only when the SNC4 one (:data:`Q1C_IDLE_CASE`) is not measured.
Q1C_IDLE_NS = 116.0
#: The measured SNC4 idle local DDR latency (one dependent-load chaser on s0d0, no neighbours, block q6).
Q1C_IDLE_CASE = "q6_latency_local_ddr_n00"
LINE_BYTES = 64
Q1C_COLUMNS = ["k", "thp", "name", "block", "launches", "gbs", "low", "high", "gbs_per_core", "added_per_core",
               "lines_per_core", "effective_latency_ns", "idle_ns", "idle_basis", "note", "status"]
#: The q1c ``note``: what the effective latency is at the calibration points and elsewhere.
Q1C_CALIBRATED = ("calibration point: lines_per_core is set so that k = 1 and 2 average idle_ns, so "
                  "this value is idle_ns by construction")
Q1C_ASSUMED = "assumes constant lines in flight per core (estimated); not a measured latency"
#: The q6 case whose loaded DDR latency is held against the Little's-law reading.
Q1C_LOADED_CASE = "q6_latency_local_ddr_n04"


def q1c_table(cases: pd.DataFrame, idle_ns: float | None = None) -> pd.DataFrame:
    """Q1c: the one-domain DDR read at k = 1…7, 10, 14 (and k = 4 with THP off), so the step shows.

    ``gbs_per_core`` and ``added_per_core`` (GB/s per core added since the previous k) are derived from the
    measured rates. ``lines_per_core`` (estimated) is the concurrency of one core from Little's law at k ≤ 2,
    rate × ``idle_ns`` / 64 B; ``effective_latency_ns`` (derived) is then lines × 64 B / per-core rate at each
    k, the latency the cores would see at that concurrency if each core kept the same number of lines in
    flight (the assumption; ``note``). At k ≤ 2 it averages ``idle_ns`` by construction. ``idle_ns`` is the measured SNC4 idle local DDR
    latency (:data:`Q1C_IDLE_CASE`, read from ``cases``) unless given; without it §3.2's Quadrant 116 ns, and
    ``idle_basis`` says which. A case not yet measured shows "no data yet".
    """

    basis = "given"
    if idle_ns is None:
        idle = _snc4(cases, name=Q1C_IDLE_CASE) if cases is not None and len(cases) else pd.DataFrame()
        if len(idle) and _num(idle.iloc[0].get("latency_ns")):
            idle_ns, basis = float(idle.iloc[0]["latency_ns"]), f"measured SNC4 idle local DDR ({Q1C_IDLE_CASE})"
        else:
            idle_ns, basis = Q1C_IDLE_NS, "§3.2's Quadrant idle local DDR (SNC4 not measured)"
    rows = []
    for k, name in [*Q1C_CASES.items(), (4, Q1C_THP_OFF)]:
        hit = _snc4(cases, name=name)
        thp = "off" if name == Q1C_THP_OFF else "default"
        if hit.empty or not _present(hit.iloc[0].gbs):
            rows.append(dict(k=k, thp=thp, name=name, block=name.split("_")[0], status="no data yet"))
            continue
        r = hit.iloc[0]
        rows.append(dict(k=k, thp=thp, name=name, block=r.get("block"), launches=r["launches"], gbs=r["gbs"],
                         low=r["low"], high=r["high"], gbs_per_core=r["gbs"] / k,
                         status="measured" if r["rankable"] else f"{r['launches']} launches (3 needed)"))
    frame = pd.DataFrame(rows, columns=Q1C_COLUMNS)
    base = frame[frame.k.le(2) & frame.thp.eq("default") & frame.gbs_per_core.notna()]
    lines = float(base.gbs_per_core.astype(float).mean()) * idle_ns / LINE_BYTES if len(base) else math.nan
    frame["lines_per_core"] = lines
    frame["effective_latency_ns"] = lines * LINE_BYTES / frame.gbs_per_core.astype(float)
    frame["idle_ns"], frame["idle_basis"] = idle_ns, basis
    frame["note"] = [None if pd.isna(g) else Q1C_CALIBRATED if (k <= 2 and thp == "default") else Q1C_ASSUMED
                     for k, thp, g in zip(frame.k, frame.thp, frame.gbs_per_core)]
    measured = frame[frame.thp.eq("default") & frame.gbs.notna()].sort_values("k")
    previous = None
    for index, r in measured.iterrows():
        if previous is not None:
            frame.loc[index, "added_per_core"] = (r.gbs - previous.gbs) / (r.k - previous.k)
        previous = r
    return frame


#: Q1c context: the members that read DDR with 4 cores on one domain, in any SNC4 block.
Q1C_CONTEXT_CORES = 4
Q1C_CONTEXT_COLUMNS = ["name", "block", "member", "cpus", "domain", "memory", "other_active", "gbs", "launches", "status"]
#: The G16/G17 sentence on the reader-count question (measured).
Q1C_NEIGHBOUR_NOTE = ("the q6 neighbour set (4 readers on CPUs 1–4 plus a chaser on CPU 0) reads {gbs:.1f}, so the "
                      "step is not a function of the reader count alone; mechanism and harness role unexplained")
#: Appended to it once gddr (section 3.3) has measured the same readers alone and the 0–3 control.
Q1D_PLACEMENT_NOTE = ("; gddr: the same 4 readers on CPUs 1–4 alone read {alone:.1f} and CPUs 0–3 {control:.1f}, so the "
                      "CPU set, not the chaser, sets the rate (G18, G19); its mechanism is not measured")


def _cpu_text(cpus: Sequence[int]) -> str:
    """``[0, 1, 2, 3, 7]`` -> ``"0–3, 7"``."""

    out, run = [], []
    for cpu in sorted(int(c) for c in cpus):
        if run and cpu == run[-1] + 1:
            run.append(cpu)
            continue
        if run:
            out.append(f"{run[0]}–{run[-1]}" if len(run) > 1 else str(run[0]))
        run = [cpu]
    if run:
        out.append(f"{run[0]}–{run[-1]}" if len(run) > 1 else str(run[0]))
    return ", ".join(out)


#: The SNC4-only blocks run for the gap questions (§3.1).
GAP_BLOCKS = ("gtile", "gplace", "ghybrid")
NEEDED_COUNT_COLUMNS = ["count", "cases_needed", "breakdown", "rule"]


def needed_counts_table(comparison: pd.DataFrame, cases: pd.DataFrame,
                        reference: pd.DataFrame | None) -> pd.DataFrame:
    """The Quadrant runs a comparison still needs, as counts of distinct SNC4 case names (derived).

    * ``no_reference``: comparison rows with verdict "no reference", alias rows (``same_as``) left out;
    * ``cross_tile_no_reference``: of those, the cross-tile cases (memory role ``tile_*``, or ``tile1_*``…
      ``tile3_*`` for the gtile offsets);
    * ``gap_not_in_reference``: SNC4 cases of the gap blocks (:data:`GAP_BLOCKS`, aliases left out) whose name
      is not a ``snc4_case`` of ``quadrant_reference.csv``;
    * ``one_launch_reference``: comparison rows whose Quadrant reference has fewer than 3 launches.
    """

    if comparison is None or comparison.empty or cases is None or cases.empty:
        return pd.DataFrame(columns=NEEDED_COUNT_COLUMNS)
    snc4 = cases[cases["mode"].eq("snc4")]
    block = dict(zip(snc4.name, snc4.block))
    role = dict(zip(snc4.name, snc4.mem_role))
    own = comparison[comparison.same_as.isna()] if "same_as" in comparison else comparison
    none = sorted(set(own[own.verdict.eq(VERDICT_NO_REFERENCE)].name))
    tile = [n for n in none if any(part.startswith("tile") for part in str(role.get(n) or "").split("+"))]
    listed = set(reference["snc4_case"]) if reference is not None and "snc4_case" in reference else set()
    gap = snc4[snc4.block.isin(GAP_BLOCKS) & (snc4.same_as.isna() if "same_as" in snc4 else True)]
    unlisted = sorted(set(gap.name) - listed)
    few = sorted(set(comparison[comparison.verdict.map(is_few_reference)].name))

    def by_block(names):
        counts = pd.Series([block.get(n) for n in names]).value_counts()
        return ", ".join(f"{b} {n}" for b, n in counts.items())

    rows = [
        dict(count="no_reference", cases_needed=len(none), breakdown=by_block(none),
             rule="distinct SNC4 cases with no Quadrant reference, alias rows left out"),
        dict(count="cross_tile_no_reference", cases_needed=len(tile), breakdown=by_block(tile),
             rule="of those, cross-tile cases (memory role tile_* or tile<offset>_*)"),
        dict(count="gap_not_in_reference", cases_needed=len(unlisted), breakdown=by_block(unlisted),
             rule="gap-block cases (gtile, gplace, ghybrid; aliases left out) not listed in quadrant_reference.csv"),
        dict(count="one_launch_reference", cases_needed=len(few), breakdown=by_block(few),
             rule="cases whose Quadrant reference has fewer than 3 launches (verdict 'reference has n launch(es)')"),
    ]
    return pd.DataFrame(rows, columns=NEEDED_COUNT_COLUMNS)


def q1c_little_check(cases: pd.DataFrame, q1c: pd.DataFrame) -> dict[str, float] | None:
    """The q6 loaded DDR latency against the Q1c Little's-law reading (None without both).

    4 readers on CPUs 1–4 with a dependent-load chaser on CPU 0 (:data:`Q1C_LOADED_CASE`): the chaser's
    latency (measured), the readers' rate (measured) and per-core rate (derived), the latency the constant-lines
    reading gives at that per-core rate, and the per-core rate it gives at the measured latency (estimated).
    """

    hit = _snc4(cases, name=Q1C_LOADED_CASE) if cases is not None and len(cases) else pd.DataFrame()
    lines = _num(q1c.lines_per_core.iloc[0]) if q1c is not None and len(q1c) and "lines_per_core" in q1c else None
    if hit.empty or lines is None:
        return None
    r = hit.iloc[0]
    rates = r.get("member_gbs") if isinstance(r.get("member_gbs"), Mapping) else {}
    cpus = r.get("member_cpus") if isinstance(r.get("member_cpus"), Mapping) else {}
    readers = {k: v for k, v in rates.items() if "_read_" in str(k) and _present(v)}
    if not readers or not _num(r.get("latency_ns")):
        return None
    gbs = float(sum(readers.values()))
    n = sum(len(cpus.get(k) or []) for k in readers) or int(r.get("neighbours") or 0)
    per_core = gbs / n
    latency = float(r["latency_ns"])
    return dict(latency_ns=latency, gbs=gbs, readers=n, gbs_per_core=per_core, lines_per_core=lines,
                little_latency_ns=lines * LINE_BYTES / per_core, little_gbs_per_core=lines * LINE_BYTES / latency)


def q1c_context_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Every SNC4 measurement of 4 cores reading DDR on one domain (useful GB/s of that member, measured).

    One row per member: its CPUs, its domain, the memory it reads (the domain's own DDR, or a tile neighbour's),
    and the other active cores on that domain in the same case (``other_active``), so the reader count can be
    held against what else ran beside it. Smoke and check blocks are not in ``cases``.
    """

    if cases is None or cases.empty or "member_cpus" not in cases:
        return pd.DataFrame(columns=Q1C_CONTEXT_COLUMNS)
    rows = []
    for _, case in cases[cases["mode"].eq("snc4")].iterrows():
        cpus = case.get("member_cpus") if isinstance(case.get("member_cpus"), Mapping) else {}
        rates = case.get("member_gbs") if isinstance(case.get("member_gbs"), Mapping) else {}
        for member, member_cpus in cpus.items():
            match = re.match(r"^(s\d+d\d+)_read_((?:local|tile)_ddr)$", str(member))
            if not match or len(member_cpus) != Q1C_CONTEXT_CORES or not _present(rates.get(member)):
                continue
            domain, role = match.groups()
            others = [f"{_cpu_text(v)} ({other.split('_', 1)[1].replace('_', ' ')})"
                      for other, v in cpus.items() if other != member and str(other).startswith(f"{domain}_") and v]
            rows.append(dict(name=case["name"], block=case.get("block"), member=member, cpus=_cpu_text(member_cpus),
                             domain=domain, memory="own DDR" if role == "local_ddr" else "tile neighbour's DDR",
                             other_active="; ".join(others) or "none", gbs=float(rates[member]),
                             launches=case.get("launches"),
                             status="measured" if case.get("rankable") else f"{case.get('launches')} launches (3 needed)"))
    if not rows:
        return pd.DataFrame(columns=Q1C_CONTEXT_COLUMNS)
    return pd.DataFrame(rows, columns=Q1C_CONTEXT_COLUMNS).sort_values(["block", "name", "member"]).reset_index(drop=True)


def _neighbour_note(c) -> str:
    """The q6 neighbour set's DDR rate against the step (empty when q6 is not measured)."""

    hit = _snc4(c, name="q6_latency_local_ddr_n04")
    if hit.empty:
        return ""
    rates = hit.iloc[0].get("member_gbs")
    gbs = _num(rates.get("s0d0_read_local_ddr")) if isinstance(rates, Mapping) else None
    if gbs is None:
        return ""
    note = "; " + Q1C_NEIGHBOUR_NOTE.format(gbs=gbs)
    try:
        note = note.replace("; mechanism and harness role unexplained", "") + Q1D_PLACEMENT_NOTE.format(
            alone=_q1d(c, "c01"), control=_q1d(c, "c00"))
    except _Missing:
        pass
    return note


def _g16(c, t, b):
    def gbs(k):
        return float(_gname(c, Q1C_CASES[k])["gbs"])

    rates = {k: gbs(k) for k in (2, 3, 4, 5, 6, 7, 10, 14)}
    per_core = {k: v / k for k, v in rates.items()}
    saturation = max(rates[7], rates[10], rates[14])
    drop = per_core[4] < (1 - THRESHOLD) * per_core[2]
    steps = []
    for k0, k1 in ((4, 5), (5, 6), (6, 7)):
        # "until the domain's 2 channels saturate": a step that ends at saturation is capped by it, not counted.
        if rates[k1] >= b["saturated"] * saturation:
            break
        steps.append((k1, rates[k1] - rates[k0]))
    about = all(_within(d, b["step"]) for _, d in steps) and bool(steps)
    if not steps:  # saturated in the first step: that step is the evidence
        steps = [(5, rates[5] - rates[4])]
    # The rule frozen before the data (04cf21f): the statement is the drop and the step of about 10 GB/s per core,
    # 8-12 as set before ghybrid ran; the frozen k ranges are the numeric part.
    holds = drop and about
    in_range = all(_within(rates[k], b[f"k{k}"]) for k in (3, 5, 6))
    measured = (", ".join(f"k = {k}: {rates[k]:.1f}" for k in (2, 3, 4, 5, 6, 7)) + f" GB/s (saturation "
                f"{saturation:.1f}); per core k = 2 {per_core[2]:.1f}, k = 4 {per_core[4]:.1f}; added per core "
                + ", ".join(f"to k = {k} {d:+.1f}" for k, d in steps) + " GB/s" + _neighbour_note(c))
    step_text = "/".join(f"{d:+.1f}" for _, d in steps)
    if not drop:
        reason = "the per-core rate does not drop by 5% between k = 2 and k = 4"
    elif about:
        reason = "per-core rate drops from k = 2 to 4 and each core adds 8–12 GB/s from k = 4 until saturation"
    else:
        reason = f"per-core step {step_text} against about 10 (8–12, set before ghybrid)"
    misses = [f"k = {k} {m}" for k in (3, 5, 6) if (m := _miss(rates[k], b[f"k{k}"], "GB/s", 1))]
    if not about:
        misses.append("an added core gives " + ", ".join(f"{d:+.1f}" for _, d in steps)
                      + " GB/s from k = 4 until saturation, not about 10 (8–12, the band set before ghybrid ran)")
    return _Outcome(measured, HELD if holds else FAILED, in_range, reason, miss="; ".join(misses) or None)


def _g17(c, t, b):
    off = _gname(c, Q1C_THP_OFF)
    on = _gname(c, Q1C_CASES[4])
    ratio = float(off["gbs"]) / float(on["gbs"])
    holds = abs(ratio - 1) < b["rate"]
    return _Outcome(f"k = 4 THP off {_fmt(off)} against q1's {_fmt(on)}; ratio {ratio:.3f}" + _neighbour_note(c),
                    HELD if holds else FAILED, holds,
                    "within 5%: the step does not depend on the page size" if holds
                    else "THP off moves the k = 4 rate by 5% or more")


#: Q1d (block gddr): four readers on s0d0's local DDR, by CPU set and by the chase beside them.  Key: (reader
#: CPUs, chase CPU, chase memory); the two controls repeat q1's and q6's cases (``control_of``).
Q1D_CASES = {
    "c00": "gddr_read_ddr_c00_k04_d1_random",
    "c01": "gddr_read_ddr_c01_k04_d1_random",
    "c10": "gddr_read_ddr_c10_k04_d1_random",
    "c01_chase00ddr": "gddr_read_ddr_c01_k04_chase00ddr",
    "c00_chase04ddr": "gddr_read_ddr_c00_k04_chase04ddr",
    "c01_chase00hbm": "gddr_read_ddr_c01_k04_chase00hbm",
    "c00_chase14ddr": "gddr_read_ddr_c00_k04_chase14ddr",
}
#: The earlier measurement each control repeats (same CPUs, nodes and kernels).
Q1D_EARLIER = {"c00": "q1_read_ddr_k04_d1_random", "c01_chase00ddr": "q6_latency_local_ddr_n04"}
Q1D_READER = "s0d0_read_local_ddr"
Q1D_COLUMNS = ["key", "name", "readers", "chase", "launches", "gbs", "low", "high", "ratio_control", "ratio_alone",
               "chase_ns", "ctrl_gbs", "uncore_ghz", "pkg_w", "earlier", "earlier_gbs", "ratio_earlier", "status"]


def _reader_gbs(row: Mapping[str, Any]) -> float | None:
    """The useful GB/s of the DDR readers of a Q1d case (the member, not a chase)."""

    rates = row.get("member_gbs")
    if isinstance(rates, Mapping) and _present(rates.get(Q1D_READER)):
        return float(rates[Q1D_READER])
    return _num(row.get("gbs"))


def _chase_text(row: Mapping[str, Any]) -> str:
    cpus = row.get("member_cpus") if isinstance(row.get("member_cpus"), Mapping) else {}
    chase = [(m, v) for m, v in cpus.items() if "_latency_" in str(m)]
    if not chase:
        return "none"
    member, v = chase[0]
    domain, role = str(member).split("_latency_", 1)
    return f"CPU {_cpu_text(v)}, {domain}'s {role.replace('local_', '').upper()}"


def q1d_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q1d (block gddr): the 4 DDR readers' useful GB/s per case (measured), against the in-block 0–3 control
    (``ratio_control``) and against the same readers alone (``ratio_alone``; derived), with the chase's loaded
    latency and the socket-0 controller rate, uncore clock and package power of the case (measured)."""

    if cases is None or cases.empty:
        return pd.DataFrame(columns=Q1D_COLUMNS)
    rows = {}
    for key, name in Q1D_CASES.items():
        hit = _snc4(cases, name=name)
        if hit.empty:
            continue
        r = hit.iloc[0]
        cpus = r.get("member_cpus") if isinstance(r.get("member_cpus"), Mapping) else {}
        rows[key] = dict(key=key, name=name, readers=_cpu_text(cpus.get(Q1D_READER, [])), chase=_chase_text(r),
                         launches=r.get("launches"), gbs=_reader_gbs(r), low=r.get("low"), high=r.get("high"),
                         chase_ns=_num(r.get("latency_ns")), ctrl_gbs=_num(r.get("ctrl_gbs_s0", r.get("ctrl_gbs"))),
                         uncore_ghz=_num(r.get("uncore_ghz_s0", r.get("uncore_ghz"))),
                         pkg_w=_num(r.get("pkg_w_s0", r.get("pkg_w"))),
                         status="measured" if r.get("rankable") else f"{r.get('launches')} launches (3 needed)")
        earlier = Q1D_EARLIER.get(key)
        if earlier:
            prior = _snc4(cases, name=earlier)
            gbs = _reader_gbs(prior.iloc[0]) if not prior.empty else None
            rows[key].update(earlier=earlier, earlier_gbs=gbs)
    if not rows:
        return pd.DataFrame(columns=Q1D_COLUMNS)
    frame = pd.DataFrame(list(rows.values()), columns=Q1D_COLUMNS)
    control = rows.get("c00", {}).get("gbs")
    frame["ratio_control"] = frame.gbs / control if control else math.nan
    alone = {"c00": rows.get("c00", {}).get("gbs"), "c01": rows.get("c01", {}).get("gbs")}
    frame["ratio_alone"] = [g / alone[k[:3]] if alone.get(k[:3]) else math.nan for k, g in zip(frame.key, frame.gbs)]
    frame["ratio_earlier"] = frame.gbs / pd.to_numeric(frame.earlier_gbs, errors="coerce")
    return frame


def _q1d(c, key: str) -> float:
    return float(_reader_gbs(_gname(c, Q1D_CASES[key])))


def _g18(c, t, b):
    control = _q1d(c, "c00")
    ratios = {cpus: _q1d(c, key) / control for cpus, key in (("1–4", "c01"), ("10–13", "c10"))}
    ok = all(_within(r, b["ratio"]) for r in ratios.values())
    return _Outcome(", ".join(f"{cpus} alone {r * control:.1f} GB/s = {r:.3f} ×" for cpus, r in ratios.items())
                    + f" the 0–3 control {control:.1f}", HELD if ok else FAILED, ok,
                    "every placement within 5% of CPUs 0–3" if ok else
                    "a placement differs from CPUs 0–3 by 5% or more: the CPU set matters")


def _g19(c, t, b):
    control = _q1d(c, "c00")
    q6, moved = _q1d(c, "c01_chase00ddr") / control, _q1d(c, "c00_chase04ddr") / control
    holds = q6 >= b["lift"] and moved >= b["lift"]
    in_range = _within(q6, b["q6"]) and _within(moved, b["moved"])
    if holds:
        reason = "a local-DDR chase lifts the readers by ≥ 20% on CPU 0 and on CPU 4"
    elif q6 >= b["lift"]:
        reason = "the q6 control lifts, but the chase moved to CPU 4 does not lift CPUs 0–3 by 20%"
    else:
        reason = "the q6 control does not reproduce a 20% lift"
    misses = [m for m in (_miss(q6, b["q6"]) and f"q6 control {_miss(q6, b['q6'])}",
                          _miss(moved, b["moved"]) and f"chase on CPU 4 {_miss(moved, b['moved'])}") if m]
    return _Outcome(f"1–4 with a DDR chase on CPU 0 {q6 * control:.1f} GB/s = {q6:.3f} ×; 0–3 with a DDR chase on "
                    f"CPU 4 {moved * control:.1f} = {moved:.3f} × the 0–3 control {control:.1f}",
                    HELD if holds else FAILED, in_range, reason, miss="; ".join(misses) or None)


def _no_lift(text: str, ratio: float, bounds: Sequence[float], what: str) -> _Outcome:
    """"Does not lift": held inside the range, partly held below it (no lift, a drop), failed above it."""

    holds = ratio < bounds[1]
    ok = _within(ratio, bounds)
    reason = (f"{what} does not lift the readers" if ok else
              f"{what} does not lift the readers but lowers them by more than 5%" if holds else
              f"{what} lifts the readers by 5% or more")
    return _Outcome(f"{text}; ratio {ratio:.3f}", HELD if holds else FAILED, ok, reason, miss=_miss(ratio, bounds))


def _g20(c, t, b):
    alone, hbm = _q1d(c, "c01"), _q1d(c, "c01_chase00hbm")
    return _no_lift(f"1–4 with an HBM chase on CPU 0 {hbm:.1f} GB/s against 1–4 alone {alone:.1f}", hbm / alone,
                    b["ratio"], "an HBM chase")


def _g21(c, t, b):
    control, other = _q1d(c, "c00"), _q1d(c, "c00_chase14ddr")
    return _no_lift(f"0–3 with a chase on CPU 14 (s0d1's DDR) {other:.1f} GB/s against the 0–3 control {control:.1f}",
                    other / control, b["ratio"], "a chase on another domain's DDR")


#: Q1e (block gsweep): one domain's local DDR read by CPU set (docs/TWO_MODES.md section 3.4).
SWEEP_NAME = re.compile(r"^gsweep_read_ddr_(s\d+d\d+)_c(\d\d)_k(\d\d)(?:_s(\d+))?$")
#: The classes of a 3- or 4-reader set (the thresholds frozen in G23 and G25, GB/s).
SWEEP_CAP, SWEEP_OPEN = 42.0, 52.0
Q1E_COLUMNS = ["name", "domain", "cpus", "k", "stride", "launches", "gbs", "low", "high", "per_core", "set_class",
               "group_counts", "ctrl_gbs", "uncore_ghz", "earlier", "earlier_gbs", "ratio_earlier", "status"]


def sweep_groups(q1e: pd.DataFrame, cpus: int = 14) -> list[list[int]] | None:
    """The groups of consecutive CPUs (domain-relative ids) that explain s0d0's 3-reader windows (derived, after
    the data): a window of three is capped exactly when its CPUs lie in one group.  Every split of 0..cpus-1 into
    runs is tried; the result is the one split that fits, or None when none or several do (or data are missing)."""

    if q1e is None or q1e.empty:
        return None
    triples = q1e[q1e.domain.eq("s0d0") & q1e.k.eq(3) & q1e.stride.eq(1)]
    capped = {}
    for r in triples.itertuples():
        capped[int(str(r.cpus).split("–")[0])] = r.set_class == "capped"
    if sorted(capped) != list(range(cpus - 2)) or any(r.set_class == "between" for r in triples.itertuples()):
        return None
    fits = []
    for cuts in range(2 ** (cpus - 1)):
        label = [0]
        for i in range(cpus - 1):
            label.append(label[-1] + ((cuts >> i) & 1))
        if all((label[a] == label[a + 2]) == capped[a] for a in capped):
            fits.append(label)
    if len(fits) != 1:
        return None
    groups: dict[int, list[int]] = {}
    for cpu, g in enumerate(fits[0]):
        groups.setdefault(g, []).append(cpu)
    return list(groups.values())


def _group_counts(cpus: Sequence[int], groups: list[list[int]] | None, first_cpu: int) -> str:
    """How many of ``cpus`` fall in each group, largest first ("3+1"), with domain-relative group ids."""

    if not groups or not cpus:
        return "—"
    where = {cpu + first_cpu: i for i, g in enumerate(groups) for cpu in g}
    counts: dict[int, int] = {}
    for cpu in cpus:
        if cpu not in where:
            return "—"
        counts[where[cpu]] = counts.get(where[cpu], 0) + 1
    return "+".join(str(n) for n in sorted(counts.values(), reverse=True))


def _set_class(k: int, gbs: float | None) -> str:
    if k < 3 or gbs is None or not math.isfinite(gbs):
        return "—"
    return "capped" if gbs <= SWEEP_CAP else "open" if gbs >= SWEEP_OPEN else "between"


def q1e_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q1e (block gsweep): the useful GB/s of each CPU set reading its domain's local DDR (measured), per core
    (derived), its class for 3 and 4 readers (capped ≤ 42, open ≥ 52 GB/s, the frozen thresholds), and the
    earlier launch a control repeats (``earlier``)."""

    from hwbench.two_modes import SWEEP_CONTROLS

    if cases is None or cases.empty:
        return pd.DataFrame(columns=Q1E_COLUMNS)
    sweep = cases[cases["mode"].eq("snc4") & cases["name"].astype(str).str.match(SWEEP_NAME.pattern)]
    rows = []
    for _, r in sweep.iterrows():
        domain, offset, k, stride = SWEEP_NAME.match(r["name"]).groups()
        cpus = r.get("member_cpus") if isinstance(r.get("member_cpus"), Mapping) else {}
        rates = r.get("member_gbs") if isinstance(r.get("member_gbs"), Mapping) else {}
        member = rates.get(f"{domain}_read_local_ddr")
        gbs = float(member) if _present(member) else _num(r.get("gbs"))
        earlier = SWEEP_CONTROLS.get(r["name"])
        prior = _snc4(cases, name=earlier) if earlier else pd.DataFrame()
        earlier_gbs = _reader_gbs(prior.iloc[0]) if len(prior) else None
        k = int(k)
        rows.append(dict(_cpus=list(cpus.get(f"{domain}_read_local_ddr", [])),
                         name=r["name"], domain=domain, cpus=_cpu_text(cpus.get(f"{domain}_read_local_ddr", [])), k=k,
                         stride=int(stride or 1), launches=r.get("launches"), gbs=gbs, low=r.get("low"),
                         high=r.get("high"), per_core=gbs / k if gbs else None, set_class=_set_class(k, gbs),
                         ctrl_gbs=_num(r.get("ctrl_gbs_s0" if domain.startswith("s0") else "ctrl_gbs_s1")),
                         uncore_ghz=_num(r.get("uncore_ghz_s0" if domain.startswith("s0") else "uncore_ghz_s1")),
                         earlier=earlier, earlier_gbs=earlier_gbs,
                         ratio_earlier=gbs / earlier_gbs if gbs and earlier_gbs else None,
                         status="measured" if r.get("rankable") else f"{r.get('launches')} launches (3 needed)"))
    if not rows:
        return pd.DataFrame(columns=Q1E_COLUMNS)
    order = {"s0d0": 0, "s0d1": 1, "s1d0": 2}
    frame = pd.DataFrame(rows, columns=["_cpus", *Q1E_COLUMNS])
    # The groups are derived from s0d0's 3-reader windows and applied to every set, other domains at the same
    # domain-relative position (the domains share one layout: an assumption the s0d1 and s1d0 cases test).
    groups = sweep_groups(frame)
    first = {"s0d0": 0, "s0d1": 14, "s1d0": 56}
    frame["group_counts"] = [_group_counts(cpu_list, groups, first.get(d, 0))
                             for cpu_list, d in zip(frame.pop("_cpus"), frame.domain)]
    frame["_o"] = frame.domain.map(order).fillna(9)
    return frame.sort_values(["_o", "k", "stride", "name"]).drop(columns="_o").reset_index(drop=True)


def _sweep(c, domain: str, offset: int, k: int, stride: int = 1) -> float:
    s, i = re.fullmatch(r"s(\d+)d(\d+)", domain).groups()
    name = f"gsweep_read_ddr_s{s}d{i}_c{offset:02d}_k{k:02d}" + (f"_s{stride}" if stride > 1 else "")
    row = _gname(c, name)
    rates = row.get("member_gbs")
    member = f"{domain}_read_local_ddr"
    if isinstance(rates, Mapping) and _present(rates.get(member)):
        return float(rates[member])
    return float(row["gbs"])


def _g22(c, t, b):
    rates = {cpu: _sweep(c, "s0d0", cpu, 1) for cpu in range(14)}
    ratios = {cpu: v / rates[0] for cpu, v in rates.items()}
    out = [cpu for cpu, r in ratios.items() if not _within(r, b["ratio"])]
    shown = (f"CPU 0 {rates[0]:.1f} GB/s; others {min(ratios.values()):.3f}–{max(ratios.values()):.3f} ×"
             + (f"; outside: " + ", ".join(f"CPU {cpu} {rates[cpu]:.1f} ({ratios[cpu]:.3f})" for cpu in out) if out else ""))
    return _Outcome(shown, HELD if not out else FAILED, not out,
                    "every CPU within 5% of CPU 0" if not out else "a single reader's rate depends on its CPU")


def _windows(c, k: int) -> dict[int, float]:
    return {first: _sweep(c, "s0d0", first, k) for first in range(15 - k)}


def _window_text(rates: Mapping[int, float], k: int) -> str:
    return ", ".join(f"{a}–{a + k - 1} {v:.1f}" for a, v in rates.items())


def _g23(c, t, b):
    quads = _windows(c, 4)
    capped = [a for a, v in quads.items() if v <= b["cap"]]
    opened = [a for a, v in quads.items() if v >= b["open"]]
    between = [a for a in quads if a not in capped and a not in opened]
    holds = not between and len(capped) >= b["each"] and len(opened) >= b["each"]
    reason = ("two classes: " + f"{len(capped)} capped, {len(opened)} open, none between" if holds else
              f"{len(between)} window(s) between {b['cap']:.0f} and {b['open']:.0f} GB/s" if between else
              f"one class has fewer than {b['each']} windows ({len(capped)} capped, {len(opened)} open)")
    return _Outcome(_window_text(quads, 4) + " GB/s", HELD if holds else FAILED, holds, reason)


def _g24(c, t, b):
    ratios = {d: _sweep(c, d, 1, 4) / _sweep(c, d, 0, 4) for d in ("s0d1", "s1d0")}
    shown = "; ".join(f"{d}: second four {_sweep(c, d, 1, 4):.1f} against first four {_sweep(c, d, 0, 4):.1f} GB/s "
                      f"({r:.3f} ×)" for d, r in ratios.items())
    holds = all(r >= b["more"] for r in ratios.values())
    in_range = all(_within(r, b["ratio"]) for r in ratios.values())
    misses = [f"{d} {m}" for d, r in ratios.items() if (m := _miss(r, b["ratio"]))]
    return _Outcome(shown, HELD if holds else FAILED, in_range,
                    "the shifted four read more in both domains" if holds else
                    "the shifted four do not read 5% more in every domain", miss="; ".join(misses) or None)


def _g25(c, t, b):
    quads, triples = _windows(c, 4), _windows(c, 3)
    capped = [a for a, v in quads.items() if v <= b["cap"]]
    if not capped:
        raise _Missing("no 4-CPU window reads at or below 42 GB/s")
    lacking = [a for a in capped if not any(triples[x] <= b["cap"] for x in (a, a + 1))]
    shown = (f"capped fours: {', '.join(f'{a}–{a + 3}' for a in capped)}; threes: " + _window_text(triples, 3) + " GB/s")
    return _Outcome(shown, HELD if not lacking else FAILED, not lacking,
                    "every capped four contains a capped three" if not lacking else
                    "capped four(s) " + ", ".join(f"{a}–{a + 3}" for a in lacking) + " contain no capped three")


#: Q12 (block gfill): case -> (what it fills, the Quadrant value of the same configuration, its source).  The
#: Quadrant values are medians of the accepted windows (measurements.csv) or launches (bandwidth_search) on hbm14.
Q12_CASES: dict[str, tuple[str, float | None, str]] = {
    "gfill_latency_local_hbm_n55": ("loaded latency, local HBM, 55 readers", 209.0, "flat-loadedlat loaded_latency_n55"),
    "gfill_latency_local_ddr_n55": ("loaded latency, local DDR, 55 readers", 373.4, "flat-loadedlat loaded_latency_n55"),
    "gfill_read_hbm_remote_k14_d4_random": ("56 cores, other socket's HBM", 46.5, "remotehbm remote_repeat, 56 threads"),
    "gfill_read_ddr_remote_k14_d4_random": ("56 cores, other socket's DDR", 123.1, "remotehbm remote_repeat, 56 threads"),
    "gfill_read_hbm_remote_k04_d4_random": ("16 cores over 4 domains, other socket's HBM", None,
                                            "no 16-thread point (14 threads: 112.1)"),
    "gfill_read_hbm_interleave_k112_thpon_random": ("112 threads interleaved over all HBM nodes, THP on", 254.0,
                                                    "bandwidth_search span_hbm_interleave"),
    "gfill_read_hbm_interleave_k112_thpoff_random": ("112 threads interleaved over all HBM nodes, THP off", None,
                                                     "not measured with THP off"),
    "gfill_read_h42_striped_d4_random": ("42 HBM + 14 DDR, striped, one socket", 587.0, "bandwidth_search s0_striped_h42"),
    "gfill_read_h42_contiguous_d4_random": ("42 HBM + 14 DDR, contiguous in each domain, one socket", None,
                                            "no counterpart (its blocked split puts 14 consecutive cores on DDR)"),
    "gfill_read_h84_striped_d8_random": ("42 HBM + 14 DDR per socket, striped, both sockets", 1186.7,
                                         "bandwidth_search s01_striped_h42"),
}
Q12_COLUMNS = ["name", "cell", "metric", "value", "low", "high", "launches", "stream_gbs", "hbm_gbs", "ddr_gbs",
               "ctrl_gbs", "uncore_ghz_s0", "uncore_ghz_s1", "pkg_w_s0", "pkg_w_s1", "ratio_anchor", "quadrant_value",
               "quadrant_source", "ratio_quadrant", "status"]


def _tier_gbs(row: Mapping[str, Any], tier: str) -> float | None:
    """The summed useful GB/s of a case's streaming members on ``tier`` (None without per-member rates); a
    chase's entry is in ns and is left out."""

    rates = row.get("member_gbs")
    if not isinstance(rates, Mapping):
        return None
    values = [float(v) for m, v in rates.items()
              if str(m).endswith(f"_{tier}") and "_latency_" not in str(m) and _present(v)]
    return sum(values) if values else None


def q12_table(cases: pd.DataFrame) -> pd.DataFrame:
    """Q12 (block gfill): each missing reference cell, measured: ns for the two loaded chases (with their readers'
    ``stream_gbs``), useful GB/s for the reads, split by tier; ratio to the block's 56-core HBM anchor and to the
    Quadrant value of the same configuration (derived; the other node, so mode and node are not separable)."""

    if cases is None or cases.empty:
        return pd.DataFrame(columns=Q12_COLUMNS)
    anchor = _block_anchor(cases, "gfill")
    rows = []
    for name, (cell, quadrant, source) in Q12_CASES.items():
        hit = _snc4(cases, name=name)
        if hit.empty:
            continue
        r = hit.iloc[0]
        chase = r.get("result") == "latency_ns"
        value = _num(r.get("latency_ns" if chase else "gbs"))
        rows.append(dict(name=name, cell=cell, metric="ns" if chase else "useful GB/s", value=value,
                         low=r.get("latency_low" if chase else "low"), high=r.get("latency_high" if chase else "high"),
                         launches=r.get("launches"), stream_gbs=_num(r.get("gbs")) if chase else None,
                         hbm_gbs=_tier_gbs(r, "hbm"), ddr_gbs=_tier_gbs(r, "ddr"), ctrl_gbs=_num(r.get("ctrl_gbs")),
                         **{k: _num(r.get(k)) for k in ("uncore_ghz_s0", "uncore_ghz_s1", "pkg_w_s0", "pkg_w_s1")},
                         ratio_anchor=None if chase or anchor is None or not value else value / float(anchor["gbs"]),
                         quadrant_value=quadrant, quadrant_source=source,
                         ratio_quadrant=value / quadrant if quadrant and value else None,
                         status="measured" if r.get("rankable") else f"{r.get('launches')} launches (3 needed)"))
    return pd.DataFrame(rows, columns=Q12_COLUMNS)


def _stated(text: str, statement: bool, values: Mapping[str, float], bounds: Sequence[float], unit: str,
            held: str, failed: str, digits: int = 1) -> _Outcome:
    """A verdict whose statement and frozen range are separate: the statement decides, the range qualifies."""

    miss = _misses(values, bounds, unit, digits)
    return _Outcome(text, HELD if statement else FAILED, miss is None, held if statement else failed, miss=miss)


def _g26(c, t, b):
    v = float(_gname(c, "gfill_latency_local_hbm_n55")["latency_ns"])
    return _stated(f"{v:.0f} ns beside 55 readers; 13 readers {b['above']:.0f} ns (q6); Quadrant {b['below']:.0f} ns",
                   b["above"] < v < b["below"], {"loaded": v}, b["ns"], "ns", "between the two",
                   "not between the 13-reader value and the Quadrant one")


def _g27(c, t, b):
    v = float(_gname(c, "gfill_latency_local_ddr_n55")["latency_ns"])
    q6 = float(_gname(c, "q6_latency_local_ddr_n13")["latency_ns"])
    return _ratio_outcome(f"{v:.0f} ns beside 55 readers against {q6:.0f} ns beside 13 (q6)", v / q6, b["ratio"])


def _q12_gbs(c, name: str) -> float:
    return float(_gname(c, f"gfill_read_{name}_random")["gbs"])


def _g28(c, t, b):
    v, anchor = _q12_gbs(c, "hbm_remote_k14_d4"), float(_gname(c, "anchor_gfill_read_hbm_k14_d4_random")["gbs"])
    return _stated(f"{v:.1f} GB/s = {v / anchor:.3f} × the local anchor {anchor:.0f}", v / anchor < 0.25, {"remote HBM": v},
                   b["gbs"], "GB/s", "under a quarter of the local rate", "a quarter of the local rate or more")


def _g29(c, t, b):
    ddr, hbm = _q12_gbs(c, "ddr_remote_k14_d4"), _q12_gbs(c, "hbm_remote_k14_d4")
    return _stated(f"remote DDR {ddr:.1f} against remote HBM {hbm:.1f} GB/s ({ddr / hbm:.2f} ×)", ddr >= 1.05 * hbm,
                   {"remote DDR": ddr}, b["gbs"], "GB/s", "DDR is faster by 5% or more", "DDR is not 5% faster")


def _g30(c, t, b):
    few, full = _q12_gbs(c, "hbm_remote_k04_d4"), _q12_gbs(c, "hbm_remote_k14_d4")
    return _stated(f"16 cores {few:.1f} against 56 cores {full:.1f} GB/s ({few / full:.2f} ×)", few >= 1.05 * full,
                   {"16 cores": few}, b["gbs"], "GB/s", "fewer readers read more", "16 cores do not read 5% more")


def _g31(c, t, b):
    rates = {f"THP {thp}": _q12_gbs(c, f"hbm_interleave_k112_thp{thp}") for thp in ("on", "off")}
    local = float(_gname(c, "gplace_read_hbm_ft112_random")["gbs"])
    return _stated(", ".join(f"{k} {v:.0f}" for k, v in rates.items()) + f" GB/s against first touch {local:.0f} "
                   f"({', '.join(f'{v / local:.3f}' for v in rates.values())} ×)",
                   all(v / local < b["most"] for v in rates.values()), rates, b["gbs"], "GB/s",
                   "both lose more than half of the first-touch rate", "a page size keeps half of the first-touch rate", 0)


def _g32(c, t, b):
    v, anchor = _q12_gbs(c, "h42_striped_d4"), float(_gname(c, "anchor_gfill_read_hbm_k14_d4_random")["gbs"])
    ratio = v / anchor
    return _stated(f"{v:.0f} GB/s against 56 HBM readers {anchor:.0f}; ratio {ratio:.3f}", ratio < 1.05,
                   {"ratio": ratio}, b["ratio"], "", "no gain of 5% over HBM only", "the split beats HBM only by 5%", 3)


def _g33(c, t, b):
    striped, contiguous = _q12_gbs(c, "h42_striped_d4"), _q12_gbs(c, "h42_contiguous_d4")
    return _ratio_outcome(f"striped {striped:.0f} against contiguous {contiguous:.0f} GB/s", striped / contiguous, b["ratio"])


def _g34(c, t, b):
    both, one = _q12_gbs(c, "h84_striped_d8"), _q12_gbs(c, "h42_striped_d4")
    return _ratio_outcome(f"two sockets {both:.0f} against one {one:.0f} GB/s", both / one, b["ratio"])


CAMPAIGN_CHECKS: dict[str, Callable] = {
    "P1a": _g_p1a,
    "P1b": _g_p1b,
    "P1c": _legacy(_p1c, "inside 55–75 GB/s", "outside 55–75 GB/s"),
    "P2a": _g_p2a,
    "P2b": _g_p2b,
    "P3a": _g_p3a,
    "P3b": _g_p3b,
    "P3c": _g_p3c, "P3d": _g_p3d, "P3e": _g_p3e, "P3f": _g_p3f,
    "P4a": _legacy(_p4a, "inside the range", "outside the range"),
    "P4b": _legacy(_p4b, "inside the range", "outside the range"),
    "P4c": _legacy(_p4c, "between cross-tile and local, inside the range", "not between, or outside the range"),
    "P4d": _legacy(_p4d, "no difference at 5%", "THP changes the rate by 5% or more"),
    "P4e": _g_p4e,
    "P4f": _g_p4f, "P5": _g_p5, "P6a": _g_p6a, "P6b": _g_p6b, "P6c": _g_p6c, "P7": _g_p7,
    "P8": _legacy(_p8, "≥ 90% in disjoint groups", "below 90% or overlapping groups"),
    "G1": _g1, "G2": _g2, "G3": _g3, "G4": _g4, "G5": _g5, "G6": _g6, "G7": _g7, "G8": _g8, "G9": _g9, "G10": _g10,
    "G11": _g11, "G12": _g12, "G13": _g13, "G14": _g14, "G15": _g15, "G16": _g16, "G17": _g17,
    "G18": _g18, "G19": _g19, "G20": _g20, "G21": _g21,
    "G22": _g22, "G23": _g23, "G24": _g24, "G25": _g25,
    "G26": _g26, "G27": _g27, "G28": _g28, "G29": _g29, "G30": _g30, "G31": _g31, "G32": _g32, "G33": _g33,
    "G34": _g34,
}
CAMPAIGN_PREDICTION_COLUMNS = ["id", "prediction", "range", "measured", "in_range", "verdict", "reason", "snc4_half",
                               "label"]


def evaluate_campaign_predictions(tables: Mapping[str, pd.DataFrame]) -> pd.DataFrame:
    """P1a-P8 and G1-G34 against the SNC4 data and the Quadrant reference.

    ``measured`` gives the values (labelled in ``label``); ``in_range`` "inside" / "outside" the estimated
    range ("—" without data); ``verdict`` one of :data:`VERDICT_LEVELS` with a one-line ``reason``: held
    when the statement and the frozen range both hold, partly held when the statement holds and the range is
    missed (the reason gives the miss), failed when the statement fails. A cross-mode statement whose
    difference "can't separate mode from node" is inconclusive; a both-modes statement whose Quadrant half
    needs a Quadrant block is failed when its SNC4 half fails, else inconclusive, and ``snc4_half`` keeps the
    SNC4 half's own verdict on the same four levels.
    """

    cases = tables.get("cases", pd.DataFrame())
    rows = []
    for p in (*PREDICTIONS, *GAP_PREDICTIONS):
        row = dict(id=p.id, prediction=p.statement, range=p.range, label=PREDICTION_LABEL, snc4_half=None)
        try:
            if cases is None or cases.empty:
                raise _Missing("no accepted launches")
            out = CAMPAIGN_CHECKS[p.id](cases, tables, p.bounds)
            verdict, reason = _four_level(out.verdict, out.in_range, out.reason, out.miss, p.range)
            half = out.snc4_half
            if half == HELD and _missed(out.in_range):  # a half not rated by _untested_quadrant
                half = PARTLY
                reason = (reason.replace(f"SNC4 half {HELD}", f"SNC4 half {PARTLY}", 1) +
                          f"; frozen range missed: {out.miss or 'outside ' + p.range}")
            row.update(measured=out.measured, verdict=verdict, reason=reason, snc4_half=half,
                       in_range="—" if out.in_range is None else "inside" if out.in_range else "outside")
        except _Missing as exc:
            row.update(measured="—", verdict=INCONCLUSIVE, in_range="—",
                       reason=str(exc) if "Quadrant-only" in str(exc) else f"{NO_DATA}: {exc}")
        rows.append(row)
    return pd.DataFrame(rows, columns=CAMPAIGN_PREDICTION_COLUMNS)


# --------------------------------------------------------------------------- figures, SNC4 campaign
# Every figure takes the palette of scripts/two_modes_notebook.py (``PALETTE``: hbm, ddr, hybrid, quadrant,
# range, ink). Encoding: SNC4 measured values are solid lines and filled marks in the colour of their memory
# tier (HBM, DDR, or the hybrid colour for HBM + DDR); a Quadrant reference value is a grey hollow marker or a
# grey dashed line; a predicted range (estimated) is a light grey band.
def tint(color: str, amount: float) -> str:
    """``color`` mixed with white: ``amount`` 1 is the colour itself, 0 white."""

    color, amount = color.lstrip("#"), min(1.0, max(0.0, amount))
    rgb = [int(color[i:i + 2], 16) for i in (0, 2, 4)]
    return "#" + "".join(f"{round(255 - (255 - c) * amount):02X}" for c in rgb)


def _tier_color(palette: Mapping[str, str], tier: Any) -> str:
    tier = str(tier or "hbm")
    return palette["hybrid"] if "+" in tier else palette.get(tier, palette["hbm"])


def _ref_marker(palette, size=11, symbol="circle-open"):
    return dict(color=palette["quadrant"], size=size, symbol=symbol, line=dict(width=2, color=palette["quadrant"]))


def _band(fig, palette, y0, y1, x0=None, x1=None, row=None, col=None, label=None, position="top left"):
    kwargs = dict(fillcolor=palette["range"], opacity=0.6, line_width=0, layer="below")
    if row is not None:
        kwargs.update(row=row, col=col)
    if x0 is None:
        fig.add_hrect(y0=y0, y1=y1, annotation_text=label, annotation_position=position,
                      annotation_font_size=12, **kwargs)
    else:
        fig.add_shape(type="rect", x0=x0, x1=x1, y0=y0, y1=y1, **kwargs)
        if label:
            fig.add_annotation(x=x1, y=y1, text=label, showarrow=False, xanchor="right", yanchor="bottom",
                               font=dict(size=12), row=row, col=col)


def _errors(frame, value="gbs", low="low", high="high"):
    return dict(type="data", array=(frame[high] - frame[value]).clip(lower=0),
                arrayminus=(frame[value] - frame[low]).clip(lower=0), thickness=1.2, width=3)


def drift_figure(drift: pd.DataFrame, palette: Mapping[str, str], reference: float | None = None,
                 label: str = "measured"):
    """The drift anchor per campaign: GB/s with its envelope, the ±5% band around the mode median."""

    import plotly.graph_objects as go

    fig = go.Figure()
    part = drift[drift["mode"].eq("snc4")]
    labels = [f"{b}<br>{c[-16:-8]}" for b, c in zip(part.block, part.campaign)]
    median = part.gbs.median()
    _band(fig, palette, 0.95 * median, 1.05 * median, label="±5% of the median anchor (threshold)")
    fig.add_trace(go.Scatter(x=labels, y=part.gbs, mode="lines+markers", name=f"SNC4 anchor ({label})",
                             error_y=_errors(part), line=dict(color=palette["hbm"], width=2),
                             marker=dict(size=10, color=palette["hbm"])))
    if reference:
        fig.add_hline(y=reference, line=dict(color=palette["quadrant"], dash="dash", width=2),
                      annotation_text=f"Quadrant reference {reference:.0f} GB/s (measured, other node)",
                      annotation_position="bottom right")
    return _figure_style(fig, "Drift anchor: 56-core HBM read on socket 0, every block", "Block (campaign start, UTC)",
                         f"Useful GB/s ({label})", height=470)


def q1_snc4_figure(q1: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q1: useful GB/s against cores on one domain (and 56), per kernel; HBM and DDR; reference hollow."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    kinds = [k for k in ("read", "triad", "copy") if k in set(q1.kind)]
    fig = make_subplots(rows=1, cols=max(len(kinds), 1), subplot_titles=kinds, shared_yaxes=True)
    for col, kind in enumerate(kinds, start=1):
        for tier in ("hbm", "ddr"):
            part = q1[q1.kind.eq(kind) & q1.tier.eq(tier)].sort_values("total_cores")
            if part.empty:
                continue
            name = f"SNC4 {tier.upper()} ({label})"
            fig.add_trace(go.Scatter(x=part.total_cores, y=part.gbs, mode="lines+markers", name=name, legendgroup=name,
                                     showlegend=col == 1, error_y=_errors(part),
                                     line=dict(color=palette[tier], width=2), marker=dict(size=8, color=palette[tier])),
                          row=1, col=col)
            ref = part.dropna(subset=["quadrant_ref"])
            if len(ref):
                name = f"Quadrant reference {tier.upper()}"
                fig.add_trace(go.Scatter(x=ref.total_cores, y=ref.quadrant_ref, mode="markers", name=name,
                                         legendgroup=name, showlegend=col == 1,
                                         marker=_ref_marker(palette, symbol="circle-open" if tier == "hbm" else "square-open")),
                              row=1, col=col)
    fig.update_xaxes(type="log", tickvals=[1, 2, 4, 7, 10, 14, 28, 56])
    return _figure_style(fig, "Q1 · ceilings: one domain (1–14 cores) and the socket (56)", "Streaming cores",
                         f"Useful GB/s ({label})")


def q2_snc4_figure(q2: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q2: socket GB/s and per-domain rate over one domain alone, against domains streaming at once."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    fig = make_subplots(rows=1, cols=2, subplot_titles=["Socket 0, useful GB/s", "Per domain ÷ one domain alone (derived)"])
    for kind, symbol in (("read", "circle"), ("triad", "diamond")):
        part = q2[q2.kind.eq(kind)].sort_values("domains_active")
        if part.empty:
            continue
        name = f"SNC4 {kind} ({label})"
        fig.add_trace(go.Scatter(x=part.domains_active, y=part.socket_gbs, mode="lines+markers", name=name,
                                 legendgroup=name, error_y=_errors(part, "socket_gbs"),
                                 line=dict(color=palette["hbm"], width=2), marker=dict(size=9, symbol=symbol, color=palette["hbm"])),
                      row=1, col=1)
        fig.add_trace(go.Scatter(x=part.domains_active, y=part.per_domain_over_one, mode="lines+markers", name=name,
                                 legendgroup=name, showlegend=False, line=dict(color=palette["hbm"], width=2),
                                 marker=dict(size=9, symbol=symbol, color=palette["hbm"])), row=1, col=2)
        ref = part.dropna(subset=["quadrant_ref"])
        if len(ref):
            fig.add_trace(go.Scatter(x=ref.domains_active, y=ref.quadrant_ref, mode="markers",
                                     name=f"Quadrant reference, same CPUs ({kind})", marker=_ref_marker(palette)),
                          row=1, col=1)
    _band(fig, palette, 545, 615, 3.8, 4.2, row=1, col=1, label="P2a")
    _band(fig, palette, 0.55, 0.75, 3.8, 4.2, row=1, col=2, label="P2b")
    fig.update_xaxes(tickvals=[1, 2, 3, 4])
    return _figure_style(fig, "Q2 · domains of socket 0 streaming at once, 14 cores each, local HBM",
                         "Domains streaming", "")


def _q3_series(q3: pd.DataFrame, palette: Mapping[str, str]):
    for (layout, domains), part in q3.groupby(["layout", "domains_active"], dropna=False):
        if layout == "packed":
            continue
        yield (f"SNC4 · {int(domains)} domain{'s' if domains != 1 else ''}", part,
               dict(color=tint(palette["hbm"], 0.4 + 0.2 * (int(domains) - 1)), width=2), "circle")
    packed = q3[q3.layout.eq("packed")]
    if len(packed):
        yield "SNC4 · packed (cores 0..n−1)", packed, dict(color=palette["hbm"], width=2, dash="dot"), "square"


def q3_snc4_figure(q3: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q3: GB/s, uncore GHz, PCU clipping and socket-0 package W against streaming cores (HBM read)."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    q3 = q3[q3.kind.eq("read") & q3.tier.eq("hbm") & q3.same_as.isna()]
    panels = [("gbs", f"Useful GB/s ({label})", "quadrant_ref"), ("uncore_ghz", f"Uncore GHz ({label})", "quadrant_uncore_ghz"),
              ("pcu_clip", f"PCU power clipping ({label})", "quadrant_pcu_clip"),
              ("pkg_w", f"Socket-0 package W ({label})", "quadrant_pkg_w")]
    fig = make_subplots(rows=2, cols=2, subplot_titles=[p[1] for p in panels], horizontal_spacing=0.1, vertical_spacing=0.16)
    for name, part, line, symbol in _q3_series(q3, palette):
        part = part.sort_values("total_cores")
        for i, (key, _, _) in enumerate(panels):
            fig.add_trace(go.Scatter(x=part.total_cores, y=part[key], mode="lines+markers", name=name, legendgroup=name,
                                     showlegend=i == 0, line=line, marker=dict(size=8, symbol=symbol, color=line["color"]),
                                     error_y=_errors(part) if key == "gbs" else None), row=i // 2 + 1, col=i % 2 + 1)
    for i, (key, _, ref_key) in enumerate(panels):
        ref = q3.dropna(subset=[ref_key]) if ref_key in q3 else q3.iloc[:0]
        if len(ref):
            fig.add_trace(go.Scatter(x=ref.total_cores, y=ref[ref_key], mode="markers", name="Quadrant reference (same core count)",
                                     legendgroup="ref", showlegend=i == 0, marker=_ref_marker(palette)),
                          row=i // 2 + 1, col=i % 2 + 1)
    fig.add_hline(y=350, line=dict(color=palette["quadrant"], dash="dot", width=1), row=2, col=2,
                  annotation_text="PL1 350 W", annotation_position="bottom right")
    fig = _figure_style(fig, "Q3 · power operating point, HBM read on socket 0", "Streaming cores on socket 0", "", height=840)
    fig.update_yaxes(tickformat=".0%", row=2, col=1)
    return fig


def q3_energy_figure(q3: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q3: pJ per useful byte, socket-0 package and both packages (derived), against streaming cores."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    q3 = q3[q3.kind.eq("read") & q3.tier.eq("hbm") & q3.same_as.isna()]
    fig = make_subplots(rows=1, cols=2, subplot_titles=["Socket-0 package (derived)", "Both packages (derived)"],
                        shared_yaxes=True)
    for name, part, line, symbol in _q3_series(q3, palette):
        part = part.sort_values("total_cores")
        for col, key in ((1, "pj_per_useful_byte"), (2, "pj_per_useful_byte_node")):
            fig.add_trace(go.Scatter(x=part.total_cores, y=part[key], mode="lines+markers", name=name, legendgroup=name,
                                     showlegend=col == 1, line=line, marker=dict(size=8, symbol=symbol, color=line["color"])),
                          row=1, col=col)
    _band(fig, palette, 600, 700, 53, 59, row=1, col=1)
    fig.add_annotation(x=59, y=math.log10(700), text="P3c", showarrow=False, xanchor="right", yanchor="bottom",
                       font=dict(size=12), row=1, col=1)  # annotation y on a log axis is in decades
    fig.update_yaxes(type="log", tickvals=[300, 500, 700, 1000, 2000, 3000, 5000, 7000], ticktext=["300", "500", "700", "1000", "2000", "3000", "5000", "7000"])
    return _figure_style(fig, "Q3 · package energy per useful byte, HBM read", "Streaming cores on socket 0",
                         "pJ per useful byte (derived)", height=520)


def bar_reference_figure(frame: pd.DataFrame, palette: Mapping[str, str], title: str, labels: Sequence[str],
                         value: str = "gbs", low: str = "low", high: str = "high", ref: str = "quadrant_ref",
                         unit: str = "Useful GB/s", label: str = "measured", colors: Sequence[str] | None = None,
                         bands: Sequence[tuple[float, float, str]] = ()):
    """Horizontal bars of SNC4 values (tier colours) with Quadrant reference hollow markers."""

    import plotly.graph_objects as go

    colors = list(colors) if colors is not None else [_tier_color(palette, t) for t in frame.get("tier", ["hbm"] * len(frame))]
    fig = go.Figure()
    for y0, y1, text in bands:
        fig.add_vrect(x0=y0, x1=y1, fillcolor=palette["range"], opacity=0.6, line_width=0, layer="below",
                      annotation_text=text, annotation_position="top left", annotation_font_size=12)
    fig.add_trace(go.Bar(y=list(labels), x=frame[value], orientation="h", marker_color=colors, name=f"SNC4 ({label})",
                         error_x=dict(type="data", array=(frame[high] - frame[value]).clip(lower=0),
                                      arrayminus=(frame[value] - frame[low]).clip(lower=0), thickness=1.2, width=3)
                         if low in frame and high in frame else None))
    if ref in frame and frame[ref].notna().any():
        fig.add_trace(go.Scatter(y=list(labels), x=frame[ref], mode="markers", name="Quadrant reference (other node)",
                                 marker=_ref_marker(palette, 12)))
    fig = _figure_style(fig, title, f"{unit} ({label})", "", height=max(380, 120 + 34 * len(frame)))
    fig.update_yaxes(autorange="reversed")
    fig.update_layout(margin=dict(l=330))
    return fig


def q6_snc4_figure(q6: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q6: dependent-load latency by target and streaming neighbours; reference hollow markers."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    tiers = [t for t in ("hbm", "ddr") if t in set(q6.tier)]
    fig = make_subplots(rows=1, cols=len(tiers), subplot_titles=[f"{t.upper()} target" for t in tiers], shared_yaxes=True)
    order = {"local": 0, "tile": 1, "remote": 2}
    for col, tier in enumerate(tiers, start=1):
        part = q6[q6.tier.eq(tier)].assign(_o=lambda f: f.locality.map(order)).sort_values(["_o", "neighbours"])
        x = [f"{r.locality}<br>{int(r.neighbours)}" for r in part.itertuples()]
        fig.add_trace(go.Bar(x=x, y=part.latency_ns, name=f"SNC4 {tier.upper()} ({label})",
                             marker_color=palette[tier], error_y=_errors(part, "latency_ns", "latency_low", "latency_high")),
                      row=1, col=col)
        if "quadrant_ref" in part and part.quadrant_ref.notna().any():
            fig.add_trace(go.Scatter(x=x, y=part.quadrant_ref, mode="markers", name="Quadrant reference",
                                     showlegend=col == 1, marker=_ref_marker(palette, 12)), row=1, col=col)
    fig = _figure_style(fig, "Q6 · dependent-load latency from the domain's first core",
                        "Target and number of streaming neighbours", f"ns per load ({label})", height=520)
    fig.update_xaxes(tickangle=0, tickfont=dict(size=13))
    return fig


def q8_snc4_figure(shares: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q8: share of the socket's controller bytes per box while one domain streams (sequential per tier)."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    shares = shares[shares["mode"].eq("snc4")]
    tiers = [t for t in ("hbm", "ddr") if t in set(shares.tier)]
    fig = make_subplots(rows=1, cols=len(tiers), subplot_titles=[f"{t.upper()} boxes" for t in tiers],
                        column_widths=[0.75, 0.25][:len(tiers)] if len(tiers) == 2 else None, horizontal_spacing=0.2)
    for j, tier in enumerate(tiers, start=1):
        grid = shares[shares.tier.eq(tier)].pivot_table(index="domain", columns="box", values="share")
        fig.add_trace(go.Heatmap(z=grid.values, x=list(grid.columns), y=list(grid.index), zmin=0,
                                 zmax=max(0.25, float(grid.values.max())), showscale=True,
                                 colorscale=[[0, "#FFFFFF"], [1, palette[tier]]],
                                 colorbar=dict(x=0.62 if j == 1 and len(tiers) == 2 else 1.02, len=0.8,
                                               thickness=14, tickformat=".0%")),
                      row=1, col=j)
    fig = _figure_style(fig, f"Q8 · share of socket 0's controller bytes per box ({label})", "Box", "Loaded domain",
                        height=420)
    if len(tiers) == 2:
        fig.update_yaxes(title_text="", row=1, col=2)
    return fig


def hybrid_figure(table: pd.DataFrame, palette: Mapping[str, str], title: str, label: str = "measured",
                  bands: Mapping[int, tuple[float, float, str]] | None = None):
    """Q9/Q9b: useful GB/s of the HBM and the DDR members, stacked, per h; the HBM-only rate as a line."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    scopes = sorted(set(table.domains))
    fig = make_subplots(rows=1, cols=len(scopes), subplot_titles=[f"{d} domain{'s' if d > 1 else ''}" for d in scopes])
    for col, domains in enumerate(scopes, start=1):
        part = table[table.domains.eq(domains)].sort_values("h")
        x = [f"h = {h}" for h in part.h]
        for tier, key in (("hbm", "hbm_gbs"), ("ddr", "ddr_gbs")):
            fig.add_trace(go.Bar(x=x, y=part[key], name=f"{tier.upper()} cores ({label})", legendgroup=tier,
                                 showlegend=col == 1, marker_color=palette[tier]), row=1, col=col)
        base = part.base_gbs.dropna()
        if len(base):
            fig.add_hline(y=float(base.iloc[0]), line=dict(color=palette["hbm"], width=1.5), row=1, col=col)
            # The reference value goes in the panel title: a label on the line sits on the bars that pass it.
            fig.layout.annotations[col - 1].text += f" · line: HBM only (h = 14) {float(base.iloc[0]):.0f} GB/s"
            if bands and domains in bands:
                lo, hi, text = bands[domains]
                fig.add_hrect(y0=lo * float(base.iloc[0]), y1=hi * float(base.iloc[0]), fillcolor=palette["range"],
                              opacity=0.6, line_width=0, layer="below", row=1, col=col)
        if "quadrant_ref" in part and part.quadrant_ref.notna().any():
            fig.add_trace(go.Scatter(x=x, y=part.quadrant_ref, mode="markers", name="Quadrant reference",
                                     marker=_ref_marker(palette, 12)), row=1, col=col)
    fig.update_layout(barmode="stack")
    return _figure_style(fig, title, "HBM cores per domain (the rest read local DDR)", f"Useful GB/s ({label})")


def hybrid_members_figure(members: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q9/Q9b per member: the same cores alone (light) and mixed with the other tier's readers (solid), per h,
    one row per scope (one domain, four domains) and one column per tier, with the slowdown alone / mixed
    (derived) above each mixed bar slowed by more than 5%."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    scopes = sorted(set(members.domains))
    titles = [f"{'one domain' if d == 1 else f'{d} domains'} · {tier.upper()} cores" for d in scopes for tier in ("hbm", "ddr")]
    fig = make_subplots(rows=len(scopes), cols=2, subplot_titles=titles, vertical_spacing=0.16, horizontal_spacing=0.1)
    for row, domains in enumerate(scopes, start=1):
        part = members[members.domains.eq(domains)]
        for col, tier in enumerate(("hbm", "ddr"), start=1):
            sub = part[part.tier.eq(tier)].sort_values("h")
            x = [f"h = {h}<br>{k} {tier.upper()}" for h, k in zip(sub.h, sub.cores_per_domain)]
            first = row == 1
            fig.add_trace(go.Bar(x=x, y=sub.alone_gbs, name=f"{tier.upper()} cores alone ({label})", legendgroup=f"{tier}a",
                                 showlegend=first, marker_color=tint(palette[tier], 0.4), offsetgroup="alone"),
                          row=row, col=col)
            fig.add_trace(go.Bar(x=x, y=sub.mixed_gbs, name=f"{tier.upper()} cores mixed ({label})", legendgroup=f"{tier}m",
                                 showlegend=first, marker_color=palette[tier], offsetgroup="mixed",
                                 text=[f"{v:.2f} ×" if v == v and v > 1 + THRESHOLD else "" for v in sub.slowdown],
                                 textposition="outside", textfont=dict(size=13), constraintext="none", cliponaxis=False),
                          row=row, col=col)
            top = pd.concat([sub.alone_gbs, sub.mixed_gbs]).astype(float).max()
            if top == top:
                fig.update_yaxes(range=[0, 1.18 * top], row=row, col=col)
    fig.update_layout(barmode="group")
    fig = _figure_style(fig, "Q9 · each tier's cores alone and mixed (text: slowdown alone ÷ mixed, derived)", "",
                        f"Useful GB/s ({label})", height=380 * len(scopes) + 140)
    fig.update_xaxes(tickangle=0, tickfont=dict(size=12))
    fig.update_layout(legend=dict(y=-60 / (380 * len(scopes)), yanchor="top"))
    return fig


def q1b_figure(q1b: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q1b: each domain's 14-core local HBM read, with the G1 band (±5% of s0d0)."""

    import plotly.graph_objects as go

    base = float(q1b[q1b.domain.eq("s0d0")].gbs.iloc[0]) if q1b.domain.eq("s0d0").any() else None
    fig = go.Figure()
    if base:
        _band(fig, palette, 0.95 * base, 1.05 * base, label="G1: within 5% of s0d0 (estimated)",
              position="outside top left")
    fig.add_trace(go.Bar(x=q1b.domain, y=q1b.gbs, marker_color=palette["hbm"], name=f"SNC4 local HBM ({label})",
                         error_y=_errors(q1b)))
    fig = _figure_style(fig, "Q1b · 14 cores of every domain on its local HBM", "Domain", f"Useful GB/s ({label})",
                        height=440)
    fig.update_yaxes(range=[0, 1.15 * float(q1b.high.max())])
    return fig


def q4b_figure(matrix: pd.DataFrame, all_domains: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q4b: the 4x4 cross-tile read matrix (ratio to the reader's local read, GB/s in the cells) and the four
    domains crossing tiles at once against the anchor."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    cols = 2 if all_domains is not None and len(all_domains) else 1
    fig = make_subplots(rows=1, cols=cols, column_widths=[0.62, 0.38][:cols] if cols == 2 else None,
                        subplot_titles=["14 cores of a domain reading one tile's HBM", "4 domains at once, ÷ anchor"][:cols],
                        horizontal_spacing=0.16)
    readers = [f"s0d{i}" for i in range(4)]
    grid = matrix.pivot_table(index="reader", columns="target_tile", values="ratio").reindex(index=readers, columns=range(4))
    gbs = matrix.pivot_table(index="reader", columns="target_tile", values="gbs").reindex(index=readers, columns=range(4))
    text = [[("" if pd.isna(g) else f"{g:.0f} GB/s<br>{r:.2f} ×") for g, r in zip(gr, rr)]
            for gr, rr in zip(gbs.values, grid.values)]
    fig.add_trace(go.Heatmap(z=grid.values, x=[f"HBM of tile {j}" for j in range(4)], y=readers, text=text,
                             texttemplate="%{text}", textfont=dict(size=13), zmin=0.4, zmax=1.0,
                             colorscale=[[0, "#FFFFFF"], [1, palette["hbm"]]],
                             colorbar=dict(title="÷ local", x=0.55 if cols == 2 else 1.02, len=0.8)), row=1, col=1)
    fig.update_yaxes(autorange="reversed", row=1, col=1)
    if cols == 2:
        _band(fig, palette, 0.55, 0.80, -0.5, len(all_domains) - 0.5, row=1, col=2, label="G4")
        fig.add_trace(go.Bar(x=[f"tile + {n}" for n in all_domains.offset], y=all_domains.ratio, marker_color=palette["hbm"],
                             name=f"SNC4 ({label}) ÷ anchor (derived)", showlegend=False), row=1, col=2)
        fig.update_yaxes(range=[0, 1.1], row=1, col=2)
    return _figure_style(fig, "Q4b · cross-tile HBM reads on socket 0 (ratios derived)", "", "", height=520)


def q6b_figure(q6b: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q6b: idle latency from s0d0 to local and tile + 1..3, HBM and DDR."""

    import plotly.graph_objects as go

    fig = go.Figure()
    local = q6b[q6b.tier.eq("hbm") & q6b.offset.eq(0)]
    if len(local):
        base = float(local.latency_ns.iloc[0])
        _band(fig, palette, base + 5, base + 25, label="G3: local HBM + 5–25 ns (estimated)")
    for tier in ("hbm", "ddr"):
        part = q6b[q6b.tier.eq(tier)].sort_values("offset")
        fig.add_trace(go.Bar(x=["local" if o == 0 else f"tile + {o}" for o in part.offset], y=part.latency_ns,
                             name=f"{tier.upper()} ({label})", marker_color=palette[tier],
                             error_y=_errors(part, "latency_ns", "latency_low", "latency_high")))
    fig.update_layout(barmode="group")
    return _figure_style(fig, "Q6b · idle dependent-load latency from s0d0", "Target node", f"ns per load ({label})",
                         height=460)


def _page_color(palette, share):
    if not _present(share):
        return palette["quadrant"]
    return palette["hbm"] if share >= 0.95 else palette["ddr"] if share <= 0.05 else palette["hybrid"]


def q10_figure(q10: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q10: every placement's useful GB/s, coloured by where its pages were (HBM, DDR, both)."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    scopes = [s for s in ("domain", "socket", "node") if s in set(q10.scope)]
    heights = [max(1, int(q10.scope.eq(s).sum())) for s in scopes]
    fig = make_subplots(rows=len(scopes), cols=1, row_heights=heights, vertical_spacing=0.08,
                        subplot_titles=[{"domain": "One domain, 14 cores", "socket": "Socket 0, 56 cores",
                                         "node": "Both sockets, 112 cores"}[s] for s in scopes])
    shown = set()
    for i, scope in enumerate(scopes, start=1):
        part = q10[q10.scope.eq(scope)]
        for _, row in part.iterrows():
            color = _page_color(palette, row["hbm_page_share"])
            key = {palette["hbm"]: "pages on HBM", palette["ddr"]: "pages on DDR",
                   palette["hybrid"]: "pages on HBM + DDR"}.get(color, "pages not recorded")
            fig.add_trace(go.Bar(y=[row["placement"]], x=[row["gbs"]], orientation="h", marker_color=color, name=key,
                                 legendgroup=key, showlegend=key not in shown, text=[f"{row['ratio']:.2f} ×"],
                                 textposition="outside", cliponaxis=False,
                                 error_x=dict(type="data", array=[max(0, row["high"] - row["gbs"])],
                                              arrayminus=[max(0, row["gbs"] - row["low"])], thickness=1.2, width=3)),
                          row=i, col=1)
            shown.add(key)
        fig.update_yaxes(autorange="reversed", row=i, col=1)
    fig = _figure_style(fig, "Q10 · software placement (bar text: ratio to the scope's reference, derived)",
                        "", "", height=220 + 46 * len(q10))
    fig.update_xaxes(title_text=f"Useful GB/s ({label})", row=len(scopes), col=1)
    fig.update_layout(margin=dict(l=330, r=90))
    return fig


def q11_figure(q11: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q11: where the pages of each capacity case went (stacked shares) and its rate over the fitting case."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    labels = [f"{r.gib} GiB · {r.placement}" for r in q11.itertuples()]
    fig = make_subplots(rows=1, cols=2, shared_yaxes=True, column_widths=[0.55, 0.45], horizontal_spacing=0.04,
                        subplot_titles=[f"Pages ({label})", "÷ the fitting case (derived)"])
    whole = q11.local_hbm_page_share.isna()
    socket_hbm = (1 - q11.ddr_page_share.astype(float)).where(whole)
    for key, name, color, values in (
            ("local_hbm_page_share", "own HBM node", palette["hbm"], q11.local_hbm_page_share.astype(float)),
            ("other_hbm_share", "other HBM nodes", tint(palette["hbm"], 0.45), q11.other_hbm_share.astype(float)),
            ("socket_hbm", "socket's HBM nodes (one process, no single own node)", tint(palette["hbm"], 0.7), socket_hbm),
            ("ddr_page_share", "DDR", palette["ddr"], q11.ddr_page_share.astype(float))):
        if values.isna().all():
            continue
        fig.add_trace(go.Bar(y=labels, x=values, orientation="h", name=name, marker_color=color), row=1, col=1)
    fig.add_trace(go.Scatter(y=labels, x=q11.ratio, mode="markers", marker=dict(size=12, color=palette["hbm"]),
                             name=f"useful GB/s ratio"), row=1, col=2)
    fig.add_vline(x=1, line=dict(color=palette["quadrant"], width=1, dash="dot"), row=1, col=2)
    fig.update_layout(barmode="stack")
    fig.update_xaxes(tickformat=".0%", row=1, col=1)
    fig = _figure_style(fig, "Q11 · capacity beyond one HBM node", "", "", height=200 + 60 * len(q11))
    fig.update_yaxes(autorange="reversed")
    fig.update_layout(margin=dict(l=330))
    return fig


def two_socket_power_figure(runs: pd.DataFrame, palette: Mapping[str, str], label: str = "measured"):
    """Q5: package W per package (socket 0, socket 1) of every Q5 case, median and [min–max] of the launches."""

    import plotly.graph_objects as go

    q5 = runs[runs["mode"].eq("snc4") & runs.question.eq("Q5")].dropna(subset=["pkg_w_s0", "pkg_w_s1"]) \
        if runs is not None and len(runs) else pd.DataFrame()
    fig = go.Figure()
    if q5.empty:
        return fig
    order = sorted(q5.name.unique(), key=lambda n: (n.split("_")[1], {"s0": 0, "s1": 1, "d8": 2}.get(n.split("_")[-2], 3)))
    names = {n: f"{n.split('_')[1]} · " + {"s0": "socket 0 alone", "s1": "socket 1 alone", "d8": "both sockets"}.get(
        n.split("_")[-2], n) for n in order}
    for k, color in ((0, palette["hbm"]), (1, tint(palette["hbm"], 0.5))):
        g = q5.groupby("name")[f"pkg_w_s{k}"]
        med, lo, hi = g.median().reindex(order), g.min().reindex(order), g.max().reindex(order)
        fig.add_trace(go.Bar(x=[names[n] for n in order], y=med, name=f"package {k}", marker_color=color,
                             error_y=dict(type="data", symmetric=False, array=hi - med, arrayminus=med - lo,
                                          color="#555555", thickness=1)))
    fig.add_hline(y=PL1_W, line_dash="dot", line_color=palette["quadrant"], annotation_text="PL1 350 W",
                  annotation_position="top left")
    fig = _figure_style(fig, f"Q5 · package power per package, HBM on 14 cores per domain ({label})", "",
                        "package W", height=460)
    fig.update_layout(barmode="group")
    return fig


def decomposition_figure(decomposition: pd.DataFrame, palette: Mapping[str, str],
                         cases: Sequence[str] = DECOMPOSITION_FIGURE_CASES):
    """Log bars per socket: ln of each factor stacked, so the segments add up to ln(ratio) (a diamond). Each
    SNC4 socket against the same Quadrant socket; the factors describe the ratio and are attributed to nothing."""

    import plotly.graph_objects as go
    from plotly.subplots import make_subplots

    rows = decomposition[decomposition.name.isin(cases)] if len(decomposition) else decomposition
    rows = rows.set_index("name").reindex([c for c in cases if c in set(rows.name)]).reset_index()

    def label(r):
        if " half" in r.name:
            return f"read 56 per socket, both sockets at once (socket {r.socket} half)"
        if r.name.startswith("anchor"):
            return "read 56 cores, q2q5 anchor"
        ref = str(r.decomposition_reference)
        note = (" · Quadrant: stream_gap kernel" if "streamgap" in ref else
                " · Quadrant: ustreams, same kernel" if "ustreams" in ref else "")
        where = "packed" if "packed" in r.name else "socket 1 alone" if str(r.socket) == "1" else "spread"
        return f"{r.kind} {r.total_cores:.0f} cores {where}{note}"

    rows["label"] = [label(r) for r in rows.itertuples()]
    sockets = [k for k in ("0", "1") if rows.socket.astype(str).eq(k).any()] or ["0"]
    counts = [max(int(rows.socket.astype(str).eq(k).sum()), 1) for k in sockets]
    fig = make_subplots(rows=len(sockets), cols=1, shared_xaxes=True, vertical_spacing=0.12,
                        row_heights=[c / sum(counts) for c in counts],
                        subplot_titles=[f"SNC4 socket {k} ÷ Quadrant socket {k}" for k in sockets])
    names = {"per_ghz_factor": "controller GB/s per uncore GHz", "clock_factor": "uncore clock",
             "bytes_factor": "useful / controller bytes"}
    for i, k in enumerate(sockets, start=1):
        part = rows[rows.socket.astype(str).eq(k)]
        for key in ("per_ghz_factor", "clock_factor", "bytes_factor"):
            fig.add_trace(go.Bar(y=part.label, x=[math.log(v) for v in part[key].astype(float)], orientation="h",
                                 name=names[key], marker_color=FACTOR_COLORS[key], legendgroup=key, showlegend=i == 1,
                                 customdata=part[key].astype(float),
                                 hovertemplate="%{y}: × %{customdata:.3f}<extra>" + names[key] + "</extra>"),
                          row=i, col=1)
        fig.add_trace(go.Scatter(y=part.label, x=[math.log(v) for v in part.decomposition_ratio.astype(float)],
                                 mode="markers", name="measured useful-GB/s ratio", legendgroup="ratio", showlegend=i == 1,
                                 marker=dict(symbol="diamond", size=11, color="#222222"),
                                 customdata=part.decomposition_ratio.astype(float),
                                 hovertemplate="%{y}: SNC4 ÷ Quadrant %{customdata:.3f}<extra></extra>"), row=i, col=1)
        fig.update_yaxes(autorange="reversed", row=i, col=1)
        fig.add_vrect(x0=math.log(1 - FACTOR_RESOLUTION), x1=math.log(1 + FACTOR_RESOLUTION), fillcolor=palette["range"],
                      opacity=0.6, line_width=0, layer="below", row=i, col=1,
                      annotation_text="±4% resolution" if i == 1 else None, annotation_position="top left")
    ticks = [0.6, 0.7, 0.8, 0.9, 1.0, 1.1, 1.2, 1.3, 1.4]
    fig = _figure_style(fig, "SNC4 ÷ Quadrant split into clock, bytes per cycle and accounting, socket-matched "
                        "(derived; log scale)", "", "", height=220 + 48 * len(rows))
    fig.update_layout(barmode="relative", margin=dict(l=420))
    fig.update_xaxes(tickvals=[math.log(t) for t in ticks], ticktext=[f"{t:.1f}×" for t in ticks],
                     zeroline=True, zerolinecolor="#555555")
    fig.update_xaxes(title_text="factor (log scale; segments multiply)", row=len(sockets), col=1)
    return fig


def comparison_figure(comparison: pd.DataFrame, palette: Mapping[str, str]):
    """SNC4 over its Quadrant reference per case (derived): the ±5% band and each case's confound bound."""

    import plotly.graph_objects as go

    rows = comparison[comparison.verdict.ne(VERDICT_NO_REFERENCE) & comparison.same_as.isna()
                      & comparison.ratio.notna()].reset_index(drop=True)
    fig = go.Figure()
    fig.add_vrect(x0=0.95, x1=1.05, fillcolor=palette["range"], opacity=0.6, line_width=0, layer="below",
                  annotation_text="±5%", annotation_position="top left")
    for r in rows.itertuples():
        b = r.confound_bound if math.isfinite(r.confound_bound) else None
        if b:
            fig.add_shape(type="line", x0=1 - b, x1=1 + b, y0=r.name, y1=r.name,
                          line=dict(color=palette["quadrant"], width=4), opacity=0.45, layer="below")
    for tier in ("hbm", "ddr"):
        part = rows[rows.tier.eq(tier)]
        if len(part):
            fig.add_trace(go.Scatter(x=part.ratio, y=part.name, mode="markers", name=f"SNC4 {tier.upper()} ÷ reference",
                                     marker=dict(size=10, color=palette[tier]),
                                     customdata=part.verdict, hovertemplate="%{y}: %{x:.3f} (%{customdata})"))
    fig.add_trace(go.Scatter(x=[None], y=[None], mode="lines", line=dict(color=palette["quadrant"], width=4),
                             name="confound bound (estimated); unbounded confounds not drawn"))
    fig = _figure_style(fig, "SNC4 against the Quadrant reference (ratio derived from measured values)",
                        "SNC4 ÷ Quadrant reference", "", height=max(420, 160 + 30 * len(rows)))
    fig.update_yaxes(autorange="reversed", type="category", tickmode="array", tickvals=list(rows.name), ticktext=list(rows.name))
    # The shared style puts the legend at a fraction of the plot height; on a tall figure that lands far below.
    fig.update_layout(margin=dict(l=330), legend=dict(y=-110 / max(420, 160 + 30 * len(rows)), yanchor="top"))
    return fig
