#!/usr/bin/env python3
"""Figures, numbers and tables of the deck "SNC4 against Quadrant on the Xeon Max 9480".

Reads the processed tables of notebook 08 (``data/processed/two_modes/*.csv``) and the Quadrant reference
(``analysis/two_modes/quadrant_reference.csv``); writes ``figures/*.pdf`` (one function per figure),
``figures/numbers.tex`` (one macro per number quoted in the deck) and ``figures/tab_*.tex`` (tables).
Nothing is computed from raw records here: every value is a column of those files, or a ratio of two of
them (derived). A block that has not run yet leaves its table empty; its figure then says "data pending"
and its macros read "pending".

Run from anywhere: ``python reports/snc4_vs_quadrant/plots.py``. The output depends only on the input files.
"""

from __future__ import annotations

import json
import math
import re
import sys
from pathlib import Path

import pandas as pd
import plotly.graph_objects as go
from plotly.subplots import make_subplots

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
sys.path.insert(0, str(ROOT / "src"))  # this checkout's hwbench, not an installed copy
from two_modes_notebook import (  # noqa: E402  (the deck shares the notebook's colours)
    DDR_COLOR, HBM_COLOR, HYBRID_COLOR, PALETTE, QUADRANT_COLOR, RANGE_COLOR)

TABLES = ROOT / "data/processed/two_modes"
REFERENCE = ROOT / "analysis/two_modes/quadrant_reference.csv"
OUT = HERE / "figures"

#: Export scale: a figure of w x h cm on the slide is exported at w*PX x h*PX pixels, so a 16 px font is
#: about 9 pt on the slide.
PX = 50
FONT = 16
TICK = 15
SMALL = 14
INK = "#333333"
PENDING_INK = "#8C8C8C"
THRESHOLD = 0.05

# ----------------------------------------------------------------------------------------------- input


def load(name: str) -> pd.DataFrame:
    """A processed table; empty when its block has not run (the notebook then writes an empty file)."""

    path = TABLES / f"{name}.csv"
    if not path.exists() or path.stat().st_size < 3:
        return pd.DataFrame()
    try:
        return pd.read_csv(path)
    except pd.errors.EmptyDataError:
        return pd.DataFrame()


def reference() -> pd.DataFrame:
    return pd.read_csv(REFERENCE, dtype=str, keep_default_na=False)


def row(frame: pd.DataFrame, **attrs) -> pd.Series | None:
    """The single row of ``frame`` matching every attribute, or None."""

    if frame.empty:
        return None
    mask = pd.Series(True, index=frame.index)
    for key, value in attrs.items():
        if key not in frame:
            return None
        mask &= frame[key].eq(value)
    hit = frame[mask]
    return hit.iloc[0] if len(hit) else None


def val(frame: pd.DataFrame, column: str, **attrs) -> float:
    hit = row(frame, **attrs)
    if hit is None or column not in hit or pd.isna(hit[column]):
        return math.nan
    return float(hit[column])


def ok(*values: float) -> bool:
    def finite(v) -> bool:
        try:
            return v is not None and math.isfinite(float(v))
        except (TypeError, ValueError):
            return False
    return all(finite(v) for v in values)


# ----------------------------------------------------------------------------------------------- style


def style(fig: go.Figure, w: float, h: float, *, legend: bool = True, margin=None) -> go.Figure:
    fig.update_layout(
        template="simple_white", width=round(w * PX), height=round(h * PX),
        font=dict(family="Carlito, Calibri, Arial, sans-serif", size=FONT, color=INK),
        margin=margin or dict(l=62, r=10, t=12, b=56), showlegend=legend,
        legend=dict(font=dict(size=SMALL), bgcolor="rgba(255,255,255,0.85)", borderwidth=0,
                    tracegroupgap=2, itemwidth=30),
    )
    fig.update_xaxes(tickfont=dict(size=TICK), title_font=dict(size=FONT), ticks="outside", showline=True,
                     automargin=True, title_standoff=6)
    fig.update_yaxes(tickfont=dict(size=TICK), title_font=dict(size=FONT), ticks="outside", showline=True,
                     showgrid=True, gridcolor="#EEEEEE", automargin=True, title_standoff=6)
    return fig


def legend_top(x: float = 0.0, y: float = 1.0, **kw) -> dict:
    """A horizontal legend in the top margin, starting at paper x."""

    return dict(orientation="h", x=x, y=y, xanchor="left", yanchor="bottom", font=dict(size=SMALL),
                bgcolor="rgba(0,0,0,0)", **kw)


def panel(fig: go.Figure, text: str, x: float, y: float = 1.0) -> None:
    """A bold panel label in the top margin at paper x (replaces subplot titles, which cost a line)."""

    fig.add_annotation(text=f"<b>{text}</b>", x=x, y=y, xref="paper", yref="paper", xanchor="left", yanchor="bottom",
                       showarrow=False, font=dict(size=SMALL, color=INK))


def pending(fig: go.Figure, text: str, xref="paper", yref="paper", x=0.5, y=0.5, size=FONT) -> None:
    fig.add_annotation(text=text, x=x, y=y, xref=xref, yref=yref, showarrow=False,
                       font=dict(size=size, color=PENDING_INK), bgcolor="rgba(255,255,255,0.9)",
                       bordercolor=PENDING_INK, borderwidth=1, borderpad=4)


def tint(color: str, amount: float) -> str:
    """Mix ``color`` with white: amount 0 keeps it, 1 is white."""

    c = color.lstrip("#")
    r, g, b = (int(c[i:i + 2], 16) for i in (0, 2, 4))
    mix = [round(v + (255 - v) * amount) for v in (r, g, b)]
    return "#" + "".join(f"{v:02X}" for v in mix)


def ref_marker(symbol: str = "circle-open", size: int = 11) -> dict:
    return dict(symbol=symbol, size=size, color=QUADRANT_COLOR, line=dict(width=2, color=QUADRANT_COLOR))


def band(fig, x0, x1, y0, y1, row=None, col=None, text=None) -> None:
    kwargs = {} if row is None else dict(row=row, col=col)
    fig.add_shape(type="rect", x0=x0, x1=x1, y0=y0, y1=y1, fillcolor=RANGE_COLOR, line_width=0, layer="below",
                  **kwargs)


def save(fig: go.Figure, name: str, w: float, h: float) -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    path = OUT / f"{name}.pdf"
    fig.write_image(path, width=round(w * PX), height=round(h * PX))
    _strip_dates(path)


def _strip_dates(path: Path) -> None:
    """Blank the PDF creation and modification dates (same length, so the xref offsets stay valid)."""

    data = path.read_bytes()
    data = re.sub(rb"/(CreationDate|ModDate) ?\(D:[^)]*\)",
                  lambda m: m.group(0)[: m.group(0).index(b"(") + 1] + b"D:20000101000000Z"
                  .ljust(len(m.group(0)) - m.group(0).index(b"(") - 2, b" ") + b")", data)
    path.write_bytes(data)


def errors(frame: pd.DataFrame, value: str = "gbs", low: str = "low", high: str = "high") -> dict:
    if low not in frame or high not in frame:
        return dict(visible=False)
    return dict(type="data", symmetric=False, array=(frame[high] - frame[value]).clip(lower=0),
                arrayminus=(frame[value] - frame[low]).clip(lower=0), thickness=1.2, width=3)


# ----------------------------------------------------------------------------------------------- figures


def fig_q1_domain(tier: str, name: str) -> None:
    """Q1: one domain's rate against its core count (read, Triad, Copy), with the Quadrant cells on the same CPUs."""

    q1, q3 = load("snc4_q1"), load("snc4_q3")
    color = HBM_COLOR if tier == "hbm" else DDR_COLOR
    w, h = (8.4, 5.0) if tier == "hbm" else (8.4, 5.5)
    fig = go.Figure()
    off_scale = []  # Quadrant DDR references above the DDR panel's 80 GB/s ceiling
    kinds = (("read", "circle", "solid"), ("triad", "square", "dash"), ("copy", "diamond", "dot"))
    for kind, symbol, dash in kinds:
        a = q1[q1.kind.eq(kind) & q1.tier.eq(tier) & q1.domains_active.eq(1)] if len(q1) else q1
        b = q3[q3.kind.eq(kind) & q3.tier.eq(tier) & q3.domains_active.eq(1)] if len(q3) else q3
        frame = pd.concat([a, b[~b.cores_per_domain.isin(a.cores_per_domain)] if len(b) else b], ignore_index=True)
        if frame.empty or (tier == "ddr" and kind != "read"):  # the DDR slide quotes reads only
            continue
        frame = frame.sort_values("cores_per_domain")
        label = kind if kind == "read" else kind.capitalize()
        fig.add_trace(go.Scatter(x=frame.cores_per_domain, y=frame.gbs, mode="lines+markers",
                                 name=f"SNC4 {label}", line=dict(color=color, dash=dash, width=2.2),
                                 marker=dict(symbol=symbol, size=8, color=color), error_y=errors(frame)))
        refs = frame[frame.quadrant_ref.notna()]
        if tier == "ddr":
            off_scale += [(int(c), v) for c, v in zip(refs.cores_per_domain, refs.quadrant_ref) if v > 80]
        if len(refs) and kind != "copy":
            fig.add_trace(go.Scatter(x=refs.cores_per_domain, y=refs.quadrant_ref, mode="markers",
                                     name=f"Quadrant {label}",
                                     marker=ref_marker(symbol + "-open", 10)))
    if tier == "ddr":
        q1c = load("q1c")
        # G16 (TWO_MODES.md section 3.2, estimated): k = 3: 37-45, k = 5: 45-56, k = 6: 54-66 GB/s.
        for k, lo, hi in ((3, 37, 45), (5, 45, 56), (6, 54, 66)):
            band(fig, k - 0.35, k + 0.35, lo, hi)
        fig.add_trace(go.Scatter(x=[None], y=[None], mode="markers", name="G16 (estimated)",
                                 marker=dict(symbol="square", size=11, color=RANGE_COLOR)))
        extra = q1c[q1c.block.eq("ghybrid")].sort_values("k") if len(q1c) else q1c
        if len(extra):
            lab = [f"k = {int(k)}, THP off" if t == "off" else f"k = {int(k)}" for k, t in zip(extra.k, extra.thp)]
            fig.add_trace(go.Scatter(x=extra.k, y=extra.gbs, mode="markers", name="Q1c (block ghybrid)", text=lab,
                                     marker=dict(symbol="x", size=10, color=HYBRID_COLOR), error_y=errors(extra)))
        q1d = load("q1d")
        # Block gddr: the same 4 readers alone on CPUs 1-4 (CPUs 10-13 read as 0-3 and are given in the slide text).
        hit = q1d[q1d.key.eq("c01")] if len(q1d) else q1d
        if len(hit):
            fig.add_trace(go.Scatter(x=[4], y=hit.gbs, mode="markers", name="4 on CPUs 1–4 (gddr)",
                                     marker=dict(symbol="star", size=12, color=DDR_COLOR,
                                                 line=dict(width=1, color="white")), error_y=errors(hit)))
    style(fig, w, h, margin=dict(l=62, r=10, t=70, b=60))
    fig.update_layout(legend=legend_top(entrywidth=0.5, entrywidthmode="fraction"))
    ticks = [1, 2, 4, 6, 8, 10, 12, 14] if tier == "hbm" else [1, 2, 3, 4, 5, 6, 7, 10, 14]
    fig.update_xaxes(title_text="streaming cores on one domain", tickvals=ticks, range=[0, 14.8])
    fig.update_yaxes(title_text="useful GB/s (measured)", rangemode="tozero")
    fig.update_yaxes(range=[0, 260] if tier == "hbm" else [0, 80])
    if off_scale:
        text = "Quadrant read off scale:<br>" + ", ".join(f"{v:.0f} at {c}" for c, v in sorted(off_scale)) + " cores"
        fig.add_annotation(x=14.7, y=4, xanchor="right", yanchor="bottom", align="right", showarrow=False, text=text,
                           font=dict(size=SMALL, color=QUADRANT_COLOR))
    save(fig, name, w, h)


def fig_q2() -> None:
    """Q2: per-domain rate and socket rate against the number of domains streaming at once."""

    q2 = load("snc4_q2")
    w, h = 14.0, 3.6
    fig = make_subplots(rows=1, cols=2, horizontal_spacing=0.11)
    for kind, symbol, dash in (("read", "circle", "solid"), ("triad", "square", "dash")):
        f = q2[q2.kind.eq(kind)].sort_values("domains_active") if len(q2) else q2
        if f.empty:
            continue
        fig.add_trace(go.Scatter(x=f.domains_active, y=f.per_domain_gbs, mode="lines+markers", name=f"SNC4 {kind if kind == 'read' else 'Triad'}",
                                 line=dict(color=HBM_COLOR, dash=dash, width=2.2),
                                 marker=dict(symbol=symbol, size=8, color=HBM_COLOR)), 1, 1)
        fig.add_trace(go.Scatter(x=f.domains_active, y=f.socket_gbs, mode="lines+markers", showlegend=False,
                                 line=dict(color=HBM_COLOR, dash=dash, width=2.2),
                                 marker=dict(symbol=symbol, size=8, color=HBM_COLOR), error_y=errors(f, "socket_gbs")),
                      1, 2)
        refs = f[f.quadrant_ref.notna()]
        fig.add_trace(go.Scatter(x=refs.domains_active, y=refs.quadrant_ref, mode="markers+lines",
                                 name=f"Quadrant {kind if kind == 'read' else 'Triad'}",
                                 line=dict(color=QUADRANT_COLOR, dash="dash", width=1.4),
                                 marker=ref_marker(symbol + "-open", 10)), 1, 2)
    one = val(q2, "per_domain_gbs", kind="read", domains_active=1)
    if ok(one):  # P2b (estimated): four domains at 0.55-0.75 x one domain alone
        band(fig, 3.75, 4.25, 0.55 * one, 0.75 * one, 1, 1)
        fig.add_annotation(x=4.27, y=0.65 * one, text="P2b", showarrow=False, xanchor="left",
                           font=dict(size=SMALL, color=PENDING_INK), row=1, col=1)
    style(fig, w, h, margin=dict(l=62, r=10, t=30, b=60))
    fig.update_layout(legend=legend_top())
    fig.update_xaxes(title_text="domains streaming at once", tickvals=[1, 2, 3, 4], range=[0.7, 4.6])
    fig.update_yaxes(title_text="GB/s (measured)", row=1, col=1, range=[0, 250])
    fig.update_yaxes(row=1, col=2, range=[0, 780])
    for x, text in ((0.0, "per domain"), (0.555, "socket total")):
        fig.add_annotation(text=f"<b>{text}</b>", x=x + 0.01, y=0.02, xref="paper", yref="paper", xanchor="left",
                           yanchor="bottom", showarrow=False, font=dict(size=SMALL, color=INK))
    save(fig, "q2_domains", w, h)


