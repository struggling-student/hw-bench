"""Roofline quantities with stated reference origins and measurement scope.

Theoretical references use ``configs/theory.toml``. Measured peaks are rates of
dedicated kernels, and measured-achievable references describe observed library
GEMMs. These references can be compared on a plot with their origins identified.
"""

from __future__ import annotations

import math
from dataclasses import asdict, dataclass, field
from typing import Any, Literal

import pandas as pd

CeilingKind = Literal["theoretical", "measured_peak", "measured_achievable"]
SCOPES = ("1S", "2S")

#: Memory kernels, in the order a roofline should prefer them (best sustained wins).
BANDWIDTH_KERNELS = {
    "stream_triad": "triad",
    "stream_triad_nt": "triad_nt",
    "stream_read": "read",
    "stream_copy": "copy",
    "stream_copy_nt": "copy_nt",
}


@dataclass(frozen=True)
class Ceiling:
    """A compute ceiling (operations per second) for one precision/ISA path."""

    kind: CeilingKind
    precision: str
    path: str
    gops: float
    unit: str
    scope: str
    mode: str | None
    cores: int
    ghz: float | None = None
    source_campaign: str | None = None
    note: str = ""
    cv_percent: float | None = None


@dataclass(frozen=True)
class MemoryCeiling:
    """A bandwidth ceiling for one memory tier and kernel."""

    kind: CeilingKind
    tier: str
    kernel: str
    gbs: float
    scope: str
    mode: str | None
    working_set_gib: float | None = None
    source_campaign: str | None = None
    note: str = ""
    cv_percent: float | None = None
    bytes_source: Literal["modeled", "pmu_ocr", "uncore_cas"] | None = None
    cores: int | None = None


@dataclass
class WorkloadPoint:
    """One achieved operating point on a measured roofline.

    ``bytes_source`` says whether traffic was modeled from tensor sizes or read from
    hardware counters (the cores' offcore events, or CAS counts at the memory controllers); the two are not interchangeable and must not be mixed
    silently.
    """

    name: str
    precision: str
    isa_path: str
    gops: float
    intensity: float
    bytes_source: Literal["modeled", "pmu_ocr", "uncore_cas"] = "modeled"
    mode: str | None = None
    scope: str = "1S"
    cores: int | None = None
    threads: int | None = None
    memory_target: str | None = None
    phase: str | None = None
    ghz_effective: float | None = None
    amx_busy_frac: float | None = None
    provenance: dict[str, Any] = field(default_factory=dict)

    def as_dict(self) -> dict[str, Any]:
        return asdict(self)


def envelope(intensity: float | pd.Series, compute_gops: float, bandwidth_gbs: float):
    """Attainable rate ``min(peak, bandwidth * intensity)`` (GOP/s)."""

    if isinstance(intensity, pd.Series):
        return (intensity * bandwidth_gbs).clip(upper=compute_gops)
    return min(compute_gops, bandwidth_gbs * intensity)


def ridge(compute_gops: float, bandwidth_gbs: float) -> float:
    """Operational intensity (op/byte) at which the two ceilings meet."""

    if bandwidth_gbs <= 0:
        return math.inf
    return compute_gops / bandwidth_gbs


def audit_points(
    points: list[WorkloadPoint],
    memory: list[MemoryCeiling],
    compute: list[Ceiling],
) -> pd.DataFrame:
    """Compare every achieved point with the roofline built from its own ceilings.

    The reference is ``min(compute, bandwidth * intensity)`` with matching tier, mode,
    scope, traffic basis, Cache working set, and ISA path. Retain the available term
    if a matching reference for the other term is missing. ``above_reference`` reports
    every crossing. ``exceeds`` also applies a descriptive tolerance based on the
    larger within-launch coefficient of variation of the point and limiting reference.
    """

    rows = []
    for p in points:
        pool = p.provenance.get("pool_gib")
        matching_memory = [
            m for m in memory
            if m.tier == p.memory_target and m.mode == p.mode and m.scope == p.scope
            and (m.bytes_source is None or m.bytes_source == p.bytes_source)
            and (m.cores is None or p.cores is None or m.cores == p.cores)
            and (p.mode != "cache" or pool is None or m.working_set_gib is None
                 or abs(m.working_set_gib - pool) < 0.5)
        ]
        if len(matching_memory) > 1:
            raise ValueError(f"multiple bandwidth references match {p.name}")
        mem = matching_memory[0] if matching_memory else None
        cmp_ = next(
            (
                c
                for c in compute
                if c.kind == "measured_peak" and c.path == p.isa_path and c.mode == p.mode and c.scope == p.scope
                and (p.cores is None or p.cores == c.cores)
            ),
            None,
        )
        bound, limiting, spread = math.nan, "none", [p.provenance.get("cv_percent")]
        candidates = []
        if mem:
            candidates.append((mem.gbs * p.intensity, "memory", mem.cv_percent))
        if cmp_:
            candidates.append((cmp_.gops, "compute", cmp_.cv_percent))
        if candidates:
            bound, limiting, ceiling_cv = min(candidates, key=lambda c: c[0])
            spread.append(ceiling_cv)
        tolerance = max((v for v in spread if v is not None and v == v), default=0.0)
        ratio = p.gops / bound if bound == bound else math.nan
        rows.append(
            dict(
                point=p.name,
                series=p.provenance.get("series", p.isa_path),
                intensity=p.intensity,
                gops=p.gops,
                bytes_source=p.bytes_source,
                campaign=p.provenance.get("campaign"),
                working_set_gib=pool,
                bandwidth_gbs=p.gops / p.intensity,
                bound_gops=bound,
                ceiling_gbs=mem.gbs if mem else math.nan,
                ceiling_kernel=mem.kernel if mem else "",
                ceiling_campaign=mem.source_campaign if mem else None,
                ceiling_working_set_gib=mem.working_set_gib if mem else None,
                limiting=limiting,
                ratio=ratio,
                tolerance_percent=tolerance,
                above_reference=bool(ratio > 1),
                exceeds=bool(ratio == ratio and ratio > 1 + tolerance / 100),
                unconverged=bool(p.provenance.get("open", False)),
            )
        )
    return pd.DataFrame(rows)
