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
    w, h = 8.4, 5.0
    fig = go.Figure()
    kinds = (("read", "circle", "solid"), ("triad", "square", "dash"), ("copy", "diamond", "dot"))
    for kind, symbol, dash in kinds:
        a = q1[q1.kind.eq(kind) & q1.tier.eq(tier) & q1.domains_active.eq(1)] if len(q1) else q1
        b = q3[q3.kind.eq(kind) & q3.tier.eq(tier) & q3.domains_active.eq(1)] if len(q3) else q3
        frame = pd.concat([a, b[~b.cores_per_domain.isin(a.cores_per_domain)] if len(b) else b], ignore_index=True)
        if frame.empty:
            continue
        frame = frame.sort_values("cores_per_domain")
        label = kind if kind == "read" else kind.capitalize()
        fig.add_trace(go.Scatter(x=frame.cores_per_domain, y=frame.gbs, mode="lines+markers",
                                 name=f"SNC4 {label}", line=dict(color=color, dash=dash, width=2.2),
                                 marker=dict(symbol=symbol, size=8, color=color), error_y=errors(frame)))
        refs = frame[frame.quadrant_ref.notna()]
        if len(refs) and kind != "copy":
            fig.add_trace(go.Scatter(x=refs.cores_per_domain, y=refs.quadrant_ref, mode="markers",
                                     name=f"Quadrant {label}",
                                     marker=ref_marker(symbol + "-open", 10)))
    if tier == "ddr":
        cases = load("cases")
        q1c = cases[cases.question.eq("Q1c") & cases["mode"].eq("snc4")] if len(cases) else cases
        # G16 (TWO_MODES.md section 3.2, estimated): k = 3: 37-45, k = 5: 45-56, k = 6: 54-66 GB/s.
        for k, lo, hi in ((3, 37, 45), (5, 45, 56), (6, 54, 66)):
            band(fig, k - 0.35, k + 0.35, lo, hi)
        fig.add_trace(go.Scatter(x=[None], y=[None], mode="markers", name="G16 (estimated)",
                                 marker=dict(symbol="square", size=11, color=RANGE_COLOR)))
        if len(q1c):
            q1c = q1c.sort_values("cores_per_domain")
            fig.add_trace(go.Scatter(x=q1c.cores_per_domain, y=q1c.gbs, mode="markers", name="Q1c diagnostic",
                                     marker=dict(symbol="x", size=10, color=HYBRID_COLOR), error_y=errors(q1c)))
        else:
            pending(fig, "Q1c (k = 3, 5, 6; THP off):<br>data pending (block ghybrid)", x=0.42, y=0.72, size=SMALL)
    style(fig, w, h, margin=dict(l=62, r=10, t=50, b=60))
    fig.update_layout(legend=legend_top(entrywidth=95))
    fig.update_xaxes(title_text="streaming cores on one domain", tickvals=[1, 2, 4, 6, 8, 10, 12, 14], range=[0, 14.8])
    fig.update_yaxes(title_text="useful GB/s (measured)", rangemode="tozero")
    if tier == "ddr":
        fig.update_yaxes(range=[0, 245])
    save(fig, name, w, h)


def fig_q2() -> None:
    """Q2: per-domain rate and socket rate against the number of domains streaming at once."""

    q2 = load("snc4_q2")
    w, h = 14.0, 3.9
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


DECOMPOSITION_CASES = (
    ("q3_read_hbm_k14_d2_spread_random", "2 domains, 28"),
    ("q3_read_hbm_k14_d3_spread_random", "3 domains, 42"),
    ("q3_read_hbm_k14_d4_spread_random", "4 domains, 56"),
    ("q3_read_hbm_t40_packed_random", "40 packed"),
    ("q5_read_hbm_k14_s1_random", "socket 1, 56"),
    ("q5_read_hbm_k14_d8_random", "2 sockets, 112"),
    ("q3_triad_hbm_k14_d4_spread_random", "Triad, 56"),
    ("q4_read_hbm_interleave_k56_s0_thpon_random", "interleave, 56"),
    ("q3_read_hbm_k14_d1_spread_random", "1 domain, 14"),
)