def fig_q3_operating_point() -> None:
    """Q3: GB/s, PCU clipping and uncore clock against the streaming cores of socket 0 (HBM read)."""

    q3 = load("snc4_q3")
    w, h = 14.0, 4.1
    fig = make_subplots(rows=1, cols=2, column_widths=[0.54, 0.46], horizontal_spacing=0.17,
                        specs=[[{}, {"secondary_y": True}]])
    reads = q3[q3.kind.eq("read") & q3.tier.eq("hbm")] if len(q3) else q3
    shades = {1: 0.62, 2: 0.45, 3: 0.25, 4: 0.0}
    for d in (4,):  # 1-3 domains of 14 cores are Q2's points
        f = reads[reads.layout.eq("spread") & reads.domains_active.eq(d)].sort_values("total_cores")
        if f.empty:
            continue
        fig.add_trace(go.Scatter(x=f.total_cores, y=f.gbs, mode="lines+markers",
                                 name="4 × k",
                                 line=dict(color=tint(HBM_COLOR, shades[d]), width=2.6 if d == 4 else 1.8),
                                 marker=dict(size=7 if d == 4 else 6, color=tint(HBM_COLOR, shades[d]))), 1, 1)
    packed = reads[reads.layout.eq("packed")].sort_values("total_cores")
    if len(packed):
        fig.add_trace(go.Scatter(x=packed.total_cores, y=packed.gbs, mode="lines+markers", name="packed",
                                 line=dict(color=INK, dash="dot", width=1.8), marker=dict(symbol="square-open", size=7, color=INK)),
                      1, 1)
    refs = reads[reads.quadrant_ref.notna()].drop_duplicates("total_cores")
    refs = refs[refs.total_cores.ge(14)]
    if len(refs):
        fig.add_trace(go.Scatter(x=refs.total_cores, y=refs.quadrant_ref, mode="markers+lines", name="Quadrant",
                                 line=dict(color=QUADRANT_COLOR, dash="dash", width=1.4), marker=ref_marker()), 1, 1)
    four = reads[reads.layout.eq("spread") & reads.domains_active.eq(4)].sort_values("total_cores")
    if len(four):
        fig.add_trace(go.Scatter(x=four.total_cores, y=100 * four.pcu_clip, mode="lines+markers", name="clip %",
                                 line=dict(color=tint(HBM_COLOR, 0.5), width=2.2), legend="legend2",
                                 marker=dict(size=7, symbol="square", color=tint(HBM_COLOR, 0.5))), 1, 2, secondary_y=False)
        fig.add_trace(go.Scatter(x=four.total_cores, y=four.uncore_ghz, mode="lines+markers", name="uncore",
                                 line=dict(color=HBM_COLOR, width=2.4), marker=dict(size=7, color=HBM_COLOR),
                                 legend="legend2"), 1, 2, secondary_y=True)
        fig.add_trace(go.Scatter(x=four.total_cores, y=four.bzy_mhz / 1000, mode="lines+markers", name="core busy",
                                 line=dict(color=INK, width=1.6, dash="dot"), legend="legend2",
                                 marker=dict(size=6, color=INK, symbol="triangle-up")), 1, 2, secondary_y=True)
    else:
        pending(fig, "data pending (blocks q3a, q3b)")
    style(fig, w, h, margin=dict(l=62, r=58, t=30, b=64))
    inside = dict(xanchor="right", yanchor="bottom", y=0.03, bgcolor="rgba(255,255,255,0.85)", font=dict(size=SMALL),
                  tracegroupgap=0)
    fig.update_layout(legend=legend_top(), legend2=legend_top(x=0.58))
    fig.update_xaxes(title_text="streaming cores on socket 0", tickvals=[14, 24, 32, 40, 48, 56], range=[10, 59], row=1, col=1)
    fig.update_xaxes(title_text="streaming cores on socket 0", tickvals=[16, 24, 32, 40, 48, 56], range=[13, 59], row=1, col=2)
    fig.update_yaxes(title_text="GB/s (measured)", rangemode="tozero", row=1, col=1)
    fig.update_yaxes(title_text="clip % (measured)", range=[0, 105], row=1, col=2, secondary_y=False)
    fig.update_yaxes(title_text="GHz (measured)", range=[0, 2.8], tickvals=[0, 0.5, 1, 1.5, 2, 2.5], row=1, col=2,
                     secondary_y=True, showgrid=False)
    save(fig, "q3_operating_point", w, h)


def fig_q3_energy() -> None:
    """Q3: energy per useful byte (socket-0 package, derived) against useful GB/s (measured)."""

    q3, comp = load("snc4_q3"), load("comparison")
    w, h = 8.4, 5.0
    fig = go.Figure()
    for kind, symbol in (("read", "circle"), ("triad", "square")):
        f = q3[q3.kind.eq(kind) & q3.tier.eq("hbm")] if len(q3) else q3
        if f.empty:
            continue
        fig.add_trace(go.Scatter(x=f.gbs, y=f.pj_per_useful_byte, mode="markers", name=f"SNC4 HBM {kind}",
                                 marker=dict(symbol=symbol if kind == "read" else symbol + "-open", size=7,
                                             color=HBM_COLOR, line=dict(width=1.4, color=HBM_COLOR))))
    ddr = q3[q3.tier.eq("ddr")] if len(q3) else q3
    if len(ddr):
        fig.add_trace(go.Scatter(x=ddr.gbs, y=ddr.pj_per_useful_byte, mode="markers", name="SNC4 DDR read",
                                 marker=dict(symbol="circle", size=7, color=DDR_COLOR)))
    q56 = row(comp, name="q3_read_hbm_k14_d4_spread_random")
    if q56 is not None and ok(q56.quadrant_pkg_w, q56.quadrant_value):
        fig.add_trace(go.Scatter(x=[q56.quadrant_value], y=[1000 * q56.quadrant_pkg_w / q56.quadrant_value],
                                 mode="markers", name="Quadrant read, 56", marker=ref_marker("circle-open", 12)))
    s56 = row(q3, name="q3_read_hbm_k14_d4_spread_random")
    if s56 is not None:  # P3c (estimated): 600-700 pJ per useful byte at 56 cores
        band(fig, s56.gbs - 25, s56.gbs + 25, 600, 700)
        fig.add_annotation(x=s56.gbs - 27, y=math.log10(650), text="P3c", showarrow=False, xanchor="right",
                           font=dict(size=SMALL, color=PENDING_INK))
    style(fig, w, h, margin=dict(l=62, r=10, t=50, b=56))
    fig.update_layout(legend=legend_top())
    fig.update_xaxes(title_text="useful GB/s (measured)", range=[0, 780])
    fig.update_yaxes(title_text="pJ/B (derived)", type="log", tickvals=[500, 700, 1000, 2000, 3000],
                     range=[math.log10(420), math.log10(4000)])
    save(fig, "q3_energy", w, h)


DECOMPOSITION_CASES = (  # socket-matched: each SNC4 socket against the same socket of hbm14
    ("q3_read_hbm_k14_d1_spread_random", "1 domain, 14 *"),
    ("q3_read_hbm_k14_d2_spread_random", "2 domains, 28"),
    ("q3_read_hbm_k14_d3_spread_random", "3 domains, 42"),
    ("q3_read_hbm_k14_d4_spread_random", "socket 0, 56"),
    ("q5_read_hbm_k14_s1_random", "socket 1, 56"),
    ("q5_read_hbm_k14_d8_random · socket 0 half", "both, socket 0"),
    ("q5_read_hbm_k14_d8_random · socket 1 half", "both, socket 1"),
)  # the 56-core Triad is left out: its Quadrant reference has one launch, so its ratio is not rated
SOCKET_CASES = ("anchor_q2q5_read_hbm_k14_d4_random", "q3_read_hbm_k14_d4_spread_random", "q5_read_hbm_k14_s1_random",
                "q5_read_hbm_k14_d8_random · socket 0 half", "q5_read_hbm_k14_d8_random · socket 1 half")


def needed_counts(comp: pd.DataFrame, ref: pd.DataFrame) -> dict:
    """Counts of SNC4 cases that need a Quadrant run: from needed_counts.csv when present, else from comparison.csv."""

    path = TABLES / "needed_counts.csv"
    if path.exists():
        f = pd.read_csv(path).set_index("count").cases_needed
        aliases = int(comp.drop_duplicates("name").verdict.astype(str).eq("no reference").sum()) - int(f["no_reference"])
        return {"noRefDistinct": int(f["no_reference"]), "noRefAliases": aliases,
                "noRefCrossTile": int(f["cross_tile_no_reference"]),
                "noRefGapNotListed": int(f["gap_not_in_reference"]), "oneLaunchRef": int(f["one_launch_reference"])}
    rows = comp.drop_duplicates("name")
    distinct = rows[rows.verdict.astype(str).eq("no reference") & rows.same_as.isna()]
    return {"noRefDistinct": len(distinct),
            "noRefAliases": int(rows.verdict.astype(str).eq("no reference").sum()) - len(distinct),
            "noRefCrossTile": int(distinct.mem_role.astype(str).str.contains("tile").sum()),
            "noRefGapNotListed": int((~distinct.name.isin(ref.snc4_case)).sum()),
            "oneLaunchRef": int(rows.verdict.astype(str).str.startswith("reference has 1 launch").sum())}


def fig_decomposition() -> None:
    """The socket-matched cross-mode ratio as a product of uncore clock, controller GB/s per uncore GHz and
    useful/controller bytes. Descriptive only: the per-GHz factor also differs between hbm13's own sockets.

    Log-scale stacked bars: the three segments add up to ln(ratio), marked by the diamond and printed on the right.
    Rows are reads unless marked; * marks the only unclipped row.
    """

    dec = load("decomposition")
    w, h = 8.4, 4.5
    fig = go.Figure()
    rows = [(n, label) for n, label in DECOMPOSITION_CASES if row(dec, name=n) is not None]
    labels = [label for _, label in rows]
    parts = (("clock_factor", "uncore clock", "#A6A6A6"),
             ("per_ghz_factor", "ctrl GB/s per GHz", "#4D4D4D"),
             ("bytes_factor", "useful / ctrl bytes", "#D9D9D9"))
    for key, name, color in parts:
        values = [math.log(val(dec, key, name=n)) for n, _ in rows]
        fig.add_trace(go.Bar(y=labels, x=values, orientation="h", name=name, marker_color=color, width=0.66))
    ratio = [val(dec, "decomposition_ratio", name=n) for n, _ in rows]
    fig.add_trace(go.Scatter(y=labels, x=[math.log(r) for r in ratio], mode="markers", name="SNC4 ÷ Quadrant",
                             marker=dict(symbol="diamond", size=9, color=HBM_COLOR, line=dict(width=1, color="white"))))
    for label, r in zip(labels, ratio):
        fig.add_annotation(x=math.log(1.62), y=label, text=f"{r:.2f}×", showarrow=False, xanchor="right",
                           font=dict(size=SMALL, color=INK))
    fig.add_vrect(x0=math.log(0.95), x1=math.log(1.05), fillcolor=RANGE_COLOR, opacity=0.5, line_width=0, layer="below")
    ticks = [0.8, 1.0, 1.2, 1.4]
    style(fig, w, h, margin=dict(l=8, r=8, t=50, b=8))
    fig.update_layout(barmode="relative", legend=legend_top(x=-0.42, y=1.0, entrywidth=140))
    fig.update_xaxes(tickvals=[math.log(t) for t in ticks], ticktext=[f"{t:.1f}×" for t in ticks], tickangle=0,
                     range=[math.log(0.78), math.log(1.64)], title_text=None, zeroline=True, zerolinecolor="#555555",
                     showgrid=True, gridcolor="#EEEEEE")
    fig.update_yaxes(autorange="reversed", ticks="", showgrid=False, tickfont=dict(size=SMALL), tickmode="array",
                     tickvals=labels, ticktext=labels)
    save(fig, "decomposition", w, h)


