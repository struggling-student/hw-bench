#!/usr/bin/env python3
"""Notebook 08, two memory modes: its reviewable source, and a renderer for synthetic records.

``python scripts/two_modes_notebook.py`` writes ``notebooks/08_two_modes.ipynb`` from the cells below; it reads
the campaigns listed in ``configs/two_modes.json`` (none yet: it then says so and stops there) and, with
``--execute``, runs it in place as ``scripts/execute_notebooks.py`` does.

``--synthetic DIR`` renders the same cells from the dry-run generator's synthetic records under DIR (every
campaign found there, by the mode of its topology) into a scratch directory (``--output``, default a new
temporary directory): the notebook, its figures and its tables. A synthetic render never goes inside the
repository, and the repository notebook refuses synthetic records.
"""

from __future__ import annotations

import argparse
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
NAME = "08_two_modes"


def _setup(params: dict | None) -> str:
    if params is None:
        where = """ROOT = next(p for p in [Path.cwd(), *Path.cwd().parents] if (p / 'src/hwbench').is_dir())
sys.path.insert(0, str(ROOT / 'src'))
from hwbench import two_modes_analysis as tm
DATA = ROOT / 'data/raw/two_modes'
MANIFEST = json.loads((ROOT / 'configs/two_modes.json').read_text())
OUT = ROOT
SYNTHETIC = False"""
    else:
        where = f"""ROOT = Path({str(ROOT)!r})
sys.path.insert(0, str(ROOT / 'src'))
from hwbench import two_modes_analysis as tm
DATA = Path({str(params['data'])!r})
MANIFEST = tm.discover_campaigns(DATA)
OUT = Path({str(params['output'])!r})
SYNTHETIC = True"""
    return f"""from pathlib import Path
import json
import sys
import pandas as pd
import plotly.io as pio
from IPython.display import Markdown, display
{where}
from hwbench.analysis import export_figure

pio.renderers.default = 'notebook+png'
TABLES = OUT / 'data/processed/two_modes'
LABEL = 'modelled (synthetic)' if SYNTHETIC else 'measured'


def say(text):
    display(Markdown(text))


def table(frame, digits=3):
    shown = frame.map(lambda v: json.dumps(v, default=str) if isinstance(v, (dict, list)) else v)
    display(shown.style.format(precision=digits, na_rep='—').set_uuid({NAME!r}).hide(axis='index'))


def figure(fig, slug):
    export_figure(fig, slug, {NAME!r}, root=OUT)


def export(frame, name):
    TABLES.mkdir(parents=True, exist_ok=True)
    frame.map(lambda v: json.dumps(v, default=str) if isinstance(v, (dict, list)) else v).to_csv(
        TABLES / f'{{name}}.csv', index=False, float_format='%.6g')


def ready(frame, what):
    if frame is None or frame.empty:
        say(f'*No accepted launches for {{what}} yet.*')
        return False
    return True


def envelope(frame, mode, digits=0):
    return [f"{{g:.{{digits}}f}} [{{lo:.{{digits}}f}}–{{hi:.{{digits}}f}}]" if pd.notna(g) else '—'
            for g, lo, hi in zip(frame[f'{{mode}}_gbs'], frame[f'{{mode}}_low'], frame[f'{{mode}}_high'])]


listed = sum(len(ids) for ids in MANIFEST['campaigns'].values())
runs, audit = tm.load_campaigns(ROOT, MANIFEST, raw=DATA)
if SYNTHETIC:
    assert audit.synthetic.all(), 'a synthetic render was given real records'
else:
    assert not audit.synthetic.any(), 'configs/two_modes.json lists synthetic records'
tables = tm.build_tables(runs)
predictions = tm.evaluate_predictions(tables)
if SYNTHETIC:
    say('**SYNTHETIC RECORDS.** Every number below was invented by the dry-run generator to exercise this notebook; '
        'none is a measurement, whatever its label says. Rendered outside the repository.')
if not listed:
    say('**No campaigns listed yet.** `configs/two_modes.json` lists no Quadrant or SNC4 campaign, so there is nothing '
        'to analyse. List the fetched block campaigns there, by mode, and rebuild this notebook.')
else:
    for name, frame in dict(launches=runs, acceptance=audit, predictions=predictions,
                            labels=tm.label_table(*tables.values(), synthetic=SYNTHETIC),
                            **tables).items():
        export(frame, name)
    say(f"**Campaigns:** {{', '.join(f'{{tm.MODE_NAMES[m]}} {{len(ids)}}' for m, ids in MANIFEST['campaigns'].items())}}; "
        f"{{int(audit.accepted.sum())}} accepted and {{int((~audit.accepted).sum())}} rejected or missing records "
        "(none dropped, none rerun).")
    table(audit.groupby(['mode', 'campaign', 'accepted', 'reason'], dropna=False).size().reset_index(name='records'))
    rejected = audit[~audit.accepted]
    if len(rejected):
        table(rejected[['mode', 'campaign', 'record', 'reason']])"""