def fig_decomposition() -> None:
    """The cross-mode ratio split into uncore clock × controller GB/s per uncore GHz × useful/controller bytes.

    Log-scale stacked bars: the three segments add up to ln(ratio), marked by the diamond and printed on the right.
    Rows are read unless marked; the numbers are cores. Only the 1-domain row is unclipped.
    """

    dec = load("decomposition")
    w, h = 8.4, 5.1
    fig = go.Figure()
    rows = [(n, label) for n, label in DECOMPOSITION_CASES if row(dec, name=n) is not None]
    labels = [label for _, label in rows]
    parts = (("per_ghz_factor", "bytes per cycle: mode", HBM_COLOR),
             ("clock_factor", "uncore clock: n.s.", QUADRANT_COLOR),
             ("bytes_factor", "accounting", "#C9C9C9"))
    for key, name, color in parts:
        values = [math.log(val(dec, key, name=n)) for n, _ in rows]
        fig.add_trace(go.Bar(y=labels, x=values, orientation="h", name=name, marker_color=color, width=0.66))
    ratio = [val(dec, "decomposition_ratio", name=n) for n, _ in rows]
    fig.add_trace(go.Scatter(y=labels, x=[math.log(r) for r in ratio], mode="markers", name="SNC4 ÷ Quadrant",
                             marker=dict(symbol="diamond", size=9, color="#111111", line=dict(width=1, color="white"))))
    for label, r in zip(labels, ratio):
        fig.add_annotation(x=math.log(1.62), y=label, text=f"{r:.2f}×", showarrow=False, xanchor="right",
                           font=dict(size=SMALL, color=INK))
    fig.add_vrect(x0=math.log(0.95), x1=math.log(1.05), fillcolor=RANGE_COLOR, opacity=0.7, line_width=0, layer="below")
    if not rows:
        pending(fig, "data pending")
    ticks = [0.6, 0.8, 1.0, 1.2, 1.4]
    style(fig, w, h, margin=dict(l=8, r=8, t=50, b=8))
    fig.update_layout(barmode="relative", legend=legend_top(x=-0.38, y=1.0, entrywidth=150))
    fig.update_xaxes(tickvals=[math.log(t) for t in ticks], ticktext=[f"{t:.1f}×" for t in ticks], tickangle=0,
                     range=[math.log(0.56), math.log(1.64)], title_text=None, zeroline=True, zerolinecolor="#555555",
                     showgrid=True, gridcolor="#EEEEEE")
    fig.update_yaxes(autorange="reversed", ticks="", showgrid=False, tickfont=dict(size=SMALL), tickmode="array",
                     tickvals=labels, ticktext=labels)
    save(fig, "decomposition", w, h)


def fig_q4() -> None:
    """Q4: where one domain's (and one socket's) pages live, against the Quadrant cells."""

    q4 = load("snc4_q4")
    w, h = 14.0, 4.1
    fig = make_subplots(rows=1, cols=2, column_widths=[0.56, 0.44], horizontal_spacing=0.24)
    one = [("q4_read_hbm_local_k14_d1_random", "own HBM node", HBM_COLOR, None),
           ("q4_read_hbm_tile_k14_d1_random", "next tile's HBM", HBM_COLOR, (0.60, 0.85)),
           ("q4_read_hbm_remote_k14_d1_random", "other socket's HBM", HBM_COLOR, (0.15, 0.35)),
           ("q4_read_hbm_interleave_k14_d1_thpon_random", "interleave, THP on", tint(HBM_COLOR, 0.4), (0.70, 0.95)),
           ("q4_read_hbm_interleave_k14_d1_thpoff_random", "interleave, THP off", tint(HBM_COLOR, 0.6), None)]
    sock = [("q4_read_hbm_firsttouch_k56_s0_random", "4 ranks, own", HBM_COLOR, None),
            ("q4_read_hbm_interleave_k56_s0_thpon_random", "interleave, THP on", tint(HBM_COLOR, 0.4), None),
            ("q4_read_hbm_interleave_k56_s0_thpoff_random", "interleave, THP off", tint(HBM_COLOR, 0.6), None)]
    local = val(q4, "gbs", name="q4_read_hbm_local_k14_d1_random")
    for col, cases in ((1, one), (2, sock)):
        present = [(n, lab, c, b) for n, lab, c, b in cases if row(q4, name=n) is not None]
        if not present:
            pending(fig, "data pending (block q4)", xref=f"x{'' if col == 1 else col} domain", yref="paper")
            continue
        labels = [lab for _, lab, _, _ in present]
        values = [val(q4, "gbs", name=n) for n, _, _, _ in present]
        fig.add_trace(go.Bar(y=labels, x=values, orientation="h", marker_color=[c for _, _, c, _ in present],
                             showlegend=False, text=[f"{v:.0f}" for v in values], textposition="inside",
                             insidetextanchor="end", textfont=dict(size=SMALL, color="white"), width=0.62), 1, col)
        for i, (n, lab, _, b) in enumerate(present):
            if b and ok(local):
                band(fig, b[0] * local, b[1] * local, i - 0.42, i + 0.42, 1, col)
        refs = [(lab, val(q4, "quadrant_ref", name=n)) for n, lab, _, _ in present]
        refs = [(lab, v) for lab, v in refs if ok(v)]
        if refs:
            fig.add_trace(go.Scatter(y=[r[0] for r in refs], x=[r[1] for r in refs], mode="markers",
                                     name="Quadrant, same CPUs",
                                     marker=ref_marker("diamond-open", 12), showlegend=col == 1), 1, col)
    if ok(local):
        fig.add_trace(go.Scatter(x=[None], y=[None], mode="markers", name="predicted range (estimated)",
                                 marker=dict(symbol="square", size=11, color=RANGE_COLOR)), 1, 1)
    style(fig, w, h, margin=dict(l=8, r=20, t=30, b=60))
    fig.update_layout(legend=legend_top(x=0.0), uniformtext=dict(minsize=SMALL, mode="show"))
    fig.update_traces(textangle=0, selector=dict(type="bar"))
    fig.update_yaxes(autorange="reversed", ticks="", tickfont=dict(size=SMALL))
    fig.update_xaxes(title_text="useful GB/s (measured), 1 domain of 14 cores", range=[0, 260], row=1, col=1)
    fig.update_xaxes(title_text="GB/s (measured), 56 cores", range=[0, 800], row=1, col=2)
    save(fig, "q4_locality", w, h)