def fig_q4() -> None:
    """Q4 and Q10: where one domain's (and one socket's) pages live, against the Quadrant cells on the same CPUs."""

    q4, q10, q1 = load("snc4_q4"), load("q10"), load("snc4_q1")
    light, lighter = tint(HBM_COLOR, 0.4), tint(HBM_COLOR, 0.6)
    one = [  # label, (table, key, value), colour, predicted range (fraction of own HBM), Quadrant reference
        ("own HBM", (q10, "placement", "membind local HBM"), HBM_COLOR, None, ("q4", "q4_read_hbm_local_k14_d1_random")),
        ("own DDR", (q10, "placement", "membind local DDR"), DDR_COLOR, None, ("q1", "q1_read_ddr_k14_d1_random")),
        ("membind own DDR + HBM", (q10, "placement", "membind local DDR + HBM"), HYBRID_COLOR, None, None),
        ("interleave own HBM + DDR", (q10, "placement", "interleave local HBM + DDR"), HYBRID_COLOR, None, None),
        ("next tile's HBM", (q10, "placement", "membind next tile's HBM"), HBM_COLOR, (0.60, 0.85), None),
        ("interleave 4 HBM, THP on", (q4, "name", "q4_read_hbm_interleave_k14_d1_thpon_random"), light, (0.70, 0.95),
         ("q4", "q4_read_hbm_interleave_k14_d1_thpon_random")),
        ("interleave 4 HBM, THP off", (q4, "name", "q4_read_hbm_interleave_k14_d1_thpoff_random"), lighter, None, None),
        ("other socket's HBM", (q10, "placement", "membind other socket's HBM"), HBM_COLOR, (0.15, 0.35),
         ("q4", "q4_read_hbm_remote_k14_d1_random")),
    ]
    sock = [
        ("4 processes, own HBM each", (q10, "placement", "4 processes, membind local HBM each"), HBM_COLOR, None,
         ("q4", "q4_read_hbm_firsttouch_k56_s0_random")),
        ("1 process, first touch", (q10, "placement", "1 process, first touch over 4 HBM nodes"), HBM_COLOR, None, None),
        ("1 process, interleave, THP on", (q4, "name", "q4_read_hbm_interleave_k56_s0_thpon_random"), light, None,
         ("q4", "q4_read_hbm_interleave_k56_s0_thpon_random")),
        ("1 process, interleave, THP off", (q4, "name", "q4_read_hbm_interleave_k56_s0_thpoff_random"), lighter, None, None),
        ("1 process, one HBM node", (q10, "placement", "1 process, membind s0d0's HBM node"), HBM_COLOR, None, None),
        ("1 process, no policy (DDR)", (q10, "placement", "1 process, no policy (OS default)"), DDR_COLOR, None, None),
    ]
    local = val(q10, "gbs", placement="membind local HBM")
    for name, cases, title, xmax in (("q4_domain", one, "GB/s (measured), 14 cores", 265),
                                     ("q4_socket", sock, "GB/s (measured), 56 cores", 800)):
        w, h = 7.0, 3.95
        fig = go.Figure()
        labels = [c[0] for c in cases]
        values = [val(t, "gbs", **{k: v}) for _, (t, k, v), _, _, _ in cases]
        fig.add_trace(go.Bar(y=labels, x=values, orientation="h", marker_color=[c[2] for c in cases], showlegend=False,
                             text=[f"{v:.0f}" for v in values], textposition="outside", cliponaxis=False,
                             textfont=dict(size=SMALL, color=INK), width=0.7))
        for i, c in enumerate(cases):
            if c[3] and ok(local):
                band(fig, c[3][0] * local, c[3][1] * local, i - 0.47, i + 0.47)
        refs = []
        for label, _, _, _, ref in cases:
            if ref:
                v = val(q4 if ref[0] == "q4" else q1, "quadrant_ref", name=ref[1])
                if ok(v):
                    refs.append((label, v))
        fig.add_trace(go.Scatter(y=[r[0] for r in refs], x=[r[1] for r in refs], mode="markers",
                                 name="Quadrant, same CPUs", marker=ref_marker("diamond-open", 11)))
        if name == "q4_domain":
            fig.add_trace(go.Scatter(x=[None], y=[None], mode="markers", name="predicted (est.)",
                                     marker=dict(symbol="square", size=11, color=RANGE_COLOR)))
        style(fig, w, h, margin=dict(l=8, r=26, t=24, b=44))
        fig.update_layout(legend=legend_top(x=-0.75))
        fig.update_yaxes(autorange="reversed", ticks="", tickfont=dict(size=SMALL), tickmode="array", tickvals=labels,
                         ticktext=labels)
        fig.update_xaxes(title_text=title, range=[0, xmax], title_font=dict(size=SMALL))
        save(fig, name, w, h)


def tile_class(a: int, b: int) -> str:
    """The pair class of tiles a and b on the 2 x 2 grid (0 1 / 2 3)."""

    if a == b:
        return "own"
    return {frozenset((0, 1)): "row", frozenset((2, 3)): "row", frozenset((0, 2)): "column",
            frozenset((1, 3)): "column"}.get(frozenset((a, b)), "diagonal")


def fig_q4b() -> None:
    """Q4b: socket 0's cross-tile read matrix (reader domain x target tile), and all four domains crossing at once."""

    q4b, q4all = load("q4b"), load("q4b_all")
    w, h = 14.0, 3.9
    fig = make_subplots(rows=1, cols=2, column_widths=[0.62, 0.38], horizontal_spacing=0.11)
    panel(fig, "one domain at a time, 14 cores", 0.0)
    panel(fig, "four domains crossing at once", 0.66)
    readers = [f"s0d{i}" for i in range(4)]
    tiles = [f"tile {t}" for t in range(4)]
    known = {(r.reader, int(r.target_tile)): (r.gbs, r.ratio) for r in q4b.itertuples()} if len(q4b) else {}
    z = [[known.get((r, t), (None, None))[1] for t in range(4)] for r in readers]
    text = [[(f"{known[(r, t)][1]:.2f}×<br>{tile_class(int(r[-1]), t)}"
              if (r, t) in known else "") for t in range(4)] for r in readers]
    fig.add_trace(go.Heatmap(z=z, x=tiles, y=readers, text=text, texttemplate="%{text}", textfont=dict(size=12),
                             colorscale=[[0, "#FFFFFF"], [1, HBM_COLOR]], zmin=0.2, zmax=1.25, showscale=False,
                             xgap=3, ygap=3), 1, 1)
    fig.update_yaxes(autorange="reversed", title_text="reading domain", row=1, col=1, showline=False, ticks="")
    fig.update_xaxes(title_text="pages on the HBM node of", row=1, col=1, showgrid=False, showline=False, ticks="")
    f = q4all.sort_values("offset")
    anchor = f.anchor_gbs.iloc[0]
    xs = ["own HBM"] + [f"tile + {int(o)}" for o in f.offset]
    ys = [anchor] + list(f.gbs)
    fig.add_trace(go.Bar(x=xs, y=ys, marker_color=[HBM_COLOR] + [tint(HBM_COLOR, 0.4)] * (len(xs) - 1), showlegend=False,
                         text=[f"{v:.0f}" for v in ys], textposition="outside", cliponaxis=False, width=0.6,
                         textfont=dict(size=SMALL, color=INK)), 1, 2)
    for i in range(1, len(xs)):  # G4 (estimated): 0.55-0.80 x the all-local anchor
        band(fig, i - 0.42, i + 0.42, 0.55 * anchor, 0.80 * anchor, 1, 2)
    fig.add_annotation(x=len(xs) - 0.5, y=0.80 * anchor, text="G4", showarrow=False, yanchor="bottom", xanchor="right",
                       font=dict(size=SMALL, color=PENDING_INK), row=1, col=2)
    style(fig, w, h, legend=False, margin=dict(l=8, r=10, t=26, b=62))
    fig.update_xaxes(ticks="", row=1, col=2, title_text="every domain reads")
    fig.update_yaxes(title_text="GB/s (measured)", range=[0, 800], row=1, col=2)
    save(fig, "q4b_cross_tile", w, h)


def fig_q5() -> None:
    """Q5 and Q1b: each socket alone and both at once (read, Triad); every domain's local read."""

    q5t, q1b = load("q5_tidy"), load("q1b")
    w, h = 14.0, 3.6
    fig = make_subplots(rows=1, cols=2, column_widths=[0.52, 0.48], horizontal_spacing=0.10)
    panel(fig, "Q1b: each domain alone, 14 cores", 0.62)
    names = {"s0_gbs": "socket 0", "s1_gbs": "socket 1", "both_gbs": "both"}
    for kind, color in (("read", HBM_COLOR), ("triad", tint(HBM_COLOR, 0.45))):
        f = q5t[q5t.kind.eq(kind)] if len(q5t) else q5t
        if f.empty:
            continue
        x = [names[c] for c in f.case]
        fig.add_trace(go.Bar(x=x, y=f.gbs, name=f"SNC4 {kind}", marker_color=color, offsetgroup=kind,
                             text=[f"{v:.0f}" for v in f.gbs], textposition="outside", textfont=dict(size=SMALL, color=INK),
                             cliponaxis=False), 1, 1)
        refs = f[f.quadrant_ref.notna()]
        fig.add_trace(go.Scatter(x=[names[c] for c in refs.case], y=refs.quadrant_ref, mode="markers",
                                 name="Quadrant", showlegend=kind == "read",
                                 marker=ref_marker("diamond-open", 11), offsetgroup=kind), 1, 1)
    if q5t.empty:
        pending(fig, "data pending (block q2q5)", xref="x domain", yref="y domain")
    if len(q1b) and {"domain", "gbs"} <= set(q1b.columns):
        f = q1b.sort_values("domain")
        fig.add_trace(go.Bar(x=f.domain, y=f.gbs, marker_color=[HBM_COLOR if d.startswith("s0") else tint(HBM_COLOR, 0.3)
                                                                  for d in f.domain], showlegend=False,
                             text=[f"{v:.0f}" for v in f.gbs], textposition="inside", insidetextanchor="end",
                             textfont=dict(size=12, color="white"), cliponaxis=False), 1, 2)
        base = val(q1b, "gbs", domain="s0d0")
    else:
        domains = [f"s{s_}d{i}" for s_ in (0, 1) for i in range(4)]
        base = val(load("snc4_q1"), "gbs", name="q1_read_hbm_k14_d1_random")
        fig.add_trace(go.Bar(x=domains, y=[base] + [None] * 7, marker_color=HBM_COLOR, showlegend=False,
                             text=[f"{base:.0f}" if ok(base) else ""] + [""] * 7, textposition="outside",
                             cliponaxis=False), 1, 2)
        pending(fig, "s0d1–s0d3: pending (q7q8)<br>s1d0–s1d3: pending (gtile)", xref="x2 domain", yref="y2 domain",
                x=0.6, y=0.45, size=SMALL)
    if ok(base):  # G1 (estimated): every domain within 5% of s0d0
        fig.add_hrect(y0=0.95 * base, y1=1.05 * base, fillcolor=RANGE_COLOR, opacity=0.8, line_width=0, layer="below",
                      row=1, col=2)
        fig.add_annotation(x=7.5, y=1.05 * base, text="G1", showarrow=False, yanchor="bottom", xanchor="right",
                           font=dict(size=SMALL, color=PENDING_INK), row=1, col=2)
    style(fig, w, h, margin=dict(l=8, r=8, t=30, b=40))
    fig.update_layout(barmode="group", scattermode="group", legend=legend_top(title=dict(text="<b>Q5</b> ", font=dict(size=SMALL))))
    fig.update_xaxes(ticks="", tickangle=0)
    fig.update_xaxes(tickfont=dict(size=SMALL), row=1, col=2)
    fig.update_yaxes(title_text="GB/s (measured)", range=[0, 1750], row=1, col=1)
    fig.update_yaxes(range=[0, 270], row=1, col=2)
    save(fig, "q5_sockets", w, h)


def fig_q6() -> None:
    """Q6 and Q6b: idle dependent-load latency by target, and local latency against streaming neighbours."""

    q6, q6b = load("snc4_q6"), load("q6b")
    ref = reference()
    w, h = 14.0, 3.6
    fig = make_subplots(rows=1, cols=2, column_widths=[0.58, 0.42], horizontal_spacing=0.09)
    targets = ["own", "row", "column", "diagonal", "socket 1"]
    names = {0: "own", 1: "row", 2: "column", 3: "diagonal"}
    for tier, color, sym in (("hbm", HBM_COLOR, "circle"), ("ddr", DDR_COLOR, "square")):
        points = {names[int(r.offset)]: r.latency_ns for r in q6b[q6b.tier.eq(tier)].itertuples()}
        points["socket 1"] = val(q6, "latency_ns", tier=tier, locality="remote", neighbours=0)
        xs = [t for t in targets if ok(points.get(t))]
        fig.add_trace(go.Scatter(x=xs, y=[points[t] for t in xs], mode="markers+lines+text", name=f"SNC4 {tier.upper()}",
                                 text=[f"{points[t]:.0f}" for t in xs], textposition="top center" if tier == "hbm" else "bottom center",
                                 textfont=dict(size=SMALL, color=color),
                                 line=dict(color=color, width=2), marker=dict(symbol=sym, size=9, color=color)), 1, 1)
        q = {}
        for role, label in (("local", "own"), ("remote", "socket 1")):
            hit = ref[ref.snc4_case.eq(f"q6_latency_{role}_{tier}_n00")]
            if len(hit) and hit.quadrant_value.iloc[0]:
                q[label] = float(hit.quadrant_value.iloc[0])
        fig.add_trace(go.Scatter(x=list(q), y=list(q.values()), mode="markers", name=f"Quadrant {tier.upper()}",
                                 marker=ref_marker(sym + "-open", 11)), 1, 1)
        loaded_q = {}
        for n in (0, 4, 13):
            hit = ref[ref.snc4_case.eq(f"q6_latency_local_{tier}_n{n:02d}")]
            if len(hit) and hit.quadrant_value.iloc[0]:
                loaded_q[n] = float(hit.quadrant_value.iloc[0])
        fig.add_trace(go.Scatter(x=list(loaded_q), y=list(loaded_q.values()), mode="markers+lines", showlegend=False,
                                 line=dict(color=QUADRANT_COLOR, dash="dash", width=1.3), marker=ref_marker(sym + "-open", 11)),
                      1, 2)
        f = q6[q6.tier.eq(tier) & q6.locality.eq("local")].sort_values("neighbours")
        fig.add_trace(go.Scatter(x=f.neighbours, y=f.latency_ns, mode="markers+lines", showlegend=False,
                                 line=dict(color=color, width=2), marker=dict(symbol=sym, size=9, color=color)), 1, 2)
    qhbm = ref[ref.snc4_case.eq("q6_latency_local_hbm_n00")]
    if len(qhbm) and qhbm.quadrant_value.iloc[0]:  # P6a (estimated): SNC4 local HBM 5-20 ns below Quadrant
        q0 = float(qhbm.quadrant_value.iloc[0])
        band(fig, -0.3, 0.3, q0 - 20, q0 - 5, 1, 1)
        fig.add_annotation(x=-0.32, y=q0 - 12.5, text="P6a", showarrow=False, xanchor="right",
                           font=dict(size=SMALL, color=PENDING_INK), row=1, col=1)
    style(fig, w, h, margin=dict(l=8, r=8, t=30, b=64))
    fig.update_layout(legend=legend_top())
    fig.update_xaxes(categoryorder="array", categoryarray=targets, ticks="", title_text="idle, CPU 0 to the node of",
                     tickangle=0, range=[-0.9, 4.5], row=1, col=1)
    fig.update_xaxes(title_text="own node, streaming neighbours", tickvals=[0, 4, 13], range=[-1.5, 14], row=1, col=2)
    fig.update_yaxes(title_text="ns (measured)", range=[0, 330], row=1, col=1)
    fig.update_yaxes(range=[0, 450], row=1, col=2)
    save(fig, "q6_latency", w, h)


