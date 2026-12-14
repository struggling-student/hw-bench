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
import figures, floor, gap, levers, model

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
estimates = {family: model.estimate(points, family) for family in ('read', 'mix k1 nt')}
export(pd.DataFrame([dict(family=f, form=k, at_2_5_ghz=v) for f, e in estimates.items() for k, v in e['forms'].items()]),
       'ceiling_model_range')
for family, e in estimates.items():
    say(f"**{family}, model range at 2.5 GHz:** {e['lo']:.0f}–{e['hi']:.0f} controller GB/s (" +
        '; '.join(f'{k} {v:.0f}' for k, v in e['forms'].items()) + ')')
figure(figures.bandwidth_vs_uncore(points, {'read': dict(fits[('launch', 'read')], est_lo=estimates['read']['lo'],
                                                         est_hi=estimates['read']['hi']),
                                            'Copy shape, NT': dict(fits[('launch', 'mix k1 nt')],
                                                                   est_lo=estimates['mix k1 nt']['lo'],
                                                                   est_hi=estimates['mix k1 nt']['hi'])},
                                   gap.SNC4_COPY, gap.REFERENCES), 'bandwidth_vs_uncore')"""

GAP = """steps = gap.bridge(RAW)
gap_frame = pd.DataFrame(steps)
export(gap_frame, 'gap')
table(gap_frame, 2)
order_frame = pd.DataFrame(gap.orderings(gap.states(RAW)))
export(order_frame, 'gap_orderings')
table(order_frame, 3)
figure(figures.gap_waterfall(steps, gap.REFERENCES), 'gap_waterfall')"""


FLOOR = """floor_rows = floor.table(RAW, points)
floor_frame = pd.DataFrame(floor_rows, columns=floor.COLUMNS)
export(floor_frame, 'floor')
view = floor_frame[['config', 'role', 'n', 'useful_gbs', 'ref_useful_gbs', 'd_useful', 'd_ctrl', 'uncore_ghz_s0',
                    'ref_uncore_ghz_s0', 'bzy_mhz_s0', 'ref_bzy_mhz_s0', 'pkg_w', 'clip_s0', 'kappa', 'ref_kappa',
                    'model_lo', 'model_hi', 'model_vs_ctrl', 'verdict']].copy()
for c in ('d_useful', 'd_ctrl', 'clip_s0'):
    view[c] = 100 * view[c]
table(view.rename(columns={'useful_gbs': 'useful GB/s', 'ref_useful_gbs': '13 Dec', 'd_useful': 'Δ useful %',
                           'd_ctrl': 'Δ ctrl %', 'uncore_ghz_s0': 'uncore GHz', 'ref_uncore_ghz_s0': '13 Dec GHz',
                           'bzy_mhz_s0': 'core MHz', 'ref_bzy_mhz_s0': '13 Dec MHz', 'pkg_w': 'pkg W',
                           'clip_s0': 'clip %', 'kappa': 'κ', 'ref_kappa': '13 Dec κ'}), 2)
stability = pd.DataFrame(floor.sustained_stability(RAW))
export(stability, 'floor_sustained')
table(stability, 3)
held = floor_frame[(floor_frame.role == 'floor') & (floor_frame.uncore_ghz_s0 >= 0.985 * floor.FLOOR_GHZ)]
say(f"**Floor configurations whose steady uncore clock reached {floor.FLOOR_GHZ:.1f} GHz:** "
    + (', '.join(held.config) or 'none'))
floor_points = model.launch_points(floor.floor_campaigns(RAW))
figure(figures.bandwidth_vs_uncore(points, {'read': dict(fits[('launch', 'read')], est_lo=estimates['read']['lo'],
                                                         est_hi=estimates['read']['hi']),
                                            'Copy shape, NT': dict(fits[('launch', 'mix k1 nt')],
                                                                   est_lo=estimates['mix k1 nt']['lo'],
                                                                   est_hi=estimates['mix k1 nt']['hi'])},
                                   None, gap.REFERENCES, floor=floor_points), 'bandwidth_vs_uncore_floor')"""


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
which equal useful bytes within 3% for the 56-core memory-bound read and Copy configurations here. A difference within 5% is "no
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

At 56 cores, controller GB/s per uncore GHz (κ) is nearly constant for one traffic shape: every 350 W launch lies
within 5% of its family's median κ, and 90% (read) / 96% (Copy) of the burst intervals lie within 5% of theirs. It is
not one constant: burst κ is 4–5% below launch κ, κ rises 2–5% when the cores slow at the same uncore clock, and the
burst least-squares lines (the only point sets spanning more than 0.3 GHz) are flatter than proportional. Measured
range: 1.38–2.02 GHz. The value at the 2.5 GHz uncore maximum is an **estimate**, given as the *model range*: the
lowest and highest of the model forms (κ of the launches, κ of the burst intervals, burst least squares per data
pattern). It is a spread between models, not a confidence interval; the 5–95% κ columns describe the dispersion of
points. Least squares on the launches is not fitted: within one data pattern they span 0.07–0.16 GHz."""),
        code(MODEL),
        md("""## 3. Gap decomposition

A bridge in controller GB/s from the measured 56-core read to the estimated unclipped SNC4 Copy: one ordering of
three interacting steps (the second table gives each step's factor in all six orders). Read and Copy come from the
same block. The SNC4 step is measured on node 13 and is **confounded** (363 W, slower cores, EPB 6, ordinary stores);
up to 5% of it may be the core clock, which widens the low end of the SNC4 rows. The last step is the model range of
section 2. Rows below the bridge give each configuration at 2.5 GHz and the uncore clock it would need for 1,000 GB/s
(low: proportional; high: lowest model form). The concurrency row is a separate, derived check for reads."""),
        code(GAP),
        md("""## 4. Phase 3: the 2.0 GHz uncore minimum (14 Dec)

The administrators set both packages' uncore minimum to 2.0 GHz (`min_freq_khz`); PL1 is unchanged. The `floor`
block reran the 13 Dec reference launches unchanged (predictions: `HBM_CEILING.md` §1c). Each row pairs a
configuration with the same configuration on 13 Dec (anchors: both pooled). *Controls* are the two configurations
whose uncore already ran at or above 2.0 GHz on 13 Dec; they measure day drift. *Model* is the 13 Dec model range
evaluated at the launch's own measured uncore clock (estimated), with the controller GB/s inside it or its distance
outside. The 120 s sustained read gives the early (seconds 2–22) and late (last 20 s) medians. In the figure the
floor launches are drawn over the 13 Dec model, which they did not enter."""),
        code(FLOOR),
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