def fig_q4b() -> None:
    """Q4b: socket 0's cross-tile read matrix (reader domain × target tile), ratio to the reader's local read."""

    q4b, q4all = load("q4b"), load("q4b_all")
    w, h = 14.0, 4.0
    fig = make_subplots(rows=1, cols=2, column_widths=[0.5, 0.5], horizontal_spacing=0.14)
    panel(fig, "one domain on each tile's HBM", 0.0)
    panel(fig, "four domains crossing at once", 0.6)
    readers = [f"s0d{i}" for i in range(4)]
    tiles = [f"tile {t}" for t in range(4)]
    known = {}
    if len(q4b) and {"reader", "target_tile", "ratio", "gbs"} <= set(q4b.columns):
        for r in q4b.itertuples():
            known[(r.reader, int(r.target_tile))] = (r.gbs, r.ratio)
    else:  # what Q1 and Q4 measured already: s0d0 on its own tile and on tile 1
        local = val(load("snc4_q1"), "gbs", name="q1_read_hbm_k14_d1_random")
        tile = val(load("snc4_q4"), "gbs", name="q4_read_hbm_tile_k14_d1_random")
        if ok(local):
            known[("s0d0", 0)] = (local, 1.0)
            if ok(tile):
                known[("s0d0", 1)] = (tile, tile / local)
        pending(fig, "other cells: data pending<br>(block gtile)", xref="x domain", yref="y domain", x=0.62, y=0.4,
                size=SMALL)
    z = [[known.get((r, t), (None, None))[1] for t in range(4)] for r in readers]
    text = [[(f"{known[(r, t)][0]:.0f}<br>{known[(r, t)][1]:.2f}×" if (r, t) in known else "") for t in range(4)]
            for r in readers]
    fig.add_trace(go.Heatmap(z=z, x=tiles, y=readers, text=text, texttemplate="%{text}", textfont=dict(size=SMALL),
                             colorscale=[[0, "#FFFFFF"], [1, HBM_COLOR]], zmin=0.3, zmax=1.15, showscale=False,
                             xgap=2, ygap=2), 1, 1)
    fig.update_yaxes(autorange="reversed", title_text="reading domain", row=1, col=1)
    fig.update_xaxes(title_text="target: HBM of", row=1, col=1, showgrid=False)
    anchor = val(load("snc4_q3"), "gbs", name="q3_read_hbm_k14_d4_spread_random")
    if len(q4all) and {"offset", "gbs", "anchor_gbs"} <= set(q4all.columns):
        f = q4all.sort_values("offset")
        anchor = f.anchor_gbs.iloc[0]
        xs, ys = ["all own HBM"] + [f"all tile + {int(o)}" for o in f.offset], [anchor] + list(f.gbs)
    else:
        xs, ys = ["all own HBM", "all tile + 1", "all tile + 2"], [anchor, None, None]
        pending(fig, "data pending (block gtile)", xref="x2 domain", yref="y2 domain", x=0.67, y=0.4, size=SMALL)
    fig.add_trace(go.Bar(x=xs, y=ys, marker_color=[HBM_COLOR] + [tint(HBM_COLOR, 0.4)] * (len(xs) - 1), showlegend=False,
                         text=[f"{v:.0f}" if ok(v) else "" for v in ys], textposition="outside", cliponaxis=False,
                         width=0.6), 1, 2)
    if ok(anchor):  # G4 (estimated): 0.55-0.80 x the all-local anchor
        for i in (1, 2):
            band(fig, i - 0.4, i + 0.4, 0.55 * anchor, 0.80 * anchor, 1, 2)
        fig.add_annotation(x=2.4, y=0.80 * anchor, text="G4", showarrow=False, yanchor="bottom", xanchor="right",
                           font=dict(size=SMALL, color=PENDING_INK), row=1, col=2)
    style(fig, w, h, legend=False, margin=dict(l=8, r=10, t=26, b=56))
    fig.update_xaxes(ticks="")
    fig.update_yaxes(title_text="useful GB/s (measured)", range=[0, 800], row=1, col=2)
    save(fig, "q4b_cross_tile", w, h)