def fig_q7q8() -> None:
    """Q7: random data against constants and zeros. Q8: each domain's share of socket 0's HBM controller bytes, by box."""

    q7, shares = load("snc4_q7"), load("q8_shares")
    ref = reference()
    w, h = 14.0, 3.5
    fig = make_subplots(rows=1, cols=2, column_widths=[0.46, 0.54], horizontal_spacing=0.11)
    panel(fig, "Q8: HBM CAS bytes by box", 0.62)
    for cores, color, label in ((14, tint(HBM_COLOR, 0.6), "1 × 14"), (32, tint(HBM_COLOR, 0.35), "4 × 8"),
                                (56, HBM_COLOR, "4 × 14")):
        f = q7[q7.total_cores.eq(cores)]
        x = ["random"] + list(f.pattern)
        y = [f.random_gbs.iloc[0]] + list(f.gbs)
        fig.add_trace(go.Bar(x=x, y=y, name=label, marker_color=color, offsetgroup=str(cores),
                             text=[f"{v:.0f}" for v in y], textposition="outside", cliponaxis=False,
                             textfont=dict(size=12, color=INK)), 1, 1)
    qref = {}
    hit = ref[ref.snc4_case.eq("q3_read_hbm_k14_d4_spread_random")]
    if len(hit) and hit.dec9_value.iloc[0]:
        qref["random"] = float(hit.dec9_value.iloc[0])
    for pattern in ("const", "zero"):
        hit = ref[ref.snc4_case.eq(f"q7_read_hbm_k14_d4_{pattern}")]
        if len(hit) and hit.quadrant_value.iloc[0]:
            qref[pattern] = float(hit.quadrant_value.iloc[0])
    fig.add_trace(go.Scatter(x=list(qref), y=list(qref.values()), mode="markers", name="Quadrant",
                             marker=ref_marker("diamond-open", 11), offsetgroup="56"), 1, 1)
    f = shares[shares.tier.eq("hbm")]
    domains = sorted(f.domain.unique())
    boxes = sorted(f.box.unique())
    z = [[val(f, "share", domain=d, box=b) for b in boxes] for d in domains]
    fig.add_trace(go.Heatmap(z=z, x=boxes, y=[f"s0d{d.split('.')[-1]}" for d in domains], showscale=False,
                             colorscale=[[0, "#FFFFFF"], [1, HBM_COLOR]], zmin=0, zmax=0.125, xgap=1, ygap=3), 1, 2)
    for i in range(4):
        tot = sum(v for b, v in zip(boxes, z[i]) if 8 * i <= b < 8 * i + 8)
        fig.add_annotation(x=8 * i + 3.5, y=i, text=f"{100 * tot:.1f}%", showarrow=False, font=dict(size=SMALL, color="white"),
                           row=1, col=2)
    style(fig, w, h, margin=dict(l=8, r=8, t=30, b=60))
    fig.update_layout(barmode="group", scattermode="group",
                      legend=legend_top(title=dict(text="<b>Q7</b> ", font=dict(size=SMALL))))
    fig.update_yaxes(title_text="GB/s (measured)", range=[0, 820], row=1, col=1)
    fig.update_xaxes(ticks="", title_text="data pattern, HBM read", row=1, col=1)
    fig.update_yaxes(autorange="reversed", ticks="", showline=False, row=1, col=2)
    fig.update_xaxes(title_text="HBM box of socket 0", tickvals=[0, 8, 16, 24, 31], showline=False,
                     row=1, col=2)
    save(fig, "q7q8_pattern_boxes", w, h)


def fig_hybrid() -> None:
    """Q9 and Q9b: h of 14 cores per domain on local HBM, 14 - h on local DDR; each member's part stacked, with the
    HBM members' rate alone (same cores, nothing on DDR) as a marker."""

    q9, q9b, mem = load("q9"), load("q9b"), load("q9_members")
    w, h = 14.0, 3.5
    fig = make_subplots(rows=1, cols=2, horizontal_spacing=0.09)
    data = pd.concat([q9, q9b], ignore_index=True)
    for col, domains, bounds in ((1, 1, (0.90, 1.00, "G14")), (2, 4, (0.90, 1.05, "G15"))):
        f = data[data.domains.eq(domains)].sort_values("h")
        base = f.base_gbs.iloc[0]
        xs = [str(int(v)) for v in f.h] + ["14"]
        fig.add_trace(go.Bar(x=xs[:-1], y=f.hbm_gbs, name="HBM cores, mixed", marker_color=HBM_COLOR,
                             showlegend=col == 1), 1, col)
        fig.add_trace(go.Bar(x=xs[:-1], y=f.ddr_gbs, name="DDR cores, mixed", marker_color=DDR_COLOR,
                             showlegend=col == 1, text=[f"{v:.0f}" for v in f.gbs], textposition="outside",
                             cliponaxis=False, textfont=dict(size=SMALL, color=INK)), 1, col)
        fig.add_trace(go.Bar(x=["14"], y=[base], name="HBM only", marker_color=tint(HBM_COLOR, 0.35),
                             showlegend=col == 1, text=[f"{base:.0f}"], textposition="outside", cliponaxis=False,
                             textfont=dict(size=SMALL, color=INK)), 1, col)
        m = mem[mem.domains.eq(domains) & mem.tier.eq("hbm") & mem.alone_gbs.notna()].sort_values("h")
        fig.add_trace(go.Scatter(x=[str(int(v)) for v in m.h], y=m.alone_gbs, mode="markers", name="HBM cores alone",
                                 marker=dict(symbol="line-ew-open", size=26, color="#111111", line=dict(width=2.4)),
                                 showlegend=col == 1), 1, col)
        lo, hi, tag = bounds
        fig.add_hrect(y0=lo * base, y1=hi * base, fillcolor=RANGE_COLOR, opacity=0.6, line_width=0, layer="below",
                      row=1, col=col)
        fig.add_annotation(x=-0.45, y=hi * base, text=tag, showarrow=False, yanchor="bottom", xanchor="left",
                           font=dict(size=SMALL, color=PENDING_INK), row=1, col=col)
        fig.update_xaxes(categoryorder="array", categoryarray=xs, row=1, col=col)
    style(fig, w, h, margin=dict(l=8, r=8, t=30, b=60))
    fig.update_layout(barmode="stack", legend=legend_top())
    fig.update_xaxes(ticks="")
    fig.update_xaxes(title_text="one domain, unclipped: h of 14 cores on HBM", row=1, col=1)
    fig.update_xaxes(title_text="four domains, clipped: h of 14 on HBM", row=1, col=2)
    fig.update_yaxes(title_text="GB/s (measured)", range=[0, 275], row=1, col=1)
    fig.update_yaxes(range=[0, 800], row=1, col=2)
    save(fig, "hybrid", w, h)


def fig_sweep() -> None:
    """Q1e (block gsweep): s0d0's local DDR read by CPU set: one CPU, 3 and 4 consecutive CPUs, by first CPU."""

    q1e = load("q1e")
    w, h = 8.4, 5.0
    fig = go.Figure()
    if len(q1e):
        d = q1e[q1e.domain.eq("s0d0") & q1e.stride.eq(1)]
        fig.add_hrect(y0=42, y1=52, fillcolor=RANGE_COLOR, opacity=0.6, line_width=0, layer="below")
        from hwbench.two_modes_analysis import sweep_groups  # the derived CPU groups (labelled on the slide)
        for g in (sweep_groups(q1e) or [])[1:]:
            fig.add_vline(x=g[0] - 0.5, line=dict(color=INK, width=1, dash="dot"))
        for k, symbol, amount, label in ((1, "circle", 0.6, "1 CPU"), (3, "square", 0.3, "3 consecutive"),
                                         (4, "diamond", 0.0, "4 consecutive")):
            part = d[d.k.eq(k)].copy()
            if part.empty:
                continue
            part["first"] = [int(c.split("–")[0]) for c in part.cpus.astype(str)]
            part = part.sort_values("first")
            fig.add_trace(go.Scatter(x=part["first"], y=part.gbs, mode="lines+markers", name=label,
                                     line=dict(color=tint(DDR_COLOR, amount), width=2),
                                     marker=dict(symbol=symbol, size=9, color=tint(DDR_COLOR, amount)),
                                     error_y=errors(part)))
        fig.add_trace(go.Scatter(x=[None], y=[None], mode="markers", name="42–52 (G23)",
                                 marker=dict(symbol="square", size=11, color=RANGE_COLOR)))
    else:
        pending(fig, "gsweep not measured yet")
    style(fig, w, h, margin=dict(l=62, r=10, t=60, b=60))
    fig.update_layout(legend=legend_top())
    fig.update_xaxes(title_text="first CPU of the set (s0d0, CPUs 0–13)", tickvals=list(range(14)), range=[-0.5, 13.5])
    fig.update_yaxes(title_text="useful GB/s (measured)", range=[0, 80])
    save(fig, "q1e_sweep", w, h)


def fig_drift() -> None:
    """The drift anchor (4 domains × 14 cores, local HBM read) that opens every block."""

    drift = load("drift")
    w, h = 8.4, 4.8
    fig = go.Figure()
    if len(drift):
        d = drift.reset_index(drop=True)
        labels, smokes = [], 0
        for b in d.block:
            if b == "smoke":
                smokes += 1
                b = f"smoke {smokes}"
            labels.append(b)
        med = d.gbs.median()
        fig.add_hrect(y0=0.95 * med, y1=1.05 * med, fillcolor=RANGE_COLOR, opacity=0.6, line_width=0, layer="below")
        fig.add_trace(go.Scatter(x=labels, y=d.gbs, mode="markers", marker=dict(size=10, color=HBM_COLOR),
                                 error_y=errors(d), name="anchor"))
        fig.add_hline(y=med, line=dict(color=INK, width=1, dash="dot"))
    style(fig, w, h, legend=False, margin=dict(l=62, r=10, t=10, b=60))
    fig.update_xaxes(ticks="", tickfont=dict(size=SMALL), tickangle=-55)
    fig.update_yaxes(title_text="useful GB/s (measured)", range=[600, 760])
    save(fig, "drift", w, h)


# ----------------------------------------------------------------------------------------------- numbers


class Numbers:
    def __init__(self) -> None:
        self.items: list[tuple[str, str]] = []

    def add(self, name: str, value: float, fmt: str = "{:.0f}") -> None:
        assert re.fullmatch(r"[A-Za-z]+", name), name
        if ok(value):  # a value the files do not hold gets no macro, so a slide that quotes it fails to build
            self.items.append((name, fmt.format(value)))

    def text(self, name: str, value: str) -> None:
        assert re.fullmatch(r"[A-Za-z]+", name), name
        self.items.append((name, value))

    def write(self, path: Path) -> None:
        lines = ["% Generated by plots.py from data/processed/two_modes and analysis/two_modes; do not edit."]
        lines += [f"\\newcommand{{\\V{n}}}{{{v}}}" for n, v in self.items]
        path.write_text("\n".join(lines) + "\n")


def pct(v: float) -> float:
    return 100 * v


