#!/usr/bin/env python3
"""Notebook 09, the HBM ceiling on node 14: its reviewable source.

``python scripts/hbm_ceiling_notebook.py [--execute]`` writes ``notebooks/09_hbm_ceiling.ipynb`` from the cells below
and, with ``--execute``, runs it in place as ``scripts/execute_notebooks.py`` does. The notebook reads the campaign's
raw data under ``data/raw/nocap`` through ``analysis/ceiling`` (the same code as the documents), writes its tables to
``data/processed/hbm_ceiling`` and its figures (SVG + PNG) to ``figures/09_hbm_ceiling``.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import nbformat
from nbformat.v4 import new_code_cell as code
from nbformat.v4 import new_markdown_cell as md
from nbformat.v4 import new_notebook

ROOT = Path(__file__).resolve().parents[1]
NAME = "09_hbm_ceiling"

SETUP = f"""from pathlib import Path
import sys
import pandas as pd
import plotly.io as pio
from IPython.display import Markdown, display
ROOT = next(p for p in [Path.cwd(), *Path.cwd().parents] if (p / 'src/hwbench').is_dir())
sys.path[:0] = [str(ROOT / 'src'), str(ROOT / 'analysis/ceiling')]
from hwbench.analysis import export_figure
import figures, gap, levers, model

pio.renderers.default = 'notebook+png'
RAW = ROOT / 'data/raw/nocap'
TABLES = ROOT / 'data/processed/hbm_ceiling'
TABLES.mkdir(parents=True, exist_ok=True)


def say(text):
    display(Markdown(text))


def table(frame, digits=1):
    display(frame.style.format(precision=digits, na_rep='—').set_uuid({NAME!r}).hide(axis='index'))


def figure(fig, slug):
    export_figure(fig, slug, {NAME!r})


def export(frame, name):
    frame.to_csv(TABLES / f'{{name}}.csv', index=False, float_format='%.6g')


camps = levers.campaigns(RAW)
say('**Campaigns read:** ' + '; '.join(f"{{b}} {{', '.join(d.name for d in ds)}}" for b, ds in camps.items()))"""

LEVERS = """rows = levers.table(RAW)
lever_frame = pd.DataFrame(rows, columns=levers.COLUMNS)
export(lever_frame, 'levers')
view = lever_frame[['block', 'config', 'n', 'useful_gbs', 'ctrl_s0', 'uncore_ghz_s0', 'bzy_mhz_s0', 'pkg_w_s0',
                    'clip_s0', 'pj_per_useful_byte', 'pj_per_ctrl_byte', 'reference', 'vs_ref', 'ctrl_vs_ref',
                    'vs_anchor', 'verdict']].copy()
for c in ('clip_s0', 'vs_ref', 'ctrl_vs_ref', 'vs_anchor'):
    view[c] = 100 * view[c]
table(view.rename(columns={'useful_gbs': 'useful GB/s', 'ctrl_s0': 'ctrl GB/s', 'uncore_ghz_s0': 'uncore GHz',
                           'bzy_mhz_s0': 'core MHz', 'pkg_w_s0': 'pkg W', 'clip_s0': 'clip %',
                           'pj_per_useful_byte': 'pJ/useful B', 'pj_per_ctrl_byte': 'pJ/ctrl B',
                           'vs_ref': 'Δ useful %', 'ctrl_vs_ref': 'Δ ctrl %', 'vs_anchor': 'Δ vs anchor %'}))
moves = lever_frame[lever_frame.verdict == 'moves']
say('**Configurations that pass the 5% rule:** ' + (', '.join(f"`{c}` ({100 * v:+.1f}%)" for c, v in
    zip(moves.config, moves.vs_ref)) or 'none'))"""

LEVER_FIG = """figure(figures.lever_bars(rows), 'levers')"""

MODEL = """sources = [d for b in ('anchor', 'sustained', 'mix', 'cores', 'conc', 'pages') for d in camps.get(b, [])]
points = model.launch_points(sources)
bursts = sorted(d for d in RAW.glob('flat-nocap_burst-2026121[3-9]T*') if (d / 'COMPLETED').exists())
if bursts:
    points += model.burst_points(bursts[0])
export(pd.DataFrame(points), 'ceiling_points')
fits = {}
for source in ('launch', 'burst'):
    for family in ('read', 'mix k1 nt'):
        fits[(source, family)] = model.fit([p for p in points if p['source'] == source and p['family'] == family])
fit_frame = pd.DataFrame([dict(points=s, family=f, **r) for (s, f), r in fits.items()])
export(fit_frame, 'ceiling_fits')
table(fit_frame[['points', 'family', 'n', 'ghz_min', 'ghz_max', 'kappa', 'kappa_p05', 'kappa_p95', 'at_target_kappa',
                 'at_target_kappa_lo', 'at_target_kappa_hi', 'slope', 'intercept', 'at_target_ols',
                 'at_target_ols_lo', 'at_target_ols_hi']], 2)