def cells(params: dict | None = None) -> list:
    from nbformat.v4 import new_code_cell as code
    from nbformat.v4 import new_markdown_cell as md

    return [
        md("""# 08 — Two memory modes: Quadrant and SNC4 under one protocol

**Question.** Does the clustering mode change what one socket of the Xeon Max 9480 delivers from HBM, and where the 350 W package limit puts the best operating point? The same launch list, written in roles ("the local HBM of this domain"), ran on a Flat/Quadrant node and a Flat/SNC4 node. Under SNC4 a domain is a NUMA domain of 14 cores with its own HBM and DDR nodes; under Quadrant it is the block of the same 14 CPUs on the socket's nodes. Cases have the same name on both nodes and are compared by name. The questions and the predictions frozen before any data are in [TWO_MODES.md](../docs/TWO_MODES.md).

**Rules.** Each record is summarised again from its raw windows: matched steady windows (≥ 95% overlap), checksums over the visited bytes, every page on an allowed node. A configuration's rate is the median of its launch medians with the full [min–max] envelope over every window of every launch; only configurations with three accepted launches rank or decide a prediction. Rejected records stay in the audit with their reason; nothing is dropped, selected or rerun. Useful bytes rank; controller (CAS) bytes are a diagnostic. A difference within the 5% day-to-day level is "no difference". Every column is labelled measured or derived (table at the end); predicted ranges are estimated."""),
        code(_setup(params)),
        md("""## 1. Core table: the power operating point (Q3)

Every Q3 operating point in both modes, side by side: useful GB/s (measured), package W of the streaming socket (measured, RAPL), PCU power-clipping fraction (measured), uncore GHz (measured), core busy MHz (measured, turbostat), controller GB/s per uncore GHz (derived) and pJ per useful byte (derived: the streaming socket's package energy over useful bytes). The ratio is SNC4 over Quadrant. SNC4 k cores on d domains run the same CPU ids as the Quadrant point of the same name; "packed" points use cores 0..n−1 of the socket."""),
        code("""core = tables['core']
if ready(core, 'Q3'):
    view = core[['name', 'kind', 'tier', 'layout', 'domains_active', 'cores_per_domain', 'total_cores']].copy()
    view['Quadrant GB/s'] = envelope(core, 'quadrant')
    view['SNC4 GB/s'] = envelope(core, 'snc4')
    view = view.assign(ratio=core.ratio_gbs, verdict=core.gbs_verdict,
                       launches=[f'{q or 0:.0f} / {s or 0:.0f}' for q, s in zip(core.quadrant_launches, core.snc4_launches)])
    table(view)
    power = core[['name'] + [f'{m}_{x}' for x in ('pkg_w', 'pcu_clip', 'uncore_ghz', 'bzy_mhz', 'ctrl_per_ghz', 'pj_per_useful_byte')
                             for m in ('quadrant', 'snc4')] + ['ratio_uncore_ghz', 'ratio_pj_per_useful_byte', 'pj_per_useful_byte_verdict']]
    table(power, 2)
"""),
        md("""Ranks within each mode, kind and memory tier: by useful GB/s and, separately, by pJ per useful byte. "Tied" means within 5% of the best, i.e. no difference from it. A point that repeats another launch exactly (`same_as`) does not rank twice."""),
        code("""rank = tables['rank_q3']
if ready(rank, 'the Q3 ranking'):
    table(rank)
    for (mode, kind, tier), part in rank.groupby(['mode', 'kind', 'tier']):
        fast, cheap = part.loc[part.gbs.idxmax()], part.dropna(subset=['pj_per_useful_byte'])
        text = f"**{tm.MODE_NAMES[mode]}, {kind} {tier.upper()}:** highest GB/s `{fast['name']}` {fast.gbs:.0f} [{fast.low:.0f}–{fast.high:.0f}] GB/s"
        if len(cheap):
            cheap = cheap.loc[cheap.pj_per_useful_byte.idxmin()]
            text += f"; lowest pJ/B `{cheap['name']}` {cheap.pj_per_useful_byte:.0f} pJ per useful byte"
        say(text + f"; {int(part.tied_gbs.sum())} point(s) within 5% of the best rate.")
cases = tables['cases']
if len(cases) and (cases.question.eq('Q3') & cases.kind.eq('read')).any():
    figure(tm.q3_figure(cases, LABEL), 'q3_operating_points')
"""),
        md("""## 2. Ceilings per domain and per socket (Q1)

Read, Triad and Copy from local HBM and local DDR: 1–14 cores on the first domain (SNC4) or the first 14-CPU block (Quadrant, the socket's node), and 56 cores as four domains or blocks of 14."""),
        code("""q1 = tables['q1']
if ready(q1, 'Q1'):
    view = q1[['name', 'kind', 'tier', 'domains_active', 'total_cores']].copy()
    view['Quadrant GB/s'] = envelope(q1, 'quadrant')
    view['SNC4 GB/s'] = envelope(q1, 'snc4')
    table(view.assign(quadrant_per_core=q1.quadrant_gbs_per_core, snc4_per_core=q1.snc4_gbs_per_core,
                      ratio=q1.ratio_gbs, verdict=q1.gbs_verdict))
    figure(tm.q1_figure(cases, LABEL), 'q1_ceilings')
"""),
        md("""## 3. Domains streaming at once (Q2)

1–4 domains of socket 0, 14 cores each, each on its local HBM (Quadrant: the same CPU sets on the socket's node). The per-domain rate is set against one domain alone, the socket rate against Quadrant's 56-core socket of the same kind. The 1- and 4-domain points are the Q1 launches."""),
        code("""q2 = tables['q2']
if ready(q2, 'Q2'):
    table(q2)
    figure(tm.q2_figure(q2, LABEL), 'q2_domains')
"""),
        md("""## 4. Locality (Q4)

One domain's 14 cores reading its local HBM, another tile's HBM (SNC4 only; not run under Quadrant), the other socket's HBM, and the socket's HBM nodes page-interleaved with THP on and off; 56 cores with per-domain first touch against one process interleaved over the socket's HBM. Under Quadrant the socket's HBM is one node, so "interleaved" is the hardware interleave and first touch lands on the same node; both run as named. Ratios: 14-core cases to local, 56-core cases to first touch."""),
        code("""q4 = tables['q4']
if ready(q4, 'Q4'):
    table(q4)
    if len(tables['q4_thp']):
        table(tables['q4_thp'])
    modes = tables['q4_modes']
    table(modes[['name', 'quadrant_name', 'quadrant_gbs', 'snc4_gbs', 'ratio_gbs', 'gbs_verdict']])
    figure(tm.q4_figure(q4, LABEL), 'q4_locality')
"""),
        md("""## 5. Two sockets (Q5)

All eight domains (both sockets) at once against each socket alone; socket 0 alone is the Q1 56-core launch."""),
        code("""q5 = tables['q5']
if ready(q5, 'Q5'):
    table(q5)
"""),
        md("""## 6. Latency (Q6)

Dependent-load chase on the first core of the domain to local, cross-tile (SNC4) and cross-socket HBM and DDR, idle and with 4 or 13 streaming neighbours on the next cores of the domain reading the chase's target node. `delta_ns` is the difference to local at the same load, `ratio_to_idle` the ratio to the same target idle."""),
        code("""q6 = tables['q6']
if ready(q6, 'Q6'):
    table(q6, 1)
    figure(tm.q6_figure(q6, LABEL), 'q6_latency')
"""),
        md("""## 7. Data pattern (Q7)

Constants and zeros in three control cells against the same cell with random data, the default everywhere else. `random_over_pattern` below 1 means random data delivers less."""),
        code("""q7 = tables['q7']
if ready(q7, 'Q7'):
    table(q7)
"""),
        md("""## 8. Uncore box mapping (Q8)

One domain at a time streams its local HBM, then its local DDR, with per-box controller counters (32 HBM boxes and the DDR controllers of the socket). The top group is the 8 HBM boxes (2 DDR controllers) with the most traffic; no box-to-domain map is assumed. Under Quadrant every block's traffic should spread over all boxes (control)."""),
        code("""q8 = tables['q8']
cases = tables['cases']
if q8.empty and len(cases) and cases.question.eq('Q8').any():
    say('*The Q8 launches carry no per-box controller counts (`hbm_rd_bNN` / `ddr_rd_iNN` columns of the perf session); '
        'the box mapping cannot be read from them.*')
elif ready(q8, 'Q8'):
    table(q8)
    figure(tm.q8_figure(tables['q8_shares'], LABEL), 'q8_boxes')
"""),
        md("""## 9. Hybrid placement (Q9, optional)

h of one domain's 14 cores on local HBM and the rest on local DDR."""),
        code("""q9 = tables['q9']
if ready(q9, 'Q9'):
    table(q9[['name', 'hbm_cores', 'ddr_cores', 'quadrant_gbs', 'snc4_gbs', 'ratio_gbs', 'gbs_verdict']])
"""),
        md("""## 9b. Block-to-block drift

The same 56-core HBM read on socket 0 opens every block. A block whose anchor sits more than 5% from its mode's median anchor is flagged: its comparisons with other blocks carry that drift, and nothing is dropped or rerun."""),
        code("""drift = tables['drift']
if ready(drift, 'drift anchor'):
    table(drift)
"""),
        md("""## 10. The frozen predictions

Each prediction of [TWO_MODES.md](../docs/TWO_MODES.md) §3 against the tables above. The verdict answers the statement from medians of launch medians, with the 5% threshold where the statement is about a difference: yes, no, or inconclusive (a case it needs is missing or has fewer than three accepted launches, or a difference lies between zero and the threshold). `in_range` says whether the estimated range held. A "no" is a valid answer."""),
        code("""table(predictions)
if listed:
    say('**Verdicts:** ' + ', '.join(f'{v} {n}' for v, n in predictions.verdict.value_counts().items()) + '.')
"""),
        md("""## 11. Labels

Every column of the tables above, measured or derived. Rates, power, clocks and latencies are measured; ratios, controller GB/s per uncore GHz and pJ per useful byte are derived; the predicted ranges are estimated. In a synthetic render every would-be measurement is modelled."""),
        code("""table(tm.label_table(*tables.values(), synthetic=SYNTHETIC))"""),
    ]