def numbers() -> None:
    N = Numbers()
    q1, q2, q3, q4, q5 = (load(n) for n in ("snc4_q1", "snc4_q2", "snc4_q3", "snc4_q4", "snc4_q5"))
    dec, drift, comp = load("decomposition"), load("drift"), load("comparison")
    ref = reference()
    g = lambda f, col, **a: val(f, col, **a)  # noqa: E731

    # Q1, one domain and one socket
    n = "q1_read_hbm_k14_d1_random"
    N.add("domRead", g(q1, "gbs", name=n)); N.add("domReadLo", g(q1, "low", name=n)); N.add("domReadHi", g(q1, "high", name=n))
    N.add("domReadQ", g(q1, "quadrant_ref", name=n), "{:.1f}"); N.add("domReadRatio", g(q1, "ratio_to_ref", name=n), "{:.3f}")
    N.add("domReadPerCore", g(q1, "gbs_per_core", name=n), "{:.1f}")
    N.add("oneCoreRead", g(q1, "gbs", name="q1_read_hbm_k01_d1_random"), "{:.1f}")
    N.add("domTriad", g(q1, "gbs", name="q1_triad_hbm_k14_d1_random"))
    N.add("domTriadQ", g(q1, "quadrant_ref", name="q1_triad_hbm_k14_d1_random"))
    N.add("domTriadRatio", g(q1, "ratio_to_ref", name="q1_triad_hbm_k14_d1_random"), "{:.2f}")
    N.add("domCopy", g(q1, "gbs", name="q1_copy_hbm_k14_d1_random"))
    N.add("oneCoreReadQ", g(q1, "quadrant_ref", name="q1_read_hbm_k01_d1_random"), "{:.1f}")
    N.add("oneCoreReadRatio", g(q1, "ratio_to_ref", name="q1_read_hbm_k01_d1_random"), "{:.2f}")
    N.add("fourCoreReadRatio", g(q1, "ratio_to_ref", name="q1_read_hbm_k04_d1_random"), "{:.2f}")
    N.add("domSevenRead", g(q1, "gbs", name="q1_read_hbm_k07_d1_random"))
    N.add("domSevenReadQ", g(q1, "quadrant_ref", name="q1_read_hbm_k07_d1_random"))
    for kind, tag in (("read", "Read"), ("triad", "Triad"), ("copy", "Copy")):
        n = f"q1_{kind}_hbm_k14_d4_random"
        N.add(f"sock{tag}", g(q1, "gbs", name=n)); N.add(f"sock{tag}Q", g(q1, "quadrant_ref", name=n))
        N.add(f"sock{tag}Ratio", g(q1, "ratio_to_ref", name=n), "{:.2f}")
    # Q1, DDR
    for k, word in ((1, "One"), (2, "Two"), (4, "Four"), (7, "Seven"), (10, "Ten"), (14, "Fourteen")):
        N.add(f"ddrK{word}", g(q1, "gbs", name=f"q1_read_ddr_k{k:02d}_d1_random"), "{:.1f}")
    for kind, tag in (("copy", "Copy"), ("triad", "Triad")):
        N.add(f"ddr{tag}KTwo", g(q1, "gbs", name=f"q1_{kind}_ddr_k02_d1_random"), "{:.1f}")
        N.add(f"ddr{tag}KFour", g(q1, "gbs", name=f"q1_{kind}_ddr_k04_d1_random"), "{:.1f}")
    N.add("ddrDomQ", g(q1, "quadrant_ref", name="q1_read_ddr_k14_d1_random"))
    N.add("ddrDomRatio", g(q1, "ratio_to_ref", name="q1_read_ddr_k14_d1_random"), "{:.2f}")
    N.add("ddrSock", g(q1, "gbs", name="q1_read_ddr_k14_d4_random"))
    N.add("ddrSockQ", g(q1, "quadrant_ref", name="q1_read_ddr_k14_d4_random"))
    N.add("ddrSockRatio", g(q1, "ratio_to_ref", name="q1_read_ddr_k14_d4_random"), "{:.2f}")
    N.add("ddrSockEight", g(q3, "gbs", name="q3_read_ddr_k08_d4_spread_random"))
    q1c = load("q1c")
    for k, word in ((3, "Three"), (5, "Five"), (6, "Six")):
        N.add(f"ddrK{word}", g(q1c, "gbs", k=k, thp="default"), "{:.1f}")
    N.add("ddrKFourOff", g(q1c, "gbs", k=4, thp="off"), "{:.1f}")
    q1d = load("q1d")
    for key, word in (("c00", "ZeroThree"), ("c01", "OneFour"), ("c10", "TenThirteen"), ("c00_chase04ddr", "ChaseFour"),
                      ("c01_chase00ddr", "ChaseZero"), ("c01_chase00hbm", "ChaseHbm"), ("c00_chase14ddr", "ChaseOther")):
        N.add(f"gddr{word}", g(q1d, "gbs", key=key), "{:.1f}")
    N.add("gddrRatio", g(q1d, "ratio_control", key="c01"), "{:.2f}")
    q1e = load("q1e")
    if len(q1e):
        dom = q1e[q1e.domain.eq("s0d0")]
        one, three, four = dom[dom.k.eq(1)], dom[dom.k.eq(3)], dom[dom.k.eq(4)]
        N.add("swOneMin", one.gbs.min(), "{:.1f}")
        N.add("swOneMax", one.gbs.max(), "{:.1f}")
        for label, word in (("4", "Four"), ("3+1", "ThreeOne"), ("2+2", "TwoTwo")):
            part = four[four.group_counts.eq(label)]
            N.add(f"sw{word}Min", part.gbs.min(), "{:.1f}")
            N.add(f"sw{word}Max", part.gbs.max(), "{:.1f}")
        spread = four[four.group_counts.isin(["2+2", "2+1+1", "1+1+1+1"])]
        N.add("swSpreadMin", spread.gbs.min(), "{:.1f}")
        N.add("swSpreadMax", spread.gbs.max(), "{:.1f}")
        N.add("swCapped", three[three.set_class.eq("capped")].gbs.median(), "{:.1f}")
        N.add("swOpenThreeMin", three[three.set_class.eq("open")].gbs.min(), "{:.1f}")
        N.add("swOpenThreeMax", three[three.set_class.eq("open")].gbs.max(), "{:.1f}")
        N.add("swSpreadRatio", spread.gbs.max() / four[four.group_counts.eq("4")].gbs.min(), "{:.2f}")
        other = q1e[q1e.domain.isin(["s0d1", "s1d0"])]
        ratios = [other[other.domain.eq(d) & other.cpus.str.contains("15|57")].gbs.iloc[0]
                  / other[other.domain.eq(d) & ~other.cpus.str.contains("15|57")].gbs.iloc[0] for d in ("s0d1", "s1d0")]
        N.add("swOtherMin", min(ratios), "{:.2f}")
        N.add("swOtherMax", max(ratios), "{:.2f}")
    N.add("ddrStepPerCore", (g(q1c, "gbs", k=6, thp="default") - g(q1c, "gbs", k=4, thp="default")) / 2, "{:.1f}")
    N.add("ddrLatOne", g(q1c, "effective_latency_ns", k=1, thp="default"))
    N.add("ddrLatTwo", g(q1c, "effective_latency_ns", k=2, thp="default"))
    N.add("ddrLatFour", g(q1c, "effective_latency_ns", k=4, thp="default"))
    if len(q1c):
        lat = q1c[q1c.thp.eq("default")]
        low, high = lat[lat.k.le(2)].effective_latency_ns, lat[lat.k.between(4, 7)].effective_latency_ns
        N.add("ddrLatLowMin", low.min()); N.add("ddrLatLowMax", low.max())
        N.add("ddrLatHighMin", high.min()); N.add("ddrLatHighMax", high.max())
        N.add("ddrLatIdle", lat.idle_ns.iloc[0])

    # Q2
    for d, word in ((1, "One"), (2, "Two"), (3, "Three"), (4, "Four")):
        N.add(f"perDom{word}", g(q2, "per_domain_gbs", kind="read", domains_active=d))
        N.add(f"sockDom{word}", g(q2, "socket_gbs", kind="read", domains_active=d))
        N.add(f"sockDom{word}Q", g(q2, "quadrant_ref", kind="read", domains_active=d))
        N.add(f"sockDom{word}Ratio", g(q2, "ratio_to_ref", kind="read", domains_active=d), "{:.2f}")
    N.add("perDomFourRatio", g(q2, "per_domain_over_one", kind="read", domains_active=4), "{:.2f}")
    N.add("perDomFourTriadRatio", g(q2, "per_domain_over_one", kind="triad", domains_active=4), "{:.2f}")

    # Q3
    four = q3[q3.kind.eq("read") & q3.tier.eq("hbm") & q3.layout.eq("spread") & q3.domains_active.eq(4)] if len(q3) else q3
    top = g(q3, "gbs", name="q3_read_hbm_k14_d4_spread_random")
    for k, word in ((4, "Four"), (6, "Six"), (8, "Eight"), (10, "Ten"), (12, "Twelve"), (14, "Fourteen")):
        n = f"q3_read_hbm_k{k:02d}_d4_spread_random"
        N.add(f"kRead{word}", g(q3, "gbs", name=n))
        N.add(f"kRead{word}Ratio", g(q3, "gbs", name=n) / top, "{:.2f}")
        N.add(f"kClip{word}", pct(g(q3, "pcu_clip", name=n)))
        N.add(f"kUncore{word}", g(q3, "uncore_ghz", name=n), "{:.2f}")
        N.add(f"kBusy{word}", g(q3, "bzy_mhz", name=n) / 1000, "{:.2f}")
    if len(four):
        N.add("pkgMin", four.pkg_w.min()); N.add("pkgMax", four.pkg_w.max())
    hbm_reads = q3[q3.kind.eq("read") & q3.tier.eq("hbm")] if len(q3) else q3
    if len(hbm_reads):
        N.add("pkgAllMin", hbm_reads[hbm_reads.total_cores.ge(16)].pkg_w.min())
        N.add("pkgAllMax", hbm_reads.pkg_w.max())
        busy = hbm_reads[hbm_reads.total_cores.ge(24)]
        N.add("pkgBusyMin", busy.pkg_w.min()); N.add("pkgBusyMax", busy.pkg_w.max())
        onset = hbm_reads[hbm_reads.total_cores.between(16, 20) & hbm_reads.layout.eq("spread")]
        N.add("pkgTwentyDTwo", g(onset, "pkg_w", domains_active=2, total_cores=20))
        N.add("pkgSixteenDFour", g(onset, "pkg_w", domains_active=4, total_cores=16))
        N.add("clipBusyMin", pct(busy.pcu_clip.min())); N.add("clipBusyMax", pct(busy.pcu_clip.max()))
    if len(four):
        k6 = four[four.cores_per_domain.ge(6)]
        N.add("kClipFromSixMin", pct(k6.pcu_clip.min())); N.add("kClipFromSixMax", pct(k6.pcu_clip.max()))
    for t, word in ((16, "Sixteen"), (32, "ThirtyTwo"), (40, "Forty"), (48, "FortyEight")):
        sp = q3[q3.kind.eq("read") & q3.tier.eq("hbm") & q3.layout.eq("spread") & q3.domains_active.eq(4)
                & q3.total_cores.eq(t)] if len(q3) else q3
        pk = g(q3, "gbs", name=f"q3_read_hbm_t{t}_packed_random")
        N.add(f"packed{word}", pk)
        if len(sp):
            N.add(f"spreadOverPacked{word}", pct(sp.gbs.iloc[0] / pk - 1), "{:+.0f}")
    N.add("pjSock", g(q3, "pj_per_useful_byte", name="q3_read_hbm_k14_d4_spread_random"))
    N.add("pjNode", g(q3, "pj_per_useful_byte_node", name="q3_read_hbm_k14_d4_spread_random"))
    N.add("pjDom", g(q3, "pj_per_useful_byte", name="q3_read_hbm_k14_d1_spread_random"))
    N.add("pjTriadSock", g(q3, "pj_per_useful_byte", name="q3_triad_hbm_k14_d4_spread_random"))
    N.add("pjFourCores", g(q3, "pj_per_useful_byte", name="q3_read_hbm_k04_d1_spread_random"))
    q56 = row(comp, name="q3_read_hbm_k14_d4_spread_random")
    if q56 is not None:
        N.add("pjQuad", 1000 * q56.quadrant_pkg_w / q56.quadrant_value)
        N.add("pkgQuad", q56.quadrant_pkg_w, "{:.0f}")
    if len(hbm_reads):
        best = hbm_reads.loc[hbm_reads.pj_per_useful_byte.idxmin()]
        top = hbm_reads.loc[hbm_reads.gbs.idxmax()]
        N.text("pjMinAtMaxGbs", "yes" if math.isclose(best.pj_per_useful_byte, top.pj_per_useful_byte) else "no")
    N.add("domUncore", g(q3, "uncore_ghz", name="q3_read_hbm_k14_d1_spread_random"), "{:.2f}")
    N.add("domPkg", g(q3, "pkg_w", name="q3_read_hbm_k14_d1_spread_random"))
    N.add("ctrlPerGhzFour", g(q3, "ctrl_per_ghz", name="q3_read_hbm_k04_d1_spread_random"))
    N.add("ctrlPerGhzFiftySix", g(q3, "ctrl_per_ghz", name="q3_read_hbm_k14_d4_spread_random"))

    # decomposition of the 56-core read and of other cases
    n = "q3_read_hbm_k14_d4_spread_random"
    for col, tag, fmt in (("decomposition_ratio", "Ratio", "{:.3f}"), ("clock_factor", "Clock", "{:.3f}"),
                          ("per_ghz_factor", "PerGhz", "{:.3f}"), ("bytes_factor", "Bytes", "{:.3f}"),
                          ("snc4_uncore_ghz", "UncoreS", "{:.2f}"), ("decomposition_quadrant_uncore", "UncoreQ", "{:.2f}"),
                          ("residual", "Residual", "{:.4f}")):
        N.add(f"dec{tag}", g(dec, col, name=n), fmt)
    N.add("decDomPerGhz", g(dec, "per_ghz_factor", name="q3_read_hbm_k14_d1_spread_random"), "{:.3f}")
    N.add("decDomClock", g(dec, "clock_factor", name="q3_read_hbm_k14_d1_spread_random"), "{:.3f}")
    if len(dec):
        reads = dec[dec.name.isin([c for c, _ in DECOMPOSITION_CASES]) & dec.regime.eq("clipped")
                    & dec.kind.eq("read") & dec.decomposition_ratio.gt(1)]
        N.add("decPerGhzMin", reads.per_ghz_factor.min(), "{:.2f}"); N.add("decPerGhzMax", reads.per_ghz_factor.max(), "{:.2f}")
        N.add("decClockMin", reads.clock_factor.min(), "{:.2f}"); N.add("decClockMax", reads.clock_factor.max(), "{:.2f}")
        N.add("decResidualMax", pct(dec.residual.abs().max()), "{:.2f}")
    anchors = comp[comp.question.eq("anchor")] if len(comp) else comp
    if len(anchors):
        N.add("anchorRatioMin", anchors.ratio.min(), "{:.2f}"); N.add("anchorRatioMax", anchors.ratio.max(), "{:.2f}")
    hit = ref[ref.snc4_case.eq(n)]
    if len(hit):
        N.add("quadPerGhz", float(hit.quadrant_controller_gbs.iloc[0]) / float(hit.quadrant_uncore_ghz.iloc[0]))
        N.add("quadDecNine", float(hit.dec9_value.iloc[0]) if hit.dec9_value.iloc[0] else math.nan)
        N.add("quadSpread", float(hit.cross_campaign_spread_pct.iloc[0]), "{:.1f}")

    # Q4
    for case, tag in (("q4_read_hbm_tile_k14_d1_random", "Tile"), ("q4_read_hbm_remote_k14_d1_random", "Remote"),
                      ("q4_read_hbm_interleave_k14_d1_thpon_random", "IntOn"),
                      ("q4_read_hbm_interleave_k14_d1_thpoff_random", "IntOff"),
                      ("q4_read_hbm_interleave_k56_s0_thpon_random", "IntSockOn"),
                      ("q4_read_hbm_interleave_k56_s0_thpoff_random", "IntSockOff"),
                      ("q4_read_hbm_firsttouch_k56_s0_random", "FirstTouch")):
        N.add(f"qFour{tag}", g(q4, "gbs", name=case))
        N.add(f"qFour{tag}Ratio", g(q4, "ratio", name=case), "{:.2f}")
        N.add(f"qFour{tag}Q", g(q4, "quadrant_ref", name=case))
        N.add(f"qFour{tag}QRatio", g(q4, "ratio_to_ref", name=case), "{:.2f}")
    thp = load("q4_thp")
    N.add("thpGainDom", pct(1 / g(thp, "ratio", total_cores=14) - 1)); N.add("thpGainSock", pct(1 / g(thp, "ratio", total_cores=56) - 1))
    N.add("thpRatioDom", g(thp, "ratio", total_cores=14), "{:.2f}"); N.add("thpRatioSock", g(thp, "ratio", total_cores=56), "{:.2f}")

    # Q5
    s = row(q5, kind="read")
    t = row(q5, kind="triad")
    if s is not None:
        N.add("sZero", s.s0_gbs); N.add("sOne", s.s1_gbs); N.add("sBoth", s.both_gbs)
        N.add("sOneOverZero", s.s1_gbs / s.s0_gbs, "{:.2f}"); N.add("sBothOverSum", s.both_over_sum, "{:.4f}")
        N.add("sBothQ", s.quadrant_ref_both); N.add("sBothQRatio", s.ratio_both_to_ref, "{:.2f}")
        N.add("sOneQ", s.quadrant_ref_s1)
    if t is not None:
        N.add("tZero", t.s0_gbs); N.add("tOne", t.s1_gbs); N.add("tBoth", t.both_gbs)
        N.add("tBothOverSum", t.both_over_sum, "{:.3f}"); N.add("tBothQ", t.quadrant_ref_both)

    N.add("sOneQRatio", g(comp, "ratio", name="q5_read_hbm_k14_s1_random"), "{:.2f}")
    # Quadrant reference cells of the pending questions (measured on hbm14)
    for case, tag in (("q6_latency_local_hbm_n00", "LatHbm"), ("q6_latency_local_ddr_n00", "LatDdr"),
                      ("q6_latency_remote_hbm_n00", "LatRemHbm"), ("q6_latency_remote_ddr_n00", "LatRemDdr"),
                      ("q6_latency_local_hbm_n13", "LatHbmLoaded"), ("q6_latency_local_ddr_n13", "LatDdrLoaded"),
                      ("q7_read_hbm_k14_d4_const", "Const"), ("q7_read_hbm_k14_d4_zero", "Zero")):
        hit = ref[ref.snc4_case.eq(case)]
        v = float(hit.quadrant_value.iloc[0]) if len(hit) and hit.quadrant_value.iloc[0] else math.nan
        N.add(f"quad{tag}", v, "{:.1f}" if tag.startswith("Lat") else "{:.0f}")
    # verdict counts of the cases with a Quadrant cell
    if len(comp):
        c = comp[comp.quadrant_value.notna() & ~comp.question.eq("anchor")].drop_duplicates("name")
        v = c.verdict.astype(str)
        N.add("vSame", int(v.str.startswith("no difference").sum())); N.add("vConf", int(v.str.startswith("can't").sum()))
        N.add("vHigher", int(v.str.startswith("SNC4 higher").sum())); N.add("vLower", int(v.str.startswith("SNC4 lower").sum()))
        N.add("vAll", len(c))
    # Q4b: cross-tile classes and all four domains crossing at once
    cls = load("q4b_classes")
    for key, word in (("local", "Own"), ("0↔1", "Row"), ("0↔2", "Col"), ("0↔3", "Diag")):
        c = cls[cls.pair_class.str.contains(key, regex=False)].iloc[0]
        N.add(f"cls{word}Min", c.gbs_min); N.add(f"cls{word}Max", c.gbs_max)
        N.add(f"cls{word}RMin", c.ratio_min, "{:.2f}"); N.add(f"cls{word}RMax", c.ratio_max, "{:.2f}")
        N.add(f"cls{word}Slit", c.slit)
    cells = load("q4b")
    cells = cells.assign(cls=[tile_class(int(r[-1]), t) for r, t in zip(cells.reader, cells.target_tile)])
    gaps = [pct(f.gbs[f.cls.eq("column")].iloc[0] / f.gbs[f.cls.eq("diagonal")].iloc[0] - 1) for _, f in cells.groupby("reader")]
    N.add("clsColDiagMin", min(gaps), "{:.1f}"); N.add("clsColDiagMax", max(gaps), "{:.1f}")
    q4all = load("q4b_all").sort_values("offset")
    for o, word in ((1, "One"), (2, "Two")):
        N.add(f"allCross{word}", g(q4all, "gbs", offset=o)); N.add(f"allCross{word}R", g(q4all, "ratio", offset=o), "{:.2f}")
    N.add("allCrossAnchor", q4all.anchor_gbs.iloc[0])
    # Q1b
    q1b = load("q1b")
    for sk in ("0", "1"):
        f = q1b[q1b.domain.str.startswith(f"s{sk}")]
        N.add(f"qOneBS{'Zero' if sk == '0' else 'One'}Min", f.gbs.min()); N.add(f"qOneBS{'Zero' if sk == '0' else 'One'}Max", f.gbs.max())
    N.add("qOneBRMin", q1b.ratio.min(), "{:.2f}"); N.add("qOneBRMax", q1b.ratio.max(), "{:.2f}")
    pk = load("q5_packages")
    N.add("pkgBothZero", g(pk, "pkg_w_s0", name="q5_read_hbm_k14_d8_random"))
    N.add("pkgBothOne", g(pk, "pkg_w_s1", name="q5_read_hbm_k14_d8_random"))
    # Q6, Q6b
    q6, q6b = load("snc4_q6"), load("q6b")
    for tier, T in (("hbm", "Hbm"), ("ddr", "Ddr")):
        for o, word in ((0, "Own"), (1, "Row"), (2, "Col"), (3, "Diag")):
            N.add(f"lat{T}{word}", g(q6b, "latency_ns", tier=tier, offset=o))
        N.add(f"lat{T}Remote", g(q6, "latency_ns", tier=tier, locality="remote", neighbours=0))
        for o, word in ((1, "Row"), (2, "Col"), (3, "Diag")):
            N.add(f"lat{T}{word}Delta", g(q6b, "delta_ns", tier=tier, offset=o))
        for n, word in ((4, "Four"), (13, "Thirteen")):
            N.add(f"lat{T}N{word}", g(q6, "latency_ns", tier=tier, locality="local", neighbours=n))
            N.add(f"lat{T}N{word}R", g(q6, "ratio_to_ref", tier=tier, locality="local", neighbours=n), "{:.2f}")
        N.add(f"lat{T}OwnQDiff", g(q6, "quadrant_ref", tier=tier, locality="local", neighbours=0)
              - g(q6, "latency_ns", tier=tier, locality="local", neighbours=0), "{:.1f}")
    # Q7, Q8, controller over useful bytes
    q7 = load("snc4_q7")
    for cores, word in ((14, "Dom"), (32, "Eight"), (56, "Sock")):
        f = q7[q7.total_cores.eq(cores)]
        N.add(f"pat{word}Rand", f.random_gbs.iloc[0]); N.add(f"pat{word}Min", f.gbs.min()); N.add(f"pat{word}Max", f.gbs.max())
        N.add(f"pat{word}LossMin", pct(1 - f.random_over_pattern.max()), "{:.1f}")
        N.add(f"pat{word}LossMax", pct(1 - f.random_over_pattern.min()), "{:.1f}")
    f = q7[q7.total_cores.eq(56)]
    N.add("patSockUncRand", f.random_uncore_ghz.iloc[0], "{:.2f}")
    N.add("patSockGainMin", pct(1 / f.random_over_pattern.max() - 1), "{:.1f}")
    N.add("patSockGainMax", pct(1 / f.random_over_pattern.min() - 1), "{:.1f}")
    N.add("patSockUncMin", f.uncore_ghz.min(), "{:.2f}"); N.add("patSockUncMax", f.uncore_ghz.max(), "{:.2f}")
    q8 = load("snc4_q8")
    N.add("boxHbmMin", pct(q8[q8.tier.eq("hbm")].top_share.min()), "{:.2f}")
    N.add("boxDdrMin", pct(q8[q8.tier.eq("ddr")].top_share.min()), "{:.2f}")
    N.add("boxMin", pct(q8.top_share.min()), "{:.2f}")
    cu = load("ctrl_useful")
    inter = cu[cu.name.str.contains("interleave_k14")]
    N.add("ctrlIntMin", inter.ctrl_over_useful.min(), "{:.3f}"); N.add("ctrlIntMax", inter.ctrl_over_useful.max(), "{:.3f}")
    N.add("ctrlIntLossMin", pct(1 - inter.ctrl_over_useful.max()), "{:.1f}")
    N.add("ctrlIntLossMax", pct(1 - inter.ctrl_over_useful.min()), "{:.1f}")
    loc = cu[cu.name.str.startswith("q8_read_hbm")]
    if len(loc):
        N.add("ctrlLocMin", loc.ctrl_over_useful.min(), "{:.3f}"); N.add("ctrlLocMax", loc.ctrl_over_useful.max(), "{:.3f}")
    # Q9, Q9b
    mem = load("q9_members")
    for hh, word in ((4, "Four"), (7, "Seven"), (10, "Ten"), (12, "Twelve")):
        m = mem[mem.domains.eq(1) & mem.h.eq(hh)]
        hb, dd = m[m.tier.eq("hbm")].iloc[0], m[m.tier.eq("ddr")].iloc[0]
        N.add(f"hyb{word}Mixed", hb.mixed_gbs, "{:.1f}"); N.add(f"hyb{word}Alone", hb.alone_gbs, "{:.1f}")
        N.add(f"hyb{word}Slow", hb.slowdown, "{:.2f}")
        N.add(f"hyb{word}DdrMixed", dd.mixed_gbs, "{:.1f}"); N.add(f"hyb{word}DdrAlone", dd.alone_gbs, "{:.1f}")
    one = mem[mem.domains.eq(1)]
    N.add("hybPkgMin", one.pkg_w.min()); N.add("hybPkgMax", one.pkg_w.max())
    N.add("hybClipMax", pct(one.pcu_clip.max())); N.add("hybUncMin", one.uncore_ghz.min(), "{:.2f}")
    N.add("hybUncMax", one.uncore_ghz.max(), "{:.2f}")
    N.add("hybLoss", pct(1 - mem[mem.tier.eq("hbm") & mem.domains.eq(1)].mixed_over_alone.min()))
    q9b = load("q9b")
    N.add("hybDomTwelve", g(q9b, "gbs", domains=1, h=12)); N.add("hybDomTwelveR", g(q9b, "ratio", domains=1, h=12), "{:.2f}")
    N.add("hybDomThirteenR", g(q9b, "ratio", domains=1, h=13), "{:.2f}")
    for hh, word in ((7, "Seven"), (10, "Ten"), (12, "Twelve"), (13, "Thirteen")):
        N.add(f"hybSock{word}R", g(q9b, "ratio", domains=4, h=hh), "{:.2f}" if hh != 13 else "{:.3f}")
    N.add("hybSockTwelve", g(q9b, "gbs", domains=4, h=12)); N.add("hybSockBase", g(q9b, "base_gbs", domains=4, h=12))
    # Q10, Q11
    q10 = load("q10")
    for pl, word in (("membind local DDR + HBM", "DomBoth"), ("interleave local HBM + DDR", "DomIntHd"),
                     ("4 processes, membind local HBM each", "SockAnchor"), ("1 process, first touch over 4 HBM nodes", "SockFt"),
                     ("1 process, interleave 4 HBM nodes (THP on)", "SockInt"), ("1 process, membind s0d0's HBM node", "SockOne"),
                     ("1 process, no policy (OS default)", "SockNone"), ("1 process, first touch over 8 HBM nodes", "NodeFt")):
        N.add(f"pl{word}", g(q10, "gbs", placement=pl)); N.add(f"pl{word}R", g(q10, "ratio", placement=pl), "{:.2f}")
        N.add(f"pl{word}Hbm", pct(g(q10, "hbm_page_share", placement=pl)))
    N.add("plNodeOverSock", g(q10, "gbs", placement="1 process, first touch over 8 HBM nodes")
          / g(q10, "gbs", placement="1 process, first touch over 4 HBM nodes"), "{:.2f}")
    q11 = load("q11")
    for gib, word in ((12, "Twelve"), (20, "Twenty"), (28, "TwentyEight")):
        r = q11[q11.gib.eq(gib) & q11.placement.str.startswith("preferred")].iloc[0]
        N.add(f"cap{word}", r.gbs, "{:.0f}"); N.add(f"cap{word}R", r.ratio, "{:.2f}")
        shares = json.loads(r.node_share)
        N.add(f"cap{word}Own", shares.get("8", 0) * r.pages_gib, "{:.2f}")
        N.add(f"cap{word}Next", shares.get("9", 0) * r.pages_gib, "{:.2f}")
        N.add(f"cap{word}Ddr", pct(r.ddr_page_share))
    spill = q11[q11.gib.isin([20, 28]) & q11.placement.str.startswith("preferred")]
    N.add("capSpillRMin", spill.ratio.min(), "{:.2f}"); N.add("capSpillRMax", spill.ratio.max(), "{:.2f}")
    r = q11[q11.gib.eq(48)].iloc[0]
    N.add("capFortyEight", r.gbs); N.add("capFortyEightR", r.ratio, "{:.2f}")
    # SNC4 against Quadrant, socket-matched (descriptive), and the socket spread of each node
    for n, word in (("q3_read_hbm_k14_d4_spread_random", "SZero"), ("q5_read_hbm_k14_s1_random", "SOne"),
                    ("q5_read_hbm_k14_d8_random", "Both"), ("q3_triad_hbm_k14_d4_spread_random", "Triad")):
        N.add(f"x{word}", g(dec, "snc4_value", name=n)); N.add(f"x{word}Q", g(dec, "decomposition_quadrant_value", name=n))
        N.add(f"x{word}R", g(dec, "decomposition_ratio", name=n), "{:.2f}")
    sm = dec[dec.name.isin(SOCKET_CASES)]
    N.add("xPerGhzMin", sm.per_ghz_factor.min(), "{:.2f}"); N.add("xPerGhzMax", sm.per_ghz_factor.max(), "{:.2f}")
    N.add("xClockMin", sm.clock_factor.min(), "{:.2f}"); N.add("xClockMax", sm.clock_factor.max(), "{:.2f}")
    for sk, word in (("0", "SZero"), ("1", "SOne")):
        f = sm[sm.socket.astype(str).eq(sk)]
        N.add(f"x{word}Min", f.decomposition_ratio.min(), "{:.2f}"); N.add(f"x{word}Max", f.decomposition_ratio.max(), "{:.2f}")
        N.add(f"x{word}GMin", f.snc4_value.min()); N.add(f"x{word}GMax", f.snc4_value.max())
        N.add(f"x{word}QMin", f.decomposition_quadrant_value.min()); N.add(f"x{word}QMax", f.decomposition_quadrant_value.max())
    sp = load("socket_spread")
    for node, scope, word in (("cresco8-hbm14", "one socket at a time", "QAlone"), ("cresco8-hbm14", "both sockets", "QBoth"),
                              ("cresco8-hbm13", "one socket at a time (block", "SAlone"), ("cresco8-hbm13", "both sockets", "SBoth")):
        r = sp[sp.node.eq(node) & sp.kernel.eq("read") & sp.scope.str.contains(scope, regex=False)].iloc[0]
        N.add(f"sp{word}Zero", r.s0_ctrl_per_ghz); N.add(f"sp{word}One", r.s1_ctrl_per_ghz)
        N.add(f"sp{word}R", r.per_ghz_ratio, "{:.2f}"); N.add(f"sp{word}G", r.gbs_ratio, "{:.2f}")
    clipped = sp[sp.kernel.eq("read") & sp.regime.eq("clipped")]
    N.add("spGbsMin", clipped.gbs_ratio.min(), "{:.2f}"); N.add("spGbsMax", clipped.gbs_ratio.max(), "{:.2f}")
    N.add("spGbsPct", pct(max(max(r, 1 / r) for r in clipped.gbs_ratio) - 1), "{:.1f}")
    sn = clipped[clipped.node.eq("cresco8-hbm13")]
    N.add("spPerGhzLossMin", pct(1 - sn.per_ghz_ratio.max())); N.add("spPerGhzLossMax", pct(1 - sn.per_ghz_ratio.min()))
    lim = load("limitations")
    N.text("limOneSocket", tex(lim.snc4.iloc[0].split(" over")[0]).replace("–", "--"))
    quad = re.findall(r"([\d.]+–[\d.]+ W) \((flat-[^)]+)\)", str(lim.quadrant.iloc[0]))
    for text, campaign in quad:
        word = "Slurm" if "bandwidth-search" in campaign else "Ssh"
        N.text(f"limQ{word}", text.replace("–", "--"))
    N.add("ddrDomOverSockQ", g(q1, "gbs", name="q1_read_ddr_k14_d1_random") / g(q1, "quadrant_ref", name="q1_read_ddr_k14_d4_random"),
          "{:.2f}")
    N.add("chaseNbrLocal", g(q6, "neighbour_gbs", name="q6_latency_local_ddr_n04"), "{:.1f}")
    N.add("chaseNbrTile", g(q6, "neighbour_gbs", name="q6_latency_tile_ddr_n04"), "{:.1f}")
    N.add("chaseNbrRemoteHbm", g(q6, "neighbour_gbs", name="q6_latency_remote_hbm_n13"), "{:.1f}")
    N.add("latHbmRemoteLoaded", g(q6, "latency_ns", name="q6_latency_remote_hbm_n13"))
    N.add("noRef", int(comp.drop_duplicates("name").verdict.astype(str).eq("no reference").sum()))
    for key, value in needed_counts(comp, ref).items():
        N.add(key, value)
    jobs = log_jobs()
    secs = sum(int(j[4]) for j in jobs)
    N.add("jobsAll", len(jobs)); N.add("jobSeconds", secs, "{:,}"); N.add("nodeHours", secs / 3600, "{:.2f}")
    # drift, audit, node state
    if len(drift):
        N.add("driftMin", drift.gbs.min()); N.add("driftMax", drift.gbs.max())
        N.add("driftRatioMin", drift.ratio.min(), "{:.3f}"); N.add("driftRatioMax", drift.ratio.max(), "{:.3f}")
        N.add("driftBlocks", len(drift))
    audit = load("audit_blocks")
    if len(audit):
        N.add("launchesAll", audit.records.sum()); N.add("launchesAccepted", audit.accepted.sum())
        N.add("launchesRejected", audit.rejected.sum()); N.add("blocksAll", len(audit))
        N.add("blocksMeasured", (~audit.block.eq("smoke")).sum())
    state = load("node_state")
    if len(state):
        idle = [float(x) for v in state.idle_pkg_w for x in str(v).split("/")]
        N.add("idleMin", min(idle)); N.add("idleMax", max(idle))

    # predictions
    pred = load("predictions")
    for prefix, tag in (("P", "P"), ("G", "G")):
        p = pred[pred.id.str.startswith(prefix)] if len(pred) else pred
        N.add(f"pred{tag}All", len(p))
        for level, word in (("held", "Held"), ("partly held", "Partly"), ("failed", "Failed"), ("inconclusive", "Inconcl")):
            N.add(f"pred{tag}{word}", int(p.verdict.eq(level).sum()) if len(p) else math.nan)
    N.add("predAll", len(pred))
    for level, word in (("held", "Held"), ("partly held", "Partly"), ("failed", "Failed"), ("inconclusive", "Inconcl")):
        N.add(f"predAll{word}", int(pred.verdict.eq(level).sum()))
    comp_ref = comp[comp.quadrant_value.notna()] if len(comp) else comp
    N.add("compWithRef", len(comp_ref)); N.add("compAll", len(comp))
    N.add("refAll", len(ref)); N.add("refNone", int(ref.match_quality.eq("none").sum()))
    N.add("refClose", int(ref.match_quality.eq("close").sum()))
    N.write(OUT / "numbers.tex")