def fig_q5() -> None:
    """Q5 and Q1b: each socket alone and both at once (read, Triad); every domain's local read."""

    q5t, q1b = load("q5_tidy"), load("q1b")
    w, h = 14.0, 4.0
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
                             text=[f"{v:.0f}" for v in f.gbs], textposition="outside", cliponaxis=False), 1, 2)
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
    fig.update_yaxes(title_text="GB/s (measured)", range=[0, 1800], row=1, col=1)
    fig.update_yaxes(range=[0, 260], row=1, col=2)
    save(fig, "q5_sockets", w, h)


def fig_q6() -> None:
    """Q6 and Q6b: idle dependent-load latency by target, and local latency against streaming neighbours."""

    q6, q6b, comp = load("snc4_q6"), load("q6b"), load("comparison")
    ref = reference()
    w, h = 14.0, 4.0
    fig = make_subplots(rows=1, cols=2, column_widths=[0.58, 0.42], horizontal_spacing=0.10)
    targets = ["own", "tile + 1", "tile + 2", "tile + 3", "socket 1"]
    roles = {"local": "own", "tile": "tile + 1", "remote": "socket 1"}
    have = len(q6) and {"tier", "locality", "neighbours", "latency_ns"} <= set(q6.columns)
    for tier, color, sym in (("hbm", HBM_COLOR, "circle"), ("ddr", DDR_COLOR, "square")):
        points = {}
        if have:
            for _, r in q6[q6.tier.eq(tier) & q6.neighbours.eq(0)].iterrows():
                points[roles.get(r.locality, r.locality)] = r.latency_ns
        if len(q6b) and {"tier", "offset", "latency_ns"} <= set(q6b.columns):
            for _, r in q6b[q6b.tier.eq(tier)].iterrows():
                points["own" if r.offset == 0 else f"tile + {int(r.offset)}"] = r.latency_ns
        xs = [t for t in targets if t in points]
        if xs:
            fig.add_trace(go.Scatter(x=xs, y=[points[t] for t in xs], mode="markers+lines", name=f"SNC4 {tier.upper()}",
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
        if have:
            f = q6[q6.tier.eq(tier) & q6.locality.eq("local")].sort_values("neighbours")
            fig.add_trace(go.Scatter(x=f.neighbours, y=f.latency_ns, mode="markers+lines", showlegend=False,
                                     line=dict(color=color, width=2), marker=dict(symbol=sym, size=9, color=color)), 1, 2)
    qhbm = ref[ref.snc4_case.eq("q6_latency_local_hbm_n00")]
    if len(qhbm) and qhbm.quadrant_value.iloc[0]:  # P6a (estimated): SNC4 local HBM 5-20 ns below Quadrant
        q0 = float(qhbm.quadrant_value.iloc[0])
        band(fig, -0.4, 0.4, q0 - 20, q0 - 5, 1, 1)
        fig.add_annotation(x=-0.42, y=q0 - 12.5, text="P6a", showarrow=False, xanchor="right",
                           font=dict(size=SMALL, color=PENDING_INK), row=1, col=1)
    if not have:
        pending(fig, "SNC4 pending (q6); tiles + 2, + 3 (gtile)", xref="x domain", yref="y domain",
                x=0.42, y=0.92, size=SMALL)
        pending(fig, "SNC4 pending (q6)", xref="x2 domain", yref="y2 domain", x=0.5, y=0.92, size=SMALL)
    style(fig, w, h, margin=dict(l=8, r=8, t=30, b=64))
    fig.update_layout(legend=legend_top())
    fig.update_xaxes(categoryorder="array", categoryarray=targets, ticks="", title_text="idle, from domain 0 to", tickangle=0,
                     range=[-1.2, 4.5], row=1, col=1)
    fig.update_xaxes(title_text="own node, streaming neighbours", tickvals=[0, 4, 13], range=[-1, 14], row=1, col=2)
    fig.update_yaxes(title_text="ns (measured)", range=[0, 330], row=1, col=1)
    fig.update_yaxes(range=[0, 330], row=1, col=2)
    save(fig, "q6_latency", w, h)


def fig_q7q8() -> None:
    """Q7: random data against constants and zeros. Q8: each domain's share of the socket's HBM controller bytes."""

    q7, shares = load("snc4_q7"), load("q8_shares")
    ref = reference()
    w, h = 14.0, 4.0
    fig = make_subplots(rows=1, cols=2, column_widths=[0.42, 0.58], horizontal_spacing=0.12)
    panel(fig, "Q8: share of socket 0's HBM CAS, by box", 0.52)
    have7 = len(q7) and {"pattern", "total_cores", "gbs", "random_gbs"} <= set(q7.columns)
    if have7:
        for cores, color in ((56, HBM_COLOR), (14, tint(HBM_COLOR, 0.4)), (32, tint(HBM_COLOR, 0.6))):
            f = q7[q7.total_cores.eq(cores)]
            if f.empty:
                continue
            x = ["random"] + list(f.pattern)
            y = [f.random_gbs.iloc[0]] + list(f.gbs)
            fig.add_trace(go.Bar(x=x, y=y, name=f"SNC4, {cores} cores", marker_color=color, offsetgroup=str(cores)), 1, 1)
    else:
        pending(fig, "SNC4: data pending (block q7q8)", xref="x domain", yref="y domain", y=0.25, size=SMALL)
    qref = {}
    for pattern in ("const", "zero"):
        hit = ref[ref.snc4_case.eq(f"q7_read_hbm_k14_d4_{pattern}")]
        if len(hit) and hit.quadrant_value.iloc[0]:
            qref[pattern] = float(hit.quadrant_value.iloc[0])
    hit = ref[ref.snc4_case.eq("q3_read_hbm_k14_d4_spread_random")]
    if len(hit) and hit.dec9_value.iloc[0]:
        qref = {"random": float(hit.dec9_value.iloc[0]), **qref}
    if qref:
        fig.add_trace(go.Scatter(x=list(qref), y=list(qref.values()), mode="markers", name="Quadrant, 56 cores, 9 Dec.",
                                 marker=ref_marker("diamond-open", 11)), 1, 1)
    have8 = len(shares) and {"domain", "tier", "box", "share"} <= set(shares.columns)
    if have8:
        f = shares[shares.tier.eq("hbm")]
        domains = sorted(f.domain.unique())
        z = [[val(f, "share", domain=d, box=b) for b in sorted(f.box.unique())] for d in domains]
        fig.add_trace(go.Heatmap(z=z, x=sorted(f.box.unique()), y=list(range(len(domains))),
                                 colorscale=[[0, "#FFFFFF"], [1, HBM_COLOR]],
                                 zmin=0, zmax=max(0.13, max(max(r) for r in z)), showscale=False), 1, 2)
        fig.update_yaxes(tickvals=list(range(len(domains))), ticktext=domains, row=1, col=2)
        fig.update_xaxes(title_text="HBM box (0–31)", row=1, col=2)
    else:
        pending(fig, "data pending (block q7q8)<br>P8: ≥ 90% on the domain's own 8 boxes", xref="x2 domain",
                yref="y2 domain", size=SMALL)
        fig.add_trace(go.Scatter(x=[0, 31], y=[0, 3], mode="markers", marker=dict(opacity=0), showlegend=False), 1, 2)
        fig.update_yaxes(tickvals=[0, 1, 2, 3], ticktext=[f"s0d{i}" for i in range(4)], range=[3.6, -0.6], row=1, col=2)
        fig.update_xaxes(range=[-0.8, 31.8], row=1, col=2)
        for i in range(4):  # P8 (estimated): domain i's traffic on boxes 8i..8i+7
            fig.add_shape(type="rect", x0=8 * i - 0.5, x1=8 * i + 7.5, y0=i - 0.5, y1=i + 0.5, fillcolor=RANGE_COLOR,
                          line_width=0, layer="below", row=1, col=2)
        fig.update_xaxes(title_text="HBM box; grey: P8 expected group", row=1, col=2)
    style(fig, w, h, margin=dict(l=8, r=8, t=30, b=62))
    fig.update_layout(barmode="group", legend=legend_top(title=dict(text="<b>Q7</b> ", font=dict(size=SMALL))))
    fig.update_yaxes(title_text="GB/s (measured)", range=[0, 780], row=1, col=1)
    fig.update_xaxes(ticks="", title_text="data pattern, HBM read", row=1, col=1)
    save(fig, "q7q8_pattern_boxes", w, h)


def fig_hybrid() -> None:
    """Q9 and Q9b: h of 14 cores per domain on local HBM, 14 - h on local DDR; HBM and DDR parts stacked."""

    q9, q9b = load("q9"), load("q9b")
    w, h = 14.0, 4.0
    fig = make_subplots(rows=1, cols=2, horizontal_spacing=0.10)
    frames = [f for f in (q9, q9b) if len(f) and {"domains", "h", "hbm_gbs", "ddr_gbs"} <= set(f.columns)]
    data = pd.concat(frames, ignore_index=True) if frames else pd.DataFrame()
    one = val(load("snc4_q1"), "gbs", name="q1_read_hbm_k14_d1_random")
    four = val(load("snc4_q3"), "gbs", name="q3_read_hbm_k14_d4_spread_random")
    for col, domains, base, bounds, hs in ((1, 1, one, (0.90, 1.00, "G14"), (4, 7, 10, 12, 13)),
                                           (2, 4, four, (0.90, 1.05, "G15"), (7, 10, 12, 13))):
        f = data[data.domains.eq(domains)].sort_values("h") if len(data) else data
        x_all = list(hs) + [14]
        if len(f):
            fig.add_trace(go.Bar(x=f.h, y=f.hbm_gbs, name="HBM members", marker_color=HBM_COLOR, showlegend=col == 1), 1, col)
            fig.add_trace(go.Bar(x=f.h, y=f.ddr_gbs, name="DDR members", marker_color=DDR_COLOR, showlegend=col == 1), 1, col)
        else:
            pending(fig, f"data pending<br>(blocks {'q9, ghybrid' if col == 1 else 'ghybrid'})",
                    xref=f"x{'' if col == 1 else 2} domain", yref=f"y{'' if col == 1 else 2} domain", y=0.3, size=SMALL)
        if ok(base):
            fig.add_trace(go.Bar(x=[14], y=[base], name="HBM only (Q1, Q3)", marker_color=tint(HBM_COLOR, 0.35),
                                 showlegend=col == 1), 1, col)
            lo, hi, tag = bounds
            fig.add_hrect(y0=lo * base, y1=hi * base, fillcolor=RANGE_COLOR, opacity=0.7, line_width=0, layer="below",
                          row=1, col=col)
            fig.add_annotation(x=x_all[0] - 0.6, y=hi * base, text=tag, showarrow=False, yanchor="bottom", xanchor="left",
                               font=dict(size=SMALL, color=PENDING_INK), row=1, col=col)
        fig.update_xaxes(tickvals=x_all, range=[x_all[0] - 1.2, 15], row=1, col=col)
    style(fig, w, h, margin=dict(l=8, r=8, t=30, b=56))
    fig.update_layout(barmode="stack", legend=legend_top())
    fig.update_xaxes(title_text="one domain: h HBM cores of 14", row=1, col=1)
    fig.update_xaxes(title_text="four domains: h HBM cores of 14 each", row=1, col=2)
    fig.update_yaxes(title_text="GB/s (measured)", range=[0, 260], row=1, col=1)
    fig.update_yaxes(range=[0, 780], row=1, col=2)
    save(fig, "hybrid", w, h)


def fig_placement() -> None:
    """Q10 and Q11: every software placement for one domain, and the capacity spill beyond one HBM node."""

    q10, q11, q4, q1 = load("q10"), load("q11"), load("snc4_q4"), load("snc4_q1")
    w, h = 14.0, 4.0
    fig = make_subplots(rows=1, cols=2, column_widths=[0.58, 0.42], horizontal_spacing=0.12)
    panel(fig, "Q10: one domain, 14 cores", 0.0)
    panel(fig, "Q11: beyond 16 GiB", 0.6)
    entries = [  # (label, case measured by Q1 or Q4, q10 placement label, colour)
        ("membind own HBM", ("q1", "q1_read_hbm_k14_d1_random"), "membind local HBM", HBM_COLOR),
        ("membind own DDR", ("q1", "q1_read_ddr_k14_d1_random"), "membind local DDR", DDR_COLOR),
        ("membind own DDR + HBM", None, "membind local DDR + HBM", HYBRID_COLOR),
        ("interleave own HBM + DDR", None, "interleave local HBM + DDR", HYBRID_COLOR),
        ("membind next tile's HBM", ("q4", "q4_read_hbm_tile_k14_d1_random"), "membind next tile's HBM", HBM_COLOR),
        ("interleave 4 HBM (THP on)", ("q4", "q4_read_hbm_interleave_k14_d1_thpon_random"),
         "interleave socket's 4 HBM nodes (THP on)", HBM_COLOR),
        ("membind other socket's HBM", ("q4", "q4_read_hbm_remote_k14_d1_random"), "membind other socket's HBM", HBM_COLOR),
    ]
    labels, values, colors = [], [], []
    for label, measured, placement, color in entries:
        v = val(q10, "gbs", placement=placement)
        if not ok(v) and measured:
            v = val(q1 if measured[0] == "q1" else q4, "gbs", name=measured[1])
        labels.append(label)
        values.append(v if ok(v) else None)
        colors.append(color)
    fig.add_trace(go.Bar(y=labels, x=values, orientation="h", marker_color=colors, showlegend=False,
                         text=[f"{v:.0f}" if v else "" for v in values], textposition="outside",
                         textfont=dict(size=SMALL), cliponaxis=False, width=0.66), 1, 1)
    for label, v in zip(labels, values):
        if v is None:
            fig.add_annotation(x=4, y=label, text="pending (gplace)", showarrow=False, xanchor="left",
                               font=dict(size=SMALL, color=PENDING_INK), row=1, col=1)
    fig.update_yaxes(autorange="reversed", ticks="", tickfont=dict(size=SMALL), tickmode="array", tickvals=labels,
                     ticktext=labels, row=1, col=1)
    caps = [("12", 12, "preferred"), ("20", 20, "preferred"), ("28", 28, "preferred"), ("20*", 20, "membind")]
    have11 = len(q11) and {"gib", "placement", "gbs"} <= set(q11.columns)
    one = val(q1, "gbs", name="q1_read_hbm_k14_d1_random")
    xs = [c[0] for c in caps]
    ys = []
    for label, gib, policy in caps:
        hit = q11[q11.gib.eq(gib) & q11.placement.str.startswith(policy)] if have11 else pd.DataFrame()
        ys.append(float(hit.gbs.iloc[0]) if len(hit) else None)
    fig.add_trace(go.Bar(x=xs, y=ys, marker_color=HBM_COLOR, showlegend=False, width=0.6,
                         text=[f"{v:.0f}" if v else "" for v in ys], textposition="outside", cliponaxis=False), 1, 2)
    if ok(one):  # G7 and G8 (estimated), as fractions of the local read
        for i, (lo, hi) in enumerate(((0.95, 1.05), (0.80, 0.95), (0.65, 0.85), (0.85, 0.97))):
            band(fig, i - 0.4, i + 0.4, lo * one, hi * one, 1, 2)
    if not have11:
        pending(fig, "pending (block gplace)<br>grey: G7, G8 (estimated)", xref="x2 domain",
                yref="y2 domain", y=0.3, size=SMALL)
    style(fig, w, h, legend=False, margin=dict(l=8, r=8, t=30, b=56))
    fig.update_xaxes(title_text="GB/s (measured)", range=[0, 290], row=1, col=1)
    fig.update_xaxes(title_text="GiB (*: membind 2 nodes)", title_font=dict(size=SMALL), ticks="",
                     tickangle=0, row=1, col=2)
    fig.update_yaxes(range=[0, 260], row=1, col=2)
    save(fig, "placement", w, h)


def fig_drift() -> None:
    """The drift anchor (4 domains × 14 cores, local HBM read) that opens every block."""

    drift = load("drift")
    w, h = 8.4, 4.8
    fig = go.Figure()
    if len(drift):
        d = drift.reset_index(drop=True)
        labels = []
        for b, c in zip(d.block, d.campaign):
            t = re.search(r"T(\d{2})(\d{2})", str(c))
            labels.append(f"{b}<br>{t.group(1)}:{t.group(2)}" if b == "smoke" and t else b)
        med = d.gbs.median()
        fig.add_hrect(y0=0.95 * med, y1=1.05 * med, fillcolor=RANGE_COLOR, opacity=0.6, line_width=0, layer="below")
        fig.add_trace(go.Scatter(x=labels, y=d.gbs, mode="markers", marker=dict(size=10, color=HBM_COLOR),
                                 error_y=errors(d), name="anchor"))
        fig.add_hline(y=med, line=dict(color=INK, width=1, dash="dot"))
    style(fig, w, h, legend=False, margin=dict(l=62, r=10, t=10, b=60))
    fig.update_xaxes(ticks="", tickfont=dict(size=SMALL))
    fig.update_yaxes(title_text="useful GB/s (measured)", range=[600, 760])
    save(fig, "drift", w, h)


# ----------------------------------------------------------------------------------------------- numbers


class Numbers:
    def __init__(self) -> None:
        self.items: list[tuple[str, str]] = []

    def add(self, name: str, value: float, fmt: str = "{:.0f}") -> None:
        assert re.fullmatch(r"[A-Za-z]+", name), name
        self.items.append((name, fmt.format(value) if ok(value) else "pending"))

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
    cases = load("cases")
    q1c = cases[cases.question.eq("Q1c")] if len(cases) else cases
    N.text("qOneCStatus", "measured" if len(q1c) else "pending")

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
    N.add("decModeShare", pct(g(dec, "mode_share", name=n))); N.add("decNodeShare", pct(g(dec, "node_share", name=n)))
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
        N.add("sOneOverZero", s.s1_gbs / s.s0_gbs, "{:.2f}"); N.add("sBothOverSum", s.both_over_sum, "{:.3f}")
        N.add("sBothQ", s.quadrant_ref_both); N.add("sBothQRatio", s.ratio_both_to_ref, "{:.2f}")
        N.add("sOneQ", s.quadrant_ref_s1)
    if t is not None:
        N.add("tZero", t.s0_gbs); N.add("tOne", t.s1_gbs); N.add("tBoth", t.both_gbs)
        N.add("tBothOverSum", t.both_over_sum, "{:.3f}"); N.add("tBothQ", t.quadrant_ref_both)

    N.add("sBothModeShare", pct(g(dec, "mode_share", name="q5_read_hbm_k14_d8_random")))
    N.add("sBothNodeShare", pct(g(dec, "node_share", name="q5_read_hbm_k14_d8_random")))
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


def _frame(title: str, subtitle: str, body: str, source: str) -> str:
    return (f"\\begin{{frame}}{{{title}}}\n\\framesubtitle{{{subtitle}}}\n{body}\n\\source{{{source}}}\n"
            f"\\end{{frame}}\n")


def frames_predictions() -> str:
    """Backup frames: every prediction with its frozen range, the measured text and the verdict."""

    pred = load("predictions")
    out = []
    for prefix, size, what in (("P", 5, "Frozen predictions P (TWO\\_MODES.md section 3)"),
                               ("G", 6, "Gap-block predictions G (TWO\\_MODES.md section 3.1)")):
        p = pred[pred.id.str.startswith(prefix)].reset_index(drop=True) if len(pred) else pred
        chunks = [p.iloc[i:i + size] for i in range(0, len(p), size)]
        for i, chunk in enumerate(chunks, 1):
            rows = []
            for r in chunk.itertuples():
                measured = r.measured if isinstance(r.measured, str) and r.measured != "—" else r.reason
                rows.append(f"{tex(r.id)} & {tex(r.prediction)} & {tex(r.range)} & {tex(measured)} & "
                            f"{VERDICT_TAG.get(r.verdict, '')}\\,{tex(r.verdict)} \\\\")
            counts = chunk.verdict.value_counts()
            summary = ", ".join(f"{counts[k]} {k}" for k in ("held", "partly held", "failed", "inconclusive") if k in counts)
            body = ("\\predtable{%\n" + "\n\\midrule\n".join(rows) + "\n}")
            out.append(_frame(f"{what}, {chunk.id.iloc[0]}--{chunk.id.iloc[-1]}: {summary}",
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
            verdict = str(r.verdict).replace(" attributed to the mode", " mode").replace(" not separable", " n.s.") \
                .replace("can't separate mode from node", "can't separate").replace("no difference (within 5%)", "no difference")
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
                          "comparison.csv (notebook 08); SNC4 \\cQthreeA, \\cQthreeB, \\cQone, \\cQtwoQfive, \\cQfour; "
                          "Quadrant campaigns as listed (prefix flat- dropped). SNC4, Quadrant: useful GB/s, measured; "
                          "ratio: derived; mode / n.s.: share attributed to the mode / not separable, derived."))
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
    what = (f"the package reads {busy.pkg_w.min():.0f}--{busy.pkg_w.max():.0f} W once 24 or more cores stream"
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


def tab_needed_runs() -> None:
    ref = reference()
    need = ref[ref.match_quality.eq("none")]
    groups = []
    for q, f in need.groupby("question", sort=True):
        text = f.needed_quadrant_run.iloc[0]
        if text.startswith("none possible"):
            what = "none possible: no cross-tile role under Quadrant"
        else:
            what = re.sub(r"^Quadrant launch of \S+: ", "", text)
            what = re.sub(r"\(1 launch is enough.*?\)", "", what).strip().rstrip(",")
        groups.append(f"{tex(q)} & {len(f)} & {tex(what)} \\\\")
    (OUT / "tab_needed_runs.tex").write_text("% Generated by plots.py from quadrant_reference.csv; do not edit.\n"
                                             + "\n".join(groups) + "\n")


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


def tab_blocks() -> None:
    audit, drift = load("audit_blocks"), load("drift")
    rows = []
    for r in audit.itertuples() if len(audit) else []:
        d = drift[drift.campaign.eq(r.campaign)] if len(drift) else drift
        anchor = f"{d.gbs.iloc[0]:.1f}" if len(d) else "—"
        rows.append(f"{tex(r.block)} & {tex(r.campaign)} & {r.records} & {r.accepted} & {r.rejected} & {anchor} \\\\")
    (OUT / "tab_blocks.tex").write_text("% Generated by plots.py from audit_blocks.csv and drift.csv.\n"
                                        + "\n".join(rows) + "\n")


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
    fig_placement()
    fig_drift()
    numbers()
    tab_predictions_main()
    tab_needed_runs()
    frames_backup()
    tab_triad_read()
    tab_node_state()
    tab_blocks()
    print(f"wrote {len(list(OUT.glob('*.pdf')))} figures and {len(list(OUT.glob('*.tex')))} tex files to {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