def build(path: Path, params: dict | None = None) -> Path:
    import nbformat
    from nbformat.v4 import new_notebook

    notebook = new_notebook(cells=cells(params))
    notebook.metadata["kernelspec"] = {"display_name": "Python 3", "language": "python", "name": "python3"}
    path.parent.mkdir(parents=True, exist_ok=True)
    nbformat.write(notebook, path)
    return path


def execute(path: Path, cwd: Path) -> None:
    """Run the notebook in a fresh kernel and normalise its output ids (as scripts/execute_notebooks.py)."""

    import nbformat
    from nbconvert.preprocessors import ExecutePreprocessor

    sys.path.insert(0, str(ROOT / "scripts"))
    from normalize_notebook import normalize_string

    notebook = nbformat.read(path, as_version=4)
    ExecutePreprocessor(timeout=600, kernel_name="python3").preprocess(notebook, {"metadata": {"path": str(cwd)}})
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
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--synthetic", type=Path, metavar="DIR", help="render the synthetic campaigns under DIR")
    parser.add_argument("--output", type=Path, help="scratch directory of a synthetic render (default: a new temporary one)")
    parser.add_argument("--execute", action="store_true", help="run the notebook after writing it")
    args = parser.parse_args(argv)
    if args.synthetic is None:
        if args.output is not None:
            parser.error("--output is for --synthetic renders; the notebook itself goes to notebooks/")
        path = build(ROOT / "notebooks" / f"{NAME}.ipynb")
        if args.execute:
            execute(path, ROOT)
        print("Wrote", path.relative_to(ROOT))
        return 0
    output = (args.output or Path(tempfile.mkdtemp(prefix="two-modes-08-"))).resolve()
    if output == ROOT or ROOT in output.parents:
        parser.error(f"synthetic renders never go inside the repository ({output}); choose a scratch --output")
    data = args.synthetic.resolve()
    if not data.is_dir():
        parser.error(f"{data} is not a directory")
    path = build(output / f"{NAME}.ipynb", dict(data=data, output=output))
    if args.execute:
        execute(path, output)
    print("Wrote", path)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
