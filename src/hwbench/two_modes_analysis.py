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
``pj_per_useful_byte_node`` is ``summarize_group``'s value over both packages.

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
        "neighbour_gbs", "top_share", "top_share_low", "top_share_high", "group_share", "share")},
    **{k: "derived" for k in (
        "ctrl_per_ghz", "pj_per_useful_byte", "pj_per_useful_byte_node", "gbs_per_core", "per_domain_gbs",
        "per_domain_over_one", "socket_over_quadrant56", "ratio", "delta_ns", "ratio_to_idle",
        "random_over_pattern", "both_over_sum", "rank_gbs", "rank_pj")},
}

#: The per-launch telemetry columns (medians over the steady windows, then over launches).
TELEMETRY = ("pkg_w", "pcu_clip", "uncore_ghz", "bzy_mhz", "ctrl_gbs", "ctrl_per_ghz", "pj_per_useful_byte",
             "pj_per_useful_byte_node", "pkg_temp_c")
#: Columns of the core table, each shown for both modes with the ratio SNC4 / Quadrant.
CORE_METRICS = ("gbs", "pkg_w", "pcu_clip", "uncore_ghz", "bzy_mhz", "ctrl_per_ghz", "pj_per_useful_byte")
DESCRIPTORS = ("question", "block", "pattern", "scope", "domains_active", "cores_per_domain", "total_cores",
               "layout", "counterpart", "note", "kind", "stream_kind", "tier", "mem_role", "locality", "policy",
               "thp", "neighbours", "hbm_cores", "ddr_cores", "sockets", "domain_set", "result")
AUDIT_COLUMNS = ["mode", "campaign", "block", "record", "case", "launch", "synthetic", "accepted", "reason"]

SYNTHETIC_LABEL = "modelled (synthetic)"

MODE_COLORS = {"quadrant": "#52514E", "snc4": "#E34948"}
LAYOUT_DASH = {"spread": "solid", "packed": "dot", None: "solid"}


def label_of(column: str) -> str | None:
    """Label of a table column, including the ``quadrant_`` / ``snc4_`` / ``ratio_`` forms."""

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
    if summary.get("pj_per_useful_byte") is not None:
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
                node_socket = {n["node"]: n.get("socket") for n in topology.get("numa_nodes", [])}
                memory_sockets = {node_socket.get(node) for m in case["members"] for node in m.get("nodes", [])}
                energy_sockets = sorted(set(sockets) | {s for s in memory_sockets if s is not None})
                row.update(launch_telemetry(summary, sockets, energy_sockets))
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
               "socket_gbs", "member_gbs", *TELEMETRY, "labels"]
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
        if row["domain_gbs"]:
            row["per_domain_gbs"] = st.mean(row["domain_gbs"].values())
        for key in TELEMETRY:
            if key in group and group[key].notna().any():
                row[key] = _median(group[key])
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
    for question in questions:
        sub = matches[matches.question.eq(question)]
        if len(sub):
            matches = sub
            break
    if matches.empty:
        return None, f"{MODE_NAMES[mode]}: no case with {attrs}"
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
    first-touch case (``ratio`` to first touch)."""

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
                             launches=row["launches"],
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
    """Q7: constants and zeros against the same cell with random data (``random_over_pattern``, derived)."""

    if cases.empty:
        return pd.DataFrame()
    rows = []
    for _, row in cases[cases.question.eq("Q7")].iterrows():
        attrs = {k: row[k] for k in _PATTERN_FREE if _present(row[k])}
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


def _p3c(c, t, b):
    texts, verdicts, ranges = [], [], []
    for mode in MODES:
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


def _p3d(c, t, b):
    texts, holds, ranges = [], [], []
    for mode in MODES:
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


def _p3e(c, t, b):
    texts, falls, ranges = [], [], []
    for mode in MODES:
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