# ----------------------------------------------------------------------------------------------- tables

TEX_ESCAPE = {"\\": r"\textbackslash{}", "&": r"\&", "%": r"\%", "$": r"\$", "#": r"\#", "_": r"\_",
              "{": r"\{", "}": r"\}", "~": r"\textasciitilde{}", "^": r"\textasciicircum{}"}


def tex(text) -> str:
    if text is None or (isinstance(text, float) and math.isnan(text)):
        return "—"
    s = "".join(TEX_ESCAPE.get(ch, ch) for ch in str(text))
    return s.replace("≥", r"$\geq$").replace("≤", r"$\leq$").replace("×", r"$\times$").replace("−", "--") \
        .replace("÷", r"$\div$").replace("→", r"$\rightarrow$").replace("≈", r"$\approx$").replace("±", r"$\pm$")


VERDICT_TAG = {"held": r"\vHeld", "partly held": r"\vPartly", "failed": r"\vFailed", "inconclusive": r"\vInconcl"}

#: One short line per prediction, for the main slide (the full statement is in the backup table and in
#: docs/TWO_MODES.md section 3).
SHORT = {
    "P1a": "one domain $\\geq$ Quadrant, same CPUs", "P1b": "raw read $\\geq$ 1.15 $\\times$ engine-derived",
    "P1c": "one domain's DDR 55--75 GB/s", "P2a": "socket read = Quadrant (within 5\\%)",
    "P2b": "per-domain rate falls with domains", "P3a": "Quadrant: no reduced count beats 56",
    "P3b": "SNC4: no reduced $k$ beats $k = 14$", "P3c": "min pJ/B at max GB/s",
    "P3d": "350 W everywhere, clipping partial at 16", "P3e": "controller GB/s per GHz falls with cores",
    "P3f": "SNC4 uncore $\\geq$ Quadrant's", "P4a": "cross-tile 0.60--0.85 $\\times$ local",
    "P4b": "cross-socket 0.15--0.35 $\\times$ local", "P4c": "interleave 0.70--0.95 $\\times$ local",
    "P4d": "THP has no effect on interleave", "P4e": "first touch 1.05--1.25 $\\times$ interleave",
    "P4f": "OS interleave 0.80--0.97 $\\times$ Quadrant", "P5": "two sockets = 2 $\\times$ one",
    "P6a": "SNC4 idle latency 5--20 ns lower", "P6b": "latency local $<$ tile $<$ socket",
    "P6c": "13 neighbours: 1.3--2.0 $\\times$ idle", "P7": "random 3--12\\% below constants",
    "P8": "$\\geq$ 90\\% on own 8 boxes",
    "G1": "socket-1 domains = socket 0's", "G2": "cross-tile rate depends on the pair",
    "G3": "cross-tile latency +5--25 ns", "G4": "all 4 crossing: 0.55--0.80 $\\times$ anchor",
    "G5": "membind DDR+HBM lands on DDR", "G6": "interleave HBM+DDR 0.45--0.65 $\\times$",
    "G7": "spill: 12 fits, 20/28 GiB lose", "G8": "two HBM nodes, 20 GiB: 0.85--0.97 $\\times$",
    "G9": "1 process, first touch = anchor", "G10": "1 process on 1 HBM node: 250--400",
    "G11": "no policy: pages on DDR", "G12": "112 threads = 1.90--2.05 $\\times$ 56",
    "G13": "48 GiB first touch = 8 GiB", "G14": "hybrid one domain 0.90--1.00 $\\times$",
    "G15": "hybrid socket: no split wins", "G16": "Q1c: DDR per-core step at $k$ = 3--6",
    "G17": "Q1c: step independent of page size",
    "G18": "Q1d: CPU set has no effect", "G19": "Q1d: DDR chase lifts 20\\%",
    "G20": "Q1d: an HBM chase does not lift", "G21": "Q1d: another domain's chase does not lift",
    "G22": "Q1e: one reader same on every CPU", "G23": "Q1e: fours capped or open",
    "G24": "Q1e: shift repeats elsewhere", "G25": "Q1e: three reach the cap",
}


