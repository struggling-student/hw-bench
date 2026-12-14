"""Figures of the HBM-ceiling campaign (notebook 09): bandwidth against uncore clock, levers, gap bridge.

Colours follow ``hwbench.plotting``: Flat HBM orange for node-14 data, muted ink for estimates and references.
Every trace says in its name whether it is measured or estimated.
"""

from __future__ import annotations

import plotly.graph_objects as go

from hwbench.analysis import style
from hwbench.plotting import CONFIG_COLORS, GRID, INK_2, MUTED, SURFACE

HBM = CONFIG_COLORS["flat_hbm"]
READ_C = "#2A78D6"
COPY_C = HBM
OTHER_C = "#7467D8"
WRITE_C = "#898781"
SNC4_C = "#1BAF7A"
VERDICT_COLORS = {"moves": HBM, "useful only": "#EDA100", "controller only": "#EDA100", "within 5%": MUTED,
                  "lower": READ_C}


def _family_color(family: str) -> str:
    if family == "read":
        return READ_C
    if family.startswith("mix k1"):
        return COPY_C
    if family.startswith("mix k0"):
        return WRITE_C
    return OTHER_C


def bandwidth_vs_uncore(points: list[dict], fits: dict[str, dict], snc4: dict | None = None,
                        references: dict[str, float] | None = None, target: float = 2.5,
                        floor: list[dict] | None = None) -> go.Figure:
    """Controller GB/s against uncore GHz: clipped 56-core launches, burst intervals, kappa lines to 2.5 GHz.

    ``floor``: launch points measured under the 2.0 GHz uncore minimum (phase 3), drawn over the 13 Dec model, which
    they did not enter.
    """

    fig = go.Figure()
    burst = [p for p in points if p["source"] == "burst"]
    if burst:
        step = max(1, len(burst) // 2500)
        sub = burst[::step]
        fig.add_trace(go.Scattergl(
            x=[p["ghz"] for p in sub], y=[p["ctrl"] for p in sub], mode="markers", name="burst, 11.6 ms intervals (measured)",
            marker=dict(size=3, color=[_family_color(p["family"]) for p in sub], opacity=0.18),
            hovertemplate="%{x:.2f} GHz, %{y:.0f} GB/s<extra>burst interval</extra>"))
    launch = [p for p in points if p["source"] == "launch"]
    for fam in sorted({p["family"] for p in launch}):
        group = [p for p in launch if p["family"] == fam]
        label = {"read": "read", "mix k1 nt": "Copy shape, NT", "mix k1 reg": "Copy shape, ordinary stores",
                 "mix k0 nt": "write only, NT", "mix k0 reg": "write only, ordinary"}.get(fam, fam.replace("mix ", ""))
        fig.add_trace(go.Scatter(
            x=[p["ghz"] for p in group], y=[p["ctrl"] for p in group], mode="markers", name=f"{label}, 6 s launches (measured)",
            marker=dict(size=9, color=_family_color(fam), line=dict(color=SURFACE, width=1),
                        symbol="diamond" if fam.startswith("mix k0") else "circle"),
            hovertemplate="%{x:.2f} GHz, %{y:.0f} GB/s<extra>" + label + "</extra>"))
    for name, fit in fits.items():
        if not fit.get("kappa"):
            continue
        color = READ_C if name == "read" else COPY_C
        x0 = 1.3
        fig.add_trace(go.Scatter(
            x=[x0, fit["ghz_max"]], y=[fit["kappa"] * x0, fit["kappa"] * fit["ghz_max"]], mode="lines",
            name=f"{name}: κ = {fit['kappa']:.0f} GB/s per GHz (fit, measured range)", line=dict(color=color, width=2)))
        fig.add_trace(go.Scatter(
            x=[fit["ghz_max"], target, target, fit["ghz_max"]],
            # the model range at the target (model.estimate): the spread between model forms, not a confidence band
            y=[fit["kappa"] * fit["ghz_max"], fit.get("est_lo", fit["at_target_kappa"]),
               fit.get("est_hi", fit["at_target_kappa"]), fit["kappa"] * fit["ghz_max"]],
            fill="toself", mode="lines", line=dict(width=0), fillcolor=color, opacity=0.15, showlegend=False,
            hoverinfo="skip"))
        fig.add_trace(go.Scatter(
            x=[fit["ghz_max"], target], y=[fit["kappa"] * fit["ghz_max"], fit["at_target_kappa"]], mode="lines",
            name=f"{name}: proportional to {target} GHz, shaded: model range (estimated)",
            line=dict(color=color, width=2, dash="dash")))
    for fam in sorted({p["family"] for p in floor or []}):
        group = [p for p in floor if p["family"] == fam]
        label = {"read": "read", "mix k1 nt": "Copy shape, NT", "mix k0 nt": "write only, NT",
                 "mix k2 nt": "Triad shape, NT"}.get(fam, fam.replace("mix ", ""))
        fig.add_trace(go.Scatter(
            x=[p["ghz"] for p in group], y=[p["ctrl"] for p in group], mode="markers",
            name=f"{label}, 2.0 GHz uncore minimum, 14 Dec (measured, not fitted)",
            marker=dict(size=11, color=SURFACE, symbol="square" if not fam.startswith("mix k0") else "diamond",
                        line=dict(color=_family_color(fam), width=2.5)),
            hovertemplate="%{x:.2f} GHz, %{y:.0f} GB/s<extra>" + label + ", floor</extra>"))
    if snc4:
        fig.add_trace(go.Scatter(
            x=[snc4["uncore_ghz"]], y=[snc4["ctrl_gbs"]], mode="markers",
            name="SNC4 Copy, node 13 (measured, other node)",
            marker=dict(size=13, symbol="star", color=SNC4_C, line=dict(color=INK_2, width=1))))
        fig.add_trace(go.Scatter(
            x=[snc4["uncore_ghz"], target], y=[snc4["ctrl_gbs"], snc4["ctrl_gbs"] * target / snc4["uncore_ghz"]],
            mode="lines", name="SNC4 Copy, proportional to 2.5 GHz (estimated)", line=dict(color=SNC4_C, dash="dot")))
    for label, value in (references or {}).items():
        if value > 1300:
            fig.add_annotation(xref="paper", x=1.01, y=1290, text=f"{label}: {value:.0f} ↑", showarrow=False,
                               xanchor="left", font=dict(size=11, color=INK_2))
            continue
        fig.add_hline(y=value, line=dict(color=MUTED, width=1, dash="dot"))
        below = value < 850  # keep neighbouring labels apart (HMAT 869 above its line, Reguly 820 below)
        fig.add_annotation(xref="paper", x=1.01, y=value, text=f"{label}: {value:.0f}", showarrow=False,
                           xanchor="left", yanchor="top" if below else "bottom", font=dict(size=11, color=INK_2))
    fig.add_vline(x=target, line=dict(color=GRID, width=1.5))
    title = "Socket 0 HBM at 56 cores: controller bandwidth against the clipped uncore clock"
    if floor:
        fig.add_vline(x=2.0, line=dict(color=INK_2, width=1.5, dash="dash"))
        fig.add_annotation(x=2.0, y=1250, text="uncore minimum set by the administrators (2.0 GHz)", showarrow=False,
                           xanchor="left", xshift=6, font=dict(size=11, color=INK_2))
        title = "Socket 0 HBM at 56 cores with a 2.0 GHz uncore minimum (14 Dec) over the 13 Dec model"
    style(fig, title, "uncore clock (GHz, CHA clockticks)", "controller GB/s (socket 0)", height=860)
    fig.update_xaxes(range=[1.3, 2.55])
    fig.update_yaxes(range=[300, 1320])
    fig.update_layout(legend=dict(orientation="h", y=-0.14, font=dict(size=11)), margin=dict(b=260, r=300))
    return fig


def lever_bars(rows: list[dict]) -> go.Figure:
    """Change in useful GB/s against each configuration's block reference, with the ±5% band."""

    shown = [r for r in rows if r.get("vs_ref") is not None and r.get("verdict") not in ("reference", "rejected")]
    shown.sort(key=lambda r: r["vs_ref"])
    labels = [f"{r['block']}: {r['config'].replace(r['block'] + '_', '')}" for r in shown]
    fig = go.Figure(go.Bar(
        x=[100 * r["vs_ref"] for r in shown], y=labels, orientation="h",
        marker=dict(color=[VERDICT_COLORS.get(r["verdict"], MUTED) for r in shown]),
        text=[r["verdict"] for r in shown], textposition="outside", textfont=dict(size=11, color=INK_2),
        customdata=[[r["reference"], r["useful_gbs"], r.get("ctrl_s0")] for r in shown],
        hovertemplate="%{y}: %{x:+.1f}% vs %{customdata[0]}<br>%{customdata[1]:.1f} useful, "
                      "%{customdata[2]:.1f} controller GB/s<extra></extra>"))
    fig.add_vrect(x0=-5, x1=5, fillcolor=GRID, opacity=0.5, line_width=0, layer="below")
    style(fig, "Levers: change in useful GB/s against the block reference (±5% band shaded)",
          "Δ useful GB/s vs block reference (%)", "", height=max(500, 22 * len(shown) + 200))
    fig.update_layout(showlegend=False, margin=dict(l=260, b=80))
    fig.update_yaxes(tickfont=dict(size=11))
    return fig


def gap_waterfall(steps: list[dict], references: dict[str, float]) -> go.Figure:
    """From the measured socket to the estimated unclipped SNC4 Copy, with the reference lines."""

    chain = steps[:4]
    names = [s["step"].replace(" (", "<br>(") + ("" if s["label"] == "measured" else f"<br>{s['label']}")
             for s in chain]
    values = [chain[0]["ctrl_gbs"]] + [b["ctrl_gbs"] - a["ctrl_gbs"] for a, b in zip(chain, chain[1:])]
    fig = go.Figure(go.Waterfall(
        x=names + ["estimated socket"], y=values + [0], measure=["absolute", "relative", "relative", "relative", "total"],
        text=[f"{chain[0]['ctrl_gbs']:.0f}"] + [f"+{v:.0f}" for v in values[1:]] + [f"{chain[-1]['ctrl_gbs']:.0f}"],
        textposition="outside", connector=dict(line=dict(color=GRID)),
        increasing=dict(marker=dict(color=HBM)), totals=dict(marker=dict(color=MUTED)),
        decreasing=dict(marker=dict(color=READ_C))))
    last = chain[-1]
    if last.get("low"):
        fig.add_trace(go.Scatter(x=["estimated socket"] * 2, y=[last["low"], last["high"]], mode="lines",
                                 line=dict(color=INK_2, width=3), showlegend=False, hoverinfo="skip"))
    for label, value in references.items():
        if value > 1300:
            continue
        fig.add_hline(y=value, line=dict(color=MUTED, width=1, dash="dot"),
                      annotation_text=f"{label}: {value:.0f}",
                      annotation_position="bottom left" if value < 850 else "top left",
                      annotation_font=dict(size=12, color=INK_2))
    style(fig, "Gap bridge, one socket, controller GB/s: one ordering of interacting steps",
          "", "controller GB/s (one socket)", height=600)
    fig.update_layout(showlegend=False, margin=dict(b=120))
    fig.update_xaxes(tickfont=dict(size=12), tickangle=0)
    fig.update_yaxes(range=[0, 1320])
    return fig