figure(figures.bandwidth_vs_uncore(points, {'read': fits[('launch', 'read')],
                                            'Copy shape, NT': fits[('launch', 'mix k1 nt')]},
                                   gap.SNC4_COPY, gap.REFERENCES), 'bandwidth_vs_uncore')"""

GAP = """steps = gap.bridge(RAW)
gap_frame = pd.DataFrame(steps)
export(gap_frame, 'gap')
table(gap_frame, 2)
figure(figures.gap_waterfall(steps, gap.REFERENCES), 'gap_waterfall')"""


def cells() -> list:
    return [
        md("""# 09 — The HBM ceiling of one socket on node 14

**Question.** Can anything in our hands (software, placement, kernel, power and clock behaviour, OS state) move one
socket's HBM bandwidth meaningfully toward Intel's "up to 1 TB/s", and if not, what limits it? Node 14 (Xeon Max 9480,
Flat + Quadrant), 2026-12-13. Predictions were frozen before the data and are evaluated block by block in
[HBM_CEILING.md](../docs/HBM_CEILING.md); the verdict is in [HBM_CEILING_VERDICT.md](../docs/HBM_CEILING_VERDICT.md).

**Rules.** Raw data only through the fetch-and-scrub path; rejected launches stay rejected. *useful* GB/s = modelled
bytes over the time of the passes inside the steady window; *controller* GB/s = HBM CAS × 32 B + DDR CAS × 64 B of
socket 0 in the same window. Rankings use useful bytes; every 1 TB/s comparison below is in **controller** bytes,
which equal useful bytes within 1–2% for the memory-bound configurations here. A difference within 5% is "no
difference". Labels: *measured* (counters, timers), *derived* (arithmetic on measured values: κ, pJ/B, Δ),
*estimated* (anything beyond the measured range, here every value at a 2.5 GHz uncore)."""),
        code(SETUP),
        md("""## 1. Lever table

One row per configuration (median of 3 rotated launches): useful and controller GB/s, uncore and busy core clock,
package power, PCU power-clip share, pJ per byte (derived), and the change against the block reference (same day,
same launch length; constants against constants). Verdict: *moves* = useful GB/s more than 5% above the reference,
launch ranges apart, and controller GB/s also more than 5% up."""),
        code(LEVERS),
        code(LEVER_FIG),
        md("""## 2. Ceiling model: bandwidth against the uncore clock

Every clipped 56-core launch and every 11.6 ms burst interval sits on one proportional line per traffic shape:
controller GB/s ≈ κ × uncore GHz. The line is measured from 1.38 to 2.02 GHz; the value at the 2.5 GHz uncore
maximum is an **estimate** (proportional fit and least squares on launch points, proportional fit on burst
intervals). The least-squares prediction interval on burst intervals is too narrow (successive intervals are
correlated) and is not used."""),
        code(MODEL),
        md("""## 3. Gap decomposition

A bridge in controller GB/s from the measured 56-core read to the estimated unclipped SNC4 Copy. The SNC4 step is
measured on node 13 (the other node of this study, different OS power state) and lands on its measured value. The
last step is the estimate of section 2. Rows below the bridge give the uncore clock each configuration would need for
1,000 GB/s."""),
        code(GAP),
    ]


def execute(path: Path) -> None:
    from nbconvert.preprocessors import ExecutePreprocessor
    sys.path.insert(0, str(ROOT / "scripts"))
    from normalize_notebook import normalize_string

    notebook = nbformat.read(path, as_version=4)
    ExecutePreprocessor(timeout=900, kernel_name="python3").preprocess(notebook, {"metadata": {"path": str(ROOT)}})
    for i, cell in enumerate(notebook.cells):
        cell.id = f"cell-{i:03d}"
        cell.metadata.pop("execution", None)
        for j, output in enumerate(cell.get("outputs", [])):
            for mime, payload in output.get("data", {}).items():
                if isinstance(payload, str):
                    output["data"][mime] = normalize_string(payload, f"{i:03d}-{j:02d}")
    nbformat.validate(notebook)
    nbformat.write(notebook, path)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--execute", action="store_true", help="run the notebook after writing it")
    args = parser.parse_args(argv)
    notebook = new_notebook(cells=cells())
    notebook.metadata["kernelspec"] = {"display_name": "Python 3", "language": "python", "name": "python3"}
    path = ROOT / "notebooks" / f"{NAME}.ipynb"
    for i, cell in enumerate(notebook.cells):
        cell.id = f"cell-{i:03d}"
    nbformat.write(notebook, path)
    print("Wrote", path.relative_to(ROOT))
    if args.execute:
        execute(path)
        print("Executed", path.relative_to(ROOT))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