def tab_predictions_main() -> None:
    """Main slide: the P (or G) items in four columns by verdict level."""

    pred = load("predictions")
    for prefix in ("P", "G"):
        p = pred[pred.id.str.startswith(prefix)] if len(pred) else pred
        cols = []
        for level, head in (("held", r"\vHeld{} held"), ("partly held", r"\vPartly{} partly held"),
                            ("failed", r"\vFailed{} failed"), ("inconclusive", r"\vInconcl{} inconclusive")):
            items = p[p.verdict.eq(level)] if len(p) else p
            body = [f"\\textbf{{{tex(r.id)}}} {SHORT.get(r.id, '')}" for r in items.itertuples()]
            cols.append(f"\\predcol{{{head} ({len(items)})}}{{{r' \\ '.join(body) if body else '—'}}}")
        (OUT / f"tab_predictions_{prefix}_main.tex").write_text(
            "% Generated by plots.py from predictions.csv; do not edit.\n" + "\n".join(cols) + "\n")


def tab_verdicts() -> None:
    """One macro per prediction verdict (\\verdictof{P1a} in main.tex), and the main slide's line of failed G items."""

    pred = load("predictions")
    lines = ["% Generated by plots.py from predictions.csv; do not edit."]
    for r in pred.itertuples():
        lines.append(f"\\expandafter\\def\\csname verdict@{r.id}\\endcsname{{{r.verdict}}}")
    (OUT / "tab_verdicts.tex").write_text("\n".join(lines) + "\n")
    g = pred[pred.id.str.startswith("G") & pred.verdict.eq("failed")]
    items = [f"\\textbf{{{r.id}}} {SHORT.get(r.id, '')}" for r in g.itertuples()]
    (OUT / "tab_G_failed.tex").write_text("% Generated by plots.py from predictions.csv.\n" + "; ".join(items) + ".\n")


def _frame(title: str, subtitle: str, body: str, source: str) -> str:
    return (f"\\begin{{frame}}{{{title}}}\n\\framesubtitle{{{subtitle}}}\n{body}\n\\source{{{source}}}\n"
            f"\\end{{frame}}\n")


def pack_rows(p: pd.DataFrame, size: int, budget: float = 27.0) -> list:
    """Split prediction rows into pages by an estimate of their printed height (lines of tiny text)."""

    widths = (("prediction", 42), ("range", 19), ("measured", 35), ("reason", 37))

    def lines(r) -> float:
        own = [math.ceil(len(str(getattr(r, c)) if isinstance(getattr(r, c), str) else "") / w) for c, w in widths]
        own[-1] += 1  # the verdict line above the reason
        return max(own) + 0.8  # rule and padding

    heights = [lines(r) for r in p.itertuples()]

    def split(limit: float) -> list:
        cuts, start, used = [], 0, 0.0
        for i, h in enumerate(heights):
            if i > start and (used + h > limit or i - start >= size):
                cuts.append((start, i)); start, used = i, 0.0
            used += h
        return cuts + ([(start, len(heights))] if start < len(heights) else [])

    pages = len(split(budget))
    limit = max(heights, default=0.0)  # the smallest page height that still needs no more pages: balanced pages
    while len(split(limit)) > pages:
        limit += 0.5
    return [p.iloc[a:b] for a, b in split(limit)]


#: The TWO_MODES.md section each gap prediction was frozen in.
G_SECTION = {**{f"G{i}": "3.1" for i in range(1, 16)}, "G16": "3.2", "G17": "3.2",
             **{f"G{i}": "3.3" for i in range(18, 22)}, **{f"G{i}": "3.4" for i in range(22, 26)}}


def frames_predictions() -> str:
    """Backup frames: every prediction with its frozen range, the measured text and the verdict."""

    pred = load("predictions")
    out = []
    for prefix, size, what in (("P", 5, "Frozen predictions P (TWO\\_MODES.md section 3)"),
                               ("G", 5, "Gap-block predictions G (TWO\\_MODES.md section {section})")):
        p = pred[pred.id.str.startswith(prefix)].reset_index(drop=True) if len(pred) else pred
        chunks = pack_rows(p, size)
        for i, chunk in enumerate(chunks, 1):
            rows = []
            for r in chunk.itertuples():
                measured = r.measured if isinstance(r.measured, str) and r.measured != "—" else ""
                reason = r.reason if isinstance(r.reason, str) else ""
                rows.append(f"{tex(r.id)} & {tex(r.prediction)} & {tex(r.range)} & {tex(measured)} & "
                            f"{VERDICT_TAG.get(r.verdict, '')}\\,\\textbf{{{tex(r.verdict)}}}"
                            f"\\newline{{\\color{{black!60}}{tex(reason)}}} \\\\")
            counts = chunk.verdict.value_counts()
            summary = ", ".join(f"{counts[k]} {k}" for k in ("held", "partly held", "failed", "inconclusive") if k in counts)
            body = ("\\predtable{%\n" + "\n\\midrule\n".join(rows) + "\n}")
            if prefix == "P" and i == 1:
                body = "\\label{sl:predP}\n" + body
            sections = sorted({G_SECTION.get(i, "3.1") for i in chunk.id}) if prefix == "G" else []
            title = what.format(section=" and ".join(sections)) if sections else what
            out.append(_frame(f"{title}, {chunk.id.iloc[0]}--{chunk.id.iloc[-1]}: {summary}",
                              f"Backup · predictions in full ({i}/{len(chunks)})", body,
                              "predictions.csv (notebook 08); measured: GB/s, ns, W; derived: ratios, pJ/B; ranges: estimated."))
    return "".join(out)


def frames_comparison() -> str:
    comp = load("comparison")
    comp = comp[comp.quadrant_value.notna() & ~comp.question.eq("anchor")].drop_duplicates("name") if len(comp) else comp
    size = 15
    chunks = [comp.iloc[i:i + size] for i in range(0, len(comp), size)]
    out = []
    for i, chunk in enumerate(chunks, 1):
        rows = []
        for r in chunk.itertuples():
            verdict = str(r.verdict).replace("can't separate mode from node", "can't separate") \
                .replace("no difference (within 5%)", "no difference")
            camp = re.sub(r"^flat-", "", str(r.quadrant_campaign))
            rows.append(f"{tex(short_case(r.name))} & {r.snc4_value:.1f} & {r.quadrant_value:.1f} & {r.ratio:.3f} & "
                        f"{tex(camp)} & {tex(verdict)} \\\\")
        v = chunk.verdict.astype(str)
        summary = (f"{int(v.str.startswith('no difference').sum())} no difference, "
                   f"{int(v.str.startswith('can').sum())} can't separate, "
                   f"{int(v.str.startswith('SNC4 higher').sum())} higher, {int(v.str.startswith('SNC4 lower').sum())} lower")
        body = "\\comptable{%\n" + "\n".join(rows) + "\n}"
        out.append(_frame(f"SNC4 against Quadrant, case by case ({i}/{len(chunks)}): {summary}",
                          "Backup · full comparison", body,
                          "comparison.csv (notebook 08); SNC4 blocks q3a, q3b, q1, q2q5, q4, q6, q7q8 (13 Dec.); "
                          "Quadrant campaigns as listed (prefix flat- dropped). SNC4, Quadrant: useful GB/s, measured; "
                          "ratio: derived. No case attributes a share to the mode (node confound)."))
    return "".join(out)


def frames_q3() -> str:
    q3 = load("snc4_q3")
    f = q3[q3.kind.eq("read") & q3.tier.eq("hbm")].sort_values(["layout", "domains_active", "total_cores"],
                                                                 ascending=[False, True, True]) if len(q3) else q3
    rows = []
    for r in f.itertuples():
        lay = f"{int(r.domains_active)} $\\times$ {int(r.cores_per_domain)}" if r.layout == "spread" else f"packed {int(r.total_cores)}"
        q = f"{r.quadrant_ref:.0f}" if ok(r.quadrant_ref) else "—"
        rows.append(f"{lay} & {int(r.total_cores)} & {r.gbs:.0f} & {r.pkg_w:.0f} & {100 * r.pcu_clip:.0f} & {r.uncore_ghz:.2f} & "
                    f"{r.bzy_mhz / 1000:.2f} & {r.ctrl_per_ghz:.0f} & {r.pj_per_useful_byte:.0f} & {q} \\\\")
    half = (len(rows) + 1) // 2
    out = []
    busy = f[f.total_cores.ge(24)]
    what = (f"the package reads {busy.pkg_w.min():.0f}--{busy.pkg_w.max():.0f} W from 24 streaming cores"
            if len(busy) else "operating points")
    for i, part in enumerate((rows[:half], rows[half:]), 1):
        if not part:
            continue
        out.append(_frame(f"Q3 HBM read, every operating point ({i}/2): {what}",
                          "Backup · Q3 table", "\\qthreetable{%\n" + "\n".join(part) + "\n}",
                          "snc4\\_q3.csv; \\cQthreeA. GB/s, W, clip, GHz: measured (medians of 3 launches); "
                          "ctrl/GHz, pJ/B (socket-0 package): derived; Quadrant: \\rSearch, measured."))
    return "".join(out)


def frames_backup() -> None:
    (OUT / "frames_backup.tex").write_text("% Generated by plots.py; do not edit.\n" + frames_comparison() + frames_q3()
                                           + frames_predictions())


NEEDED_TEXT = {  # questions whose cases quadrant_reference.csv does not list (docs/SNC4_FINDINGS.md, Quadrant runs needed)
    "Q4b": "none possible: no cross-tile role under Quadrant",
    "Q6b": "none possible: no cross-tile role under Quadrant",
    "Q9b": "an HBM + DDR split per socket on Quadrant's HBM and DDR nodes",
    "Q10": "the one-process policies on Quadrant's single HBM node per socket",
    "Q11": "no direct analogue (64 GiB HBM node): a 70 GiB --preferred on one socket",
}


def tab_needed_runs() -> None:
    comp, ref = load("comparison"), reference()
    need = comp.drop_duplicates("name")
    need = need[need.verdict.astype(str).eq("no reference") & need.same_as.isna()]
    runs = dict(zip(ref.snc4_case, ref.needed_quadrant_run))
    groups = []
    for q, f in need.groupby("question", sort=True):
        texts = [runs[n] for n in f.name if runs.get(n)]
        if texts:
            text = texts[0]
            if text.startswith("none possible"):
                what = "none possible: no cross-tile role under Quadrant"
            else:
                what = re.sub(r"^Quadrant launch of \S+:? ?", "", text)
                what = re.sub(r"\(1 launch is enough.*?\)", "", what).strip().rstrip(",").strip("()")
        else:
            what = NEEDED_TEXT.get(q, "not listed in quadrant_reference.csv (an anchor or a gap-block case)")
        groups.append(f"{tex(q)} & {len(f)} & {tex(what)} \\\\")
    (OUT / "tab_needed_runs.tex").write_text("% Generated by plots.py from comparison.csv and quadrant_reference.csv.\n"
                                             + "\n".join(groups) + "\n")


NEEDED_GROUPS = (  # (test on a quadrant_reference row, short description of the Quadrant run it needs)
    (lambda r: r.needed_quadrant_run.startswith("none possible"), "cross-tile roles: none possible (one HBM node per socket)"),
    (lambda r: "thp" in r.snc4_case, "interleave with THP off, 14 and 56 cores (Q4)"),
    (lambda r: r.kind == "copy", "Copy on 1--14 cores, HBM and DDR (Q1)"),
    (lambda r: r.question == "Q6", "loaded latency to the other socket (Q6)"),
    (lambda r: r.question == "Q7", "const and zero data on 4 $\\times$ 8 cores (Q7)"),
    (lambda r: r.question == "Q8", "14-core reads on CPUs 14--55 with per-box events (Q8)"),
    (lambda r: r.question == "Q9", "hybrid HBM/DDR split of 14 cores (Q9)"),
    (lambda r: True, "spread and packed layouts under 56 cores, read and Triad (Q1, Q3)"),
)


def tab_needed_groups() -> None:
    ref = reference()
    need = ref[ref.match_quality.eq("none")]
    counts = {text: 0 for _, text in NEEDED_GROUPS}
    for r in need.itertuples():
        for test, text in NEEDED_GROUPS:
            if test(r):
                counts[text] += 1
                break
    rows = [f"{n} & {text} \\\\" for text, n in sorted(counts.items(), key=lambda kv: -kv[1]) if n]
    (OUT / "tab_needed_groups.tex").write_text("% Generated by plots.py from quadrant_reference.csv.\n" + "\n".join(rows) + "\n")


def short_case(name: str) -> str:
    s = re.sub(r"_random$", "", name)
    return s.replace("_spread", "").replace("_hbm", " HBM").replace("_ddr", " DDR").replace("_", " ")


def tab_triad_read() -> None:
    tr = load("triad_read")
    rows = []
    for r in tr.itertuples() if len(tr) else []:
        src = re.sub(r"flat-", "", str(r.source))
        rows.append(f"{tex(r.mode)} & {tex(src)} & {r.read_gbs:.0f} & {r.triad_gbs:.0f} & {r.triad_over_read:.3f} \\\\")
    (OUT / "tab_triad_read.tex").write_text("% Generated by plots.py from triad_read.csv.\n" + "\n".join(rows) + "\n")


def tab_node_state() -> None:
    state = load("node_state")
    q = pd.read_csv(ROOT / "analysis/two_modes/quadrant_node_states.csv", dtype=str, keep_default_na=False)
    rows = []
    if len(state):
        s = state.sort_values("date")
        idle = [float(x) for v in s.idle_pkg_w for x in str(v).split("/")]
        first = s.iloc[0]
        rows.append(("SNC4, hbm13", f"{s.date.iloc[0][:10]} ({len(s)} blocks)", tex(first.cpufreq),
                     f"{min(idle):.0f}--{max(idle):.0f}", tex(first.uncore_ghz_at_rest), "350 / 420, locked",
                     tex(first.microcode), tex(first.bios)))
    for label, date in (("Quadrant, hbm14", "2026-10-1"), ("Quadrant, hbm14", "2026-12-09")):
        hit = q[q.date.str.startswith(date)]
        hit = hit[hit.cpufreq_driver_governor.str.contains("acpi|none")] if len(hit) else hit
        if not len(hit):
            continue
        h = hit.iloc[0]
        rows.append((label, "Oct.--Nov. 2026" if date.startswith("2026-10") else "9 Dec. 2026",
                     tex(h.cpufreq_driver_governor.split(",")[0].replace(" / ", " + ")),
                     tex(h.idle_pkg_w_s0_s1.replace(" / ", "/")), tex(h.uncore_ghz_at_rest.split(" (")[0].replace(" / ", "/")),
                     "350 / 420" + (", locked" if "locked" in h.pl1_pl2 else " (not read back)"),
                     tex(h.microcode), "USE134F-7.10" if date.startswith("2026-12") else "not recorded"))
    lines = [" & ".join(r) + r" \\" for r in rows]
    (OUT / "tab_node_state.tex").write_text("% Generated by plots.py from node_state.csv and quadrant_node_states.csv.\n"
                                            + "\n".join(lines) + "\n")


LOG = ROOT / "docs/SNC4_CAMPAIGN_LOG.md"


def log_jobs() -> list[list[str]]:
    """The rows of the Jobs table in docs/SNC4_CAMPAIGN_LOG.md (job, block, campaign, start-end, s, launches, note)."""

    text = LOG.read_text().split("## Jobs", 1)[1]
    rows = []
    for line in text.splitlines():
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) == 7 and cells[0].isdigit():
            rows.append(cells)
    return rows


def tab_blocks() -> None:
    drift = load("drift")
    rows = []
    for job, block, camp, when, secs, launches, _ in log_jobs():
        camp = camp.strip("`")
        d = drift[drift.campaign.eq(camp)] if len(drift) else drift
        anchor = f"{d.gbs.iloc[0]:.1f}" if len(d) else "—"
        rows.append(f"{job} & {tex(block)} & {tex(camp.replace('snc4-twomodes_', ''))} & {when.replace('–', '--')} & "
                    f"{int(secs):,} & {launches} & {anchor} \\\\")
    (OUT / "tab_blocks.tex").write_text("% Generated by plots.py from docs/SNC4_CAMPAIGN_LOG.md (Jobs) and drift.csv.\n"
                                        + "\n".join(rows) + "\n")


def tab_q11() -> None:
    q11 = load("q11")
    rows = []
    for r in q11.itertuples():
        shares = json.loads(r.node_share)
        nodes = ", ".join(f"N{k} {v * r.pages_gib:.2f}" for k, v in sorted(shares.items(), key=lambda kv: int(kv[0])))
        what = {"preferred local HBM, spill": "\\texttt{-{}-preferred} own HBM",
                "membind local + next tile HBM": "\\texttt{-{}-membind} own + next tile",
                "56 threads, first touch over 4 HBM nodes": "56 threads, first touch, 4 nodes"}.get(r.placement, tex(r.placement))
        cores = 56 if r.gib == 48 else 14
        rows.append(f"{int(r.gib)} & {cores} & {what} & {nodes} & {100 * r.ddr_page_share:.0f} & {r.gbs:.0f} & {r.ratio:.2f} \\\\")
    (OUT / "tab_q11.tex").write_text("% Generated by plots.py from q11.csv.\n" + "\n".join(rows) + "\n")
    short = []
    for r in q11[q11.placement.str.startswith("preferred")].itertuples():
        shares = json.loads(r.node_share)
        nodes = " + ".join(f"{v * r.pages_gib:.2f}" for _, v in sorted(shares.items(), key=lambda kv: int(kv[0])))
        short.append(f"{int(r.gib)}, 14 cores & {nodes} & {r.gbs:.0f} & {r.ratio:.2f} \\\\")
    (OUT / "tab_q11_short.tex").write_text("% Generated by plots.py from q11.csv.\n" + "\n".join(short) + "\n")


# ----------------------------------------------------------------------------------------------- main


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    fig_q1_domain("hbm", "q1_domain_hbm")
    fig_q1_domain("ddr", "q1_domain_ddr")
    fig_q2()
    fig_q3_operating_point()
    fig_q3_energy()
    fig_decomposition()
    fig_q4()
    fig_q4b()
    fig_q5()
    fig_q6()
    fig_q7q8()
    fig_hybrid()
    fig_drift()
    fig_sweep()
    numbers()
    tab_predictions_main()
    tab_verdicts()
    tab_needed_runs()
    tab_needed_groups()
    frames_backup()
    tab_triad_read()
    tab_node_state()
    tab_blocks()
    tab_q11()
    print(f"wrote {len(list(OUT.glob('*.pdf')))} figures and {len(list(OUT.glob('*.tex')))} tex files to {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
