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

#: The colours of notebook 08 and of the slide deck (import them from here: ``from two_modes_notebook import
#: PALETTE``). SNC4 measured values are solid lines and filled marks in the colour of their memory tier; a
#: Quadrant reference value is a grey hollow marker or a grey dashed line; a predicted range (estimated) is a
#: light grey band.
HBM_COLOR = "#822433"  # Sapienza maroon
DDR_COLOR = "#2F6F9F"  # steel blue
HYBRID_COLOR = "#C89B14"  # ochre: HBM + DDR
QUADRANT_COLOR = "#7F7F7F"  # Quadrant reference: dashed line or hollow marker
RANGE_COLOR = "#D9D9D9"  # predicted range band
PALETTE = {"hbm": HBM_COLOR, "ddr": DDR_COLOR, "hybrid": HYBRID_COLOR, "quadrant": QUADRANT_COLOR,
           "range": RANGE_COLOR}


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
sys.path.insert(0, str(ROOT / 'scripts'))
from two_modes_notebook import PALETTE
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
        say(f'*No data yet for {{what}}: its block is not fetched or not listed in `configs/two_modes.json`.*')
        return False
    return True


listed = sum(len(ids) for ids in MANIFEST['campaigns'].values())
runs, audit = tm.load_campaigns(ROOT, MANIFEST, raw=DATA)
checks = tm.check_campaigns(DATA, MANIFEST)
if any(checks['campaigns'].values()):
    check_runs, check_audit = tm.load_campaigns(ROOT, checks, raw=DATA)
else:
    check_runs, check_audit = None, audit.iloc[:0]
audit_all = pd.concat([check_audit, audit], ignore_index=True)
if SYNTHETIC:
    assert audit_all.synthetic.all(), 'a synthetic render was given real records'
else:
    assert not audit_all.synthetic.any(), 'configs/two_modes.json lists synthetic records'
reference = tm.load_reference(ROOT)
quadrant_states = tm.load_node_states(ROOT)
tables = tm.build_snc4_tables(runs, reference, check_runs, counters=tm.counter_references(ROOT),
                              quadrant_pairs=tm.quadrant_triad_read(ROOT),
                              quadrant_sockets=tm.quadrant_socket_counters(ROOT))
tables['audit_blocks'] = tm.audit_by_block(audit_all)
tables['node_state'] = tm.node_state_table(DATA, [c for ids in (MANIFEST['campaigns'].get('snc4') or [],
                                                                  checks['campaigns'].get('snc4') or []) for c in ids])
predictions = tm.evaluate_campaign_predictions(tables)
if SYNTHETIC:
    say('**SYNTHETIC RECORDS.** Every SNC4 number below was invented by the dry-run generator to exercise this notebook; '
        'none is a measurement, whatever its label says. Rendered outside the repository.')
if not listed:
    say('**No campaigns listed yet.** `configs/two_modes.json` lists no Quadrant or SNC4 campaign, so there is nothing '
        'to analyse. List the fetched block campaigns there, by mode, and rebuild this notebook.')
SECTION_TABLES = ['cases', 'comparison', 'drift', 'audit_blocks', 'node_state', 'snc4_q1', 'snc4_q2', 'snc4_q3', 'rank_q3',
                  'snc4_q4', 'q4_thp', 'snc4_q5', 'snc4_q6', 'snc4_q7', 'snc4_q8', 'q8_shares', 'q9', 'q1b', 'q4b',
                  'q4b_all', 'q6b', 'q9b', 'q10', 'q11', 'decomposition', 'node_confound', 'triad_read', 'limitations',
                  'ctrl_useful', 'q1c', 'q1c_context', 'q1d', 'q1e', 'q12', 'q4b_classes', 'q9_members', 'socket_spread',
                  'needed_counts']
if listed:
    for name, frame in dict(launches=runs, acceptance=audit_all, predictions=predictions,
                            labels=tm.label_table(*tables.values(), predictions, synthetic=SYNTHETIC),
                            **{{k: tables[k] for k in SECTION_TABLES}}).items():
        export(frame, name)
    say(f"**Campaigns:** {{', '.join(f'{{tm.MODE_NAMES[m]}} {{len(ids)}}' for m, ids in MANIFEST['campaigns'].items())}} "
        f"listed, plus {{sum(len(v) for v in checks['campaigns'].values())}} check-block campaign(s) found on disk (audit "
        f"and drift only); {{int(audit_all.accepted.sum())}} accepted and {{int((~audit_all.accepted).sum())}} rejected or "
        "missing records (none dropped, none rerun). Tables behind every figure: `data/processed/two_modes/`.")"""


def cells(params: dict | None = None) -> list:
    from nbformat.v4 import new_code_cell as code
    from nbformat.v4 import new_markdown_cell as md

    return [
        md("""# 08 — Two memory modes: SNC4 measured, Quadrant from the reference

**Question.** Does the clustering mode change what one socket of the Xeon Max 9480 delivers from HBM, and where the 350 W package limit puts the best operating point? The questions and the predictions frozen before any data are in [TWO_MODES.md](../docs/TWO_MODES.md) (§3: Q1–Q9, P1a–P8; §3.1: the gap questions Q1b, Q4b, Q6b, Q9b, Q10, Q11 and G1–G15; §3.2: the Q1c diagnostic, G16 and G17).

**What ran.** Only the SNC4 side ran the protocol (node hbm13, Flat/SNC4, 13 December 2026; [SNC4_CAMPAIGN_LOG.md](../docs/SNC4_CAMPAIGN_LOG.md), deviation D1). The Quadrant side of every comparison is a historical campaign of the Quadrant node hbm14 (October–December 2026) chosen per case in [`analysis/two_modes/quadrant_reference.csv`](../analysis/two_modes/QUADRANT_REFERENCE.md): match quality *close* or *none*, never *exact*. Smoke blocks (`smoke`, `gsmoke`) never enter a result table; they enter the audit and the drift anchor.

**Rules.** Each record is summarised again from its raw windows (matched steady windows, checksums, every page on an allowed node). A configuration's rate is the median of its launch medians with the full [min–max] envelope; only configurations with three accepted launches rank or decide a prediction. Rejected records stay in the audit with their reason; nothing is dropped, selected or rerun. Useful GB/s and controller (CAS) GB/s are different metrics: controller bytes never replace useful bytes in a ranking. pJ per useful byte is given for the package of the active socket and, separately, for both packages; a case whose CPUs and memory are on different sockets (cross-socket reads and latencies) counts both packages in either column and says so in `energy_scope` ("both packages: CPU socket 0, memory socket 1"). Within SNC4 a difference within 5% is "no difference". **Across modes a difference is real only if it exceeds 5% and every quantified confound listed next to it** (node, date and node state, launch method, data pattern, window, CPU layout); otherwise the verdict is "can't separate mode from node". The chip-to-chip difference between hbm13 and hbm14 is listed with every comparison and never quantified: no hw-bench Quadrant data exist on hbm13.

**Labels.** Every number is measured, derived or estimated (column labels at the end; the prediction table labels its values). **Colours** (shared with the slide deck, `scripts/two_modes_notebook.py`): HBM maroon, DDR steel blue, HBM + DDR ochre; SNC4 measured values solid and filled; Quadrant reference values grey, hollow or dashed; predicted ranges (estimated) light grey bands."""),
        code(_setup(params)),
        md("""## 1. Node state

The node-state readback at the start of each SNC4 block (measured: idle package W and the uncore clock at rest from the start snapshot's perf counters), then the Quadrant node's state for every campaign the reference cites. hbm13 now has a cpufreq driver, about 139 W idle per package and the uncore at 0.8 GHz at rest: like the Quadrant node in October/November, not in December (no driver, 167–171 W idle). A December Quadrant reference therefore carries a node-state confound."""),
        code("""state = tables['node_state']
if ready(state, 'the SNC4 node state'):
    table(state)
if len(quadrant_states):
    table(quadrant_states[['campaign', 'date', 'launch_method', 'cpufreq_driver_governor', 'idle_pkg_w_s0_s1',
                           'uncore_ghz_at_rest', 'pl1_pl2', 'cells_used']])
if len(tables['limitations']):
    say('**Limitation (measured, both modes):** the package power read while clipped is above PL1; it changes no verdict.')
    table(tables['limitations'])
"""),
        md("""### 1b. Quadrant runs still needed

Counts of distinct SNC4 case names (derived from the comparison and `analysis/two_modes/quadrant_reference.csv`; exported as `needed_counts.csv`): the cases with no Quadrant reference (alias rows left out), the cross-tile cases among them, the gap-block cases (gtile, gplace, ghybrid) the reference file does not list, and the cases whose reference has fewer than 3 launches, so it decides nothing."""),
        code("""needed = tables['needed_counts']
if ready(needed, 'the needed-run counts'):
    table(needed)
"""),
        md("""## 2. Data audit and drift

Accepted, rejected and not-run records per block (check blocks included), then the drift anchor — the 56-core HBM read on socket 0 that opens every block — against the median anchor (the 5% check) and against the block before it."""),
        code("""table(tables['audit_blocks'])
rejected = audit_all[~audit_all.accepted]
if len(rejected):
    table(rejected[['mode', 'campaign', 'record', 'reason']])
drift = tables['drift']
if ready(drift, 'the drift anchor'):
    table(drift)
    flagged = drift[drift.drift]
    say(f"**Drift:** anchors {drift.gbs.min():.0f}–{drift.gbs.max():.0f} GB/s (measured) over {len(drift)} campaigns; "
        f"largest deviation from the median {(drift.ratio - 1).abs().max():.1%} (derived); "
        + ('blocks beyond 5%: ' + ', '.join(flagged.campaign) if len(flagged) else 'no block beyond 5%.'))
    anchor_ref = tables['comparison'].query("question == 'anchor'").quadrant_value.dropna()
    figure(tm.drift_figure(drift, PALETTE, float(anchor_ref.iloc[0]) if len(anchor_ref) else None, LABEL), 'drift_anchor')
"""),
        md("""## 3. Ceilings per domain and per socket (Q1)

Read, Triad and Copy from local HBM and local DDR, 1–14 cores on s0d0 and 56 cores as four domains, each with its Quadrant reference (same CPU ids on the socket's node) where one exists."""),
        code("""q1 = tables['snc4_q1']
if ready(q1, 'Q1 (block q1)'):
    table(q1)
    figure(tm.q1_snc4_figure(q1, PALETTE, LABEL), 'q1_ceilings')
"""),
        md("""### 3b. The one-domain DDR read step (Q1c, labelled diagnostic)

q1 measured the one-domain DDR read at k = 1, 2, 4, 7, 10 and 14 cores; four cores barely beat two. `ghybrid` adds k = 3, 5, 6 and k = 4 with THP off (G16 and G17, §3.2, frozen before it ran). Per core the rate is derived; `lines_per_core` (estimated) is the concurrency of one core by Little's law at k ≤ 2, with the measured SNC4 idle local DDR latency (`idle_ns`, q6 `q6_latency_local_ddr_n00`, about 104 ns; `idle_basis` names the source). §3.2's 116 ns, and its "about 34 lines", were Quadrant's idle DDR latency. `effective_latency_ns` (derived from that estimate) is the latency each core would see if it kept the same number of lines in flight at every k; that is an assumption, not a measurement, so a step in it is only the step in the rate restated. At k = 1 and 2 it averages the idle latency by construction, because `lines_per_core` is calibrated there (`note`)."""),
        code("""q1c = tables['q1c']
if ready(q1c[q1c.status.ne('no data yet')], 'Q1c (blocks q1 and ghybrid)'):
    table(q1c)
    say('Cases not measured yet: ' + (', '.join(f"`{n}`" for n in q1c[q1c.status.eq('no data yet')].name) or 'none') + '.')
    check = tm.q1c_little_check(tables['cases'], q1c)
    if check:
        say(f"**The constant-lines assumption against a measured loaded latency:** in q6 `{tm.Q1C_LOADED_CASE}` "
            f"{check['readers']} readers read {check['gbs']:.1f} GB/s ({check['gbs_per_core']:.1f} per core) while the "
            f"chaser beside them measures {check['latency_ns']:.0f} ns (measured). At {check['lines_per_core']:.1f} "
            f"lines per core the assumption gives {check['little_latency_ns']:.0f} ns at that per-core rate, or "
            f"{check['little_gbs_per_core']:.1f} GB/s per core at {check['latency_ns']:.0f} ns (estimated): the "
            "measured point does not fit it, so `effective_latency_ns` is not a latency the cores see.")
"""),
        md("""### 3c. Four DDR readers on one domain, wherever they ran

Every SNC4 measurement of 4 cores reading DDR on one domain (useful GB/s of that member, measured): its CPUs, the memory it reads, and the other active cores on the same domain in that case (`other_active`). The q1 and q3b readers on CPUs 0–3 (alone on the domain) read about 39.7–39.8 GB/s, at k = 4 in the step. The q9 and ghybrid h10 DDR members on CPUs 10–13 run beside 10 HBM readers on the same domain. The q6 neighbour set (4 readers on CPUs 1–4 plus a dependent-load chaser on CPU 0) reads 56.1 GB/s from its own DDR, and 51.8 from the tile neighbour's: the step is not a function of the reader count alone. Section 3d separates the CPU set from the chaser."""),
        code("""q1c_context = tables['q1c_context']
if ready(q1c_context, 'the 4-reader DDR context (blocks q1, q3b, q6, q9, ghybrid)'):
    table(q1c_context)
"""),
        md("""### 3d. What lifts four DDR readers (Q1d, labelled diagnostic, block `gddr`)

`gddr` (2026-12-14, G18–G21 frozen in §3.3 before it ran) keeps 4 readers on s0d0's local DDR and changes one thing at a time: the CPUs they run on (0–3, 1–4, 10–13, alone), a dependent-load chase beside them (on CPU 0 or 4, reading the same DDR), the chase's memory (HBM), and its domain (CPU 14, reading s0d1's DDR). It repeats q1's case and q6's case as same-day controls (`earlier`, `earlier_gbs`, `ratio_earlier`). `gbs` is the readers' useful rate (measured); `ratio_control` is against the in-block 0–3 control and `ratio_alone` against the same CPUs without a chase (derived); `chase_ns` is the chase's loaded latency; `ctrl_gbs`, `uncore_ghz` and `pkg_w` are socket 0's (measured).

**Result.** The CPU set decides, the chase does not. Four readers alone on CPUs 1–4 read 1.43 × what they read on CPUs 0–3, as much as q6's set with the chase. Readers on CPUs 10–13 read the same as on 0–3. A chase changes nothing: on CPU 4 beside readers on 0–3, on HBM, or in the next domain, each is within 0.5% of the same readers without it. Both controls repeat their earlier values within 0.4%. The uncore clock (2.49–2.50 GHz) and the controller rate (matching the useful rate) are as in every other launch. Section 3e maps which sets are capped. So the one-domain DDR rate at 4 cores is a property of the CPU set (not of the reader count alone), and DDR results at partial core counts hold for the CPU ids they name (the Quadrant spread layouts use the same ids)."""),
        code("""q1d = tables['q1d']
if ready(q1d, 'Q1d (block gddr)'):
    table(q1d)
"""),
        md("""### 3e. Which CPU sets reach the DDR cap (Q1e, labelled sweep, block `gsweep`)

`gsweep` (2026-12-14, G22–G25 frozen in §3.4 before it ran) reads s0d0's local DDR with each CPU alone, every 3 and every 4 consecutive CPUs, and three strided 4-CPU sets, and reads the first four and the shifted four of s0d1 and s1d0. `gbs` is the readers' useful rate (measured), `per_core` derived; `set_class` puts 3- and 4-reader sets at or below 42 GB/s as capped and at or above 52 as open (the frozen thresholds). Five cases repeat earlier launches (`earlier`). `group_counts` (derived) says how the set's CPUs fall into the groups below.

**Result.** One reader reads 19.0–19.8 GB/s on every CPU (G22 held). Three consecutive readers read either 39.7 GB/s or 53.3–53.7, nothing between. Exactly one split of the domain's 14 CPUs into runs of consecutive CPUs makes "capped" mean "all three in one run" (`sweep_groups`, every split tried): {0–3}, {4–6}, {7–9}, {10–13}. The grouping is derived after the data. The 4-reader and strided sets were not used to find it, and all of them fit it: 4 readers in one group read 39.7, 3 in one group and 1 in another 53.4–56.6, at most 2 in any group 64.0–64.2. The same holds on s0d1 and s1d0 (first four 39.5–39.7, shifted four 56.2–56.6; G24 held). It also accounts for every earlier one-domain DDR number: q1's k = 3–7 on CPUs 0 … k − 1 (the first group fills at k = 3, and each later core adds to the next group), q6's 56.1 on CPUs 1–4, q9's 39.1 on CPUs 10–13. HBM readers do not show it. What the groups share is not measured; the records hold no mesh positions."""),
        code("""q1e = tables['q1e']
if ready(q1e, 'Q1e (block gsweep)'):
    table(q1e)
    groups = tm.sweep_groups(q1e)
    say('Groups of consecutive CPUs (s0d0, derived): ' + (', '.join('{' + f"{g[0]}–{g[-1]}" + '}' for g in groups)
        if groups else 'no single split fits'))
"""),
        md("""### 3f. The reference cells no earlier block measured (Q12, block `gfill`)

`gfill` (2026-12-21, G26–G34 frozen in §3.5 before it ran, over SSH on the drained node) fills the SNC4 cells of the Quadrant/SNC4 reference tables that had no measurement, each in the configuration of its Quadrant counterpart. `value` is the median of 3 launches (measured): ns per load for the two loaded chases, whose readers' useful rate is `stream_gbs`; useful GB/s for the reads, split by tier in `hbm_gbs` and `ddr_gbs`. `ratio_anchor` is against the block's own 56-core HBM read; `ratio_quadrant` against `quadrant_value` (both derived). The Quadrant values are from the other node (hbm14), so a ratio does not separate the mode from the node.

**Result.** 56 cores read 116 GB/s from the other socket's HBM and 123 from its DDR; 16 cores spread over the four domains already read 123 from the HBM. So the 40 GB/s of one domain (Q4) is the rate of one remote HBM node, not of the path between the sockets. One process interleaved over all 8 HBM nodes keeps 0.17–0.19 × the first-touch rate. A chase beside 55 readers waits 407 ns on DDR, as beside its own domain's 13, and 180 ns on HBM, against 161 beside 13. For the 42 + 14 split the layout decides: with every fourth CPU on DDR the socket reads 721 GB/s, 1.04 × the anchor (under the 5% threshold), and with the same counts on each domain's last CPUs 538 (0.77 ×). The `ghybrid` splits were all contiguous, so their losses are not a property of the split alone.

The block ran twice on 2026-12-21, and every accepted launch of both runs is pooled (rule written before the second run). In the first run one launch was rejected (HBM chase, window overlap) and two accepted ones had disturbed windows of unknown cause: the DDR chase of launch 1 (one window at 875 ns) and the remote DDR read of launch 2 (windows down to 86 GB/s). The repeat had 33 of 33 accepted and one window 11% off its median. `low` and `high` keep the disturbed windows; the medians of the two runs agree within 1%. The node ran a newer kernel build than on 13–14 December; the anchor repeats (694 GB/s)."""),
        code("""q12 = tables['q12']
if ready(q12, 'Q12 (block gfill)'):
    table(q12)
"""),
        md("""## 4. Domains streaming at once (Q2)

1–4 domains of socket 0, 14 cores each, each on its local HBM. The per-domain rate is set against one domain alone (P2b); the grey bands are the predicted ranges of P2a and P2b."""),
        code("""q2 = tables['snc4_q2']
if ready(q2, 'Q2'):
    table(q2)
    figure(tm.q2_snc4_figure(q2, PALETTE, LABEL), 'q2_domains')
"""),
        md("""## 5. The power operating point (Q3)

Every SNC4 operating point: useful GB/s, socket-0 package W, PCU clipping, uncore GHz, core busy MHz (measured), controller GB/s and controller GB/s per uncore GHz (measured and derived: a diagnostic, never a ranking), pJ per useful byte for socket 0's package and for both packages (derived), and the Quadrant reference with its package W, clipping and uncore clock where that run recorded them."""),
        code("""q3 = tables['snc4_q3']
if ready(q3, 'Q3'):
    table(q3, 2)
    rank = tables['rank_q3']
    rank = rank[rank['mode'].eq('snc4')]
    table(rank)
    for (kind, tier), part in rank.groupby(['kind', 'tier']):
        fast = part.loc[part.gbs.idxmax()]
        cheap = part.dropna(subset=['pj_per_useful_byte'])
        text = (f"**SNC4 {kind} {tier.upper()}:** highest useful rate `{fast['name']}` {fast.gbs:.0f} "
                f"[{fast.low:.0f}–{fast.high:.0f}] GB/s (measured)")
        if len(cheap):
            cheap = cheap.loc[cheap.pj_per_useful_byte.idxmin()]
            text += f"; lowest socket-0 pJ per useful byte `{cheap['name']}` {cheap.pj_per_useful_byte:.0f} (derived)"
        say(text + f"; {int(part.tied_gbs.sum())} point(s) within 5% of the best rate.")
    figure(tm.q3_snc4_figure(q3, PALETTE, LABEL), 'q3_operating_points')
    figure(tm.q3_energy_figure(q3, PALETTE, LABEL), 'q3_energy')
"""),
        md("""### Triad against the read at 56 cores

On SNC4 the 4 × 14-core Triad moves more useful GB/s than the 56-core read; the Quadrant reference pair has the Triad below the read. Both modes run the same `hardware.cpp` Triad (`stream_triad`, `native_avx512`, ordinary stores) and count its useful bytes the same way: 24 B per element, two reads and one write, **no write-allocate**. The controller ÷ useful ratio tests that model: a full write-allocate would put it near 4/3. The reference pair takes its Triad (`flat-thesis-20261011T183750Z`, one launch, thesis data pattern, unchunked loop, no controller counters) and its read (`flat-bandwidth-search-20261101T112108Z`) from two campaigns three weeks apart, so the Quadrant campaigns that ran both kernels are listed too."""),
        code("""pairs = tables['triad_read']
if ready(pairs, 'the 56-core Triad and read'):
    table(pairs, 3)
    snc4, quad = pairs[pairs['mode'].eq('snc4')], pairs[pairs['mode'].eq('quadrant')]
    same = quad[quad.source.str.contains('all windows|steady')]
    text = (f"**Triad ÷ read (derived):** SNC4 {snc4.triad_over_read.min():.3f}–{snc4.triad_over_read.max():.3f}; "
            f"Quadrant reference pair {quad.triad_over_read.iloc[0]:.3f}")
    if len(same):
        text += f"; Quadrant campaigns that ran both {same.triad_over_read.min():.3f}–{same.triad_over_read.max():.3f}"
    ctrl = pd.concat([snc4.triad_ctrl_over_useful, same.triad_ctrl_over_useful]).dropna()
    say(text + f". Triad controller ÷ useful bytes {ctrl.min():.3f}–{ctrl.max():.3f} wherever counters exist (derived): "
        "no write-allocate reaches the controllers in either mode, so the byte models agree.")
"""),
        md("""## 6. Locality (Q4)

One domain's 14 cores reading its local HBM, the next tile's HBM, the other socket's HBM, and the socket's 4 HBM nodes page-interleaved (THP on and off); 56 cores with per-domain first touch against one process interleaved over the 4 HBM nodes. Ratios: 14-core cases to local, 56-core cases to first touch (derived). The Quadrant reference of an interleave case is the socket's single HBM node (hardware interleave)."""),
        code("""q4 = tables['snc4_q4']
if ready(q4, 'Q4 (block q4)'):
    table(q4)
    if len(tables['q4_thp']):
        table(tables['q4_thp'])
    labels = [f"{r.total_cores:.0f} cores · {r.mem_role} · {r.policy} · THP {r.thp}" for r in q4.itertuples()]
    figure(tm.bar_reference_figure(q4.assign(tier='hbm'), PALETTE, 'Q4 · locality, HBM read', labels, label=LABEL), 'q4_locality')
"""),
        md("""## 7. Two sockets (Q5)

All eight domains at once against each socket alone (socket 0 alone is the 56-core Q1/Q3 launch)."""),
        code("""q5 = tables['snc4_q5']
if ready(q5, 'Q5 (block q2q5)'):
    table(q5)
    tidy = q5.melt(id_vars=['kind'], value_vars=['s0_gbs', 's1_gbs', 'both_gbs'], var_name='case', value_name='gbs')
    tidy['quadrant_ref'] = [r.quadrant_ref_both if c == 'both_gbs' else r.quadrant_ref_s1 if c == 's1_gbs' else None
                            for c, r in zip(tidy.case, q5.set_index('kind').loc[tidy.kind].itertuples())]
    export(tidy, 'q5_tidy')
    labels = [f"{k} · {c.replace('_gbs', '').replace('both', 'both sockets').replace('s0', 'socket 0').replace('s1', 'socket 1')}"
              for k, c in zip(tidy.kind, tidy.case)]
    figure(tm.bar_reference_figure(tidy.assign(low=tidy.gbs, high=tidy.gbs, tier='hbm'), PALETTE,
                                   'Q5 · two sockets against each alone, local HBM', labels, label=LABEL), 'q5_two_sockets')
    say('Package power per package (measured). A two-socket launch has two packages, each on its own limit; the '
        'one-socket limitation row of section 1 counts only the streaming socket.')
    figure(tm.two_socket_power_figure(tables['runs'], PALETTE, label=LABEL), 'q5_packages')
    per_package = (tables['runs'].query("mode == 'snc4' and question == 'Q5'")
                   .groupby('name')[['pkg_w_s0', 'pkg_w_s1', 'pcu_clip']].median().reset_index())
    export(per_package, 'q5_packages')
    table(per_package)
"""),
        md("""## 8. Latency (Q6)

Dependent-load chase on the domain's first core to local, cross-tile and cross-socket HBM and DDR, idle and with 4 or 13 streaming neighbours. `delta_ns` is the difference to local at the same load, `ratio_to_idle` the ratio to the same target idle (derived)."""),
        code("""q6 = tables['snc4_q6']
if ready(q6, 'Q6 (block q6)'):
    table(q6, 1)
    figure(tm.q6_snc4_figure(q6, PALETTE, LABEL), 'q6_latency')
"""),
        md("""## 9. Data pattern (Q7)

Constants and zeros in three control cells against the same cell with random data. `random_over_pattern` below 1 means random data delivers less (derived). The 56-core cell's random base is the q7q8 block's own anchor (`random_name`), run in the same allocation; the other two cells have no same-block random case and use q1/q3's."""),
        code("""q7 = tables['snc4_q7']
if ready(q7, 'Q7 (block q7q8)'):
    table(q7)
    tidy = pd.concat([q7[['name', 'pattern', 'gbs', 'low', 'high', 'quadrant_ref']],
                      q7[['random_name', 'random_gbs']].rename(columns={'random_name': 'name', 'random_gbs': 'gbs'})
                      .assign(pattern='random')]).drop_duplicates('name').reset_index(drop=True)
    tidy['low'] = tidy.low.fillna(tidy.gbs)
    tidy['high'] = tidy.high.fillna(tidy.gbs)
    export(tidy, 'q7_tidy')
    figure(tm.bar_reference_figure(tidy.assign(tier='hbm'), PALETTE, 'Q7 · data pattern, HBM read',
                                   [f"{n} ({p})" for n, p in zip(tidy.name, tidy.pattern)], label=LABEL), 'q7_pattern')
"""),
        md("""## 10. Uncore box mapping (Q8)

One domain at a time streams its local HBM, then its local DDR, with per-box controller counters. The top group is the 8 HBM boxes (2 DDR controllers) with the most traffic; no box-to-domain map is assumed. Controller bytes here locate traffic; they rank nothing."""),
        code("""q8 = tables['snc4_q8']
if ready(q8, 'Q8 (block q7q8)'):
    table(q8)
    figure(tm.q8_snc4_figure(tables['q8_shares'], PALETTE, LABEL), 'q8_boxes')
"""),
        md("""## 11. Hybrid placement (Q9)

h of one domain's 14 cores on local HBM and 14 − h on local DDR (h = 4, 7, 10): useful GB/s of the HBM and the DDR members, stacked; the line is the HBM-only domain."""),
        code("""q9 = tables['q9']
if ready(q9, 'Q9 (block q9)'):
    table(q9)
    figure(tm.hybrid_figure(q9, PALETTE, 'Q9 · hybrid HBM + DDR, one domain', LABEL), 'q9_hybrid')
"""),
        md("""### 11b. Per member: each tier's cores mixed against alone

The sum hides the finding of Q9. Per member, the h HBM cores and the 14 − h DDR cores of the domain are compared with the same number of cores reading the same tier alone on that domain (measured; `alone_name` names the case, from q1 or q3; the alone DDR cores sit on CPUs 0 … k − 1, the hybrid's on h … 13 of the same domain). `slowdown` = alone ÷ mixed (derived). Package W, clipping and uncore clock of the hybrid launch rule out a power cause; the pages are on the members' nodes (audit). Q9b (`ghybrid`: h = 12, 13 and all four domains) joins the table when it lands."""),
        code("""members = tables['q9_members']
if ready(members, 'Q9 per member (block q9)'):
    table(members)
    export(members, 'q9_members')
    figure(tm.hybrid_members_figure(members, PALETTE, LABEL), 'q9_members')
    one = members[members.domains.eq(1)]
    hbm, ddr = one[one.tier.eq('hbm')].set_index('h'), one[one.tier.eq('ddr')].set_index('h')
    lines = []
    for h in hbm.index:
        d = ddr.loc[h] if h in ddr.index else None
        lines.append(f"h = {h}: HBM {hbm.loc[h, 'mixed_gbs']:.1f} mixed against {hbm.loc[h, 'alone_gbs']:.1f} alone "
                     f"({hbm.loc[h, 'mixed_over_alone']:.2f} ×)" + ("" if d is None else
                     f", the {d.cores_per_domain} DDR cores {d.mixed_gbs:.1f} against {d.alone_gbs:.1f} alone"))
    saturation = tables['q1c'].gbs.astype(float).max()
    slowed = [h for h in hbm.index if hbm.loc[h, 'slowdown'] > 1 + tm.THRESHOLD]
    full = [h for h in ddr.index if ddr.loc[h, 'mixed_gbs'] >= 0.9 * saturation]
    say('**Q9 per member (measured, ratios derived):** ' + '; '.join(lines) + '. '
        + f"HBM cores slowed by more than 5% at h = {', '.join(map(str, slowed)) or 'none'}; the DDR cores fill the "
        + f"domain's 2 channels (≥ 90% of {saturation:.1f} GB/s, Q1c) at h = {', '.join(map(str, full)) or 'none'}. "
        + f"Hybrid launches: package {one.pkg_w.min():.0f}–{one.pkg_w.max():.0f} W, clipping ≤ {one.pcu_clip.max():.0%}, "
        + f"uncore {one.uncore_ghz.min():.2f}–{one.uncore_ghz.max():.2f} GHz, so no power or clock cause. "
        + "Candidate mechanism (estimated): long-latency DDR requests holding the domain's shared queue entries "
        + '(CHA); this campaign has no counter for it.')
"""),
        md("""## 12. Gap questions (SNC4 only, §3.1)

### Q1b. Does the per-domain ceiling hold on the other socket?

14 cores of each socket-1 domain on its local HBM (`gtile`), against s0d0; socket-0 domains other than s0d0 come from the Q8 per-box launches when those exist. The band is G1's range."""),
        code("""q1b = tables['q1b']
if ready(q1b, 'Q1b (block gtile)'):
    table(q1b)
    figure(tm.q1b_figure(q1b, PALETTE, LABEL), 'q1b_domains')
"""),
        md("""### Q4b. Does the cross-tile penalty depend on which tile?

The 4 × 4 read matrix of socket 0: 14 cores of the row's domain reading the HBM of the column's tile (diagonal: the domain's local read, from the block that measured it). Cell colour: ratio to the reader's local read (derived); text: useful GB/s (measured). Right: all four domains crossing tiles at once against the block's all-local anchor (G4 band)."""),
        code("""q4b = tables['q4b']
if ready(q4b, 'Q4b (block gtile)'):
    table(q4b)
    if len(tables['q4b_all']):
        table(tables['q4b_all'])
    figure(tm.q4b_figure(q4b, tables['q4b_all'], PALETTE, LABEL), 'q4b_cross_tile_matrix')
    classes = tables['q4b_classes']
    if len(classes):
        say('**By pair of tiles.** Reader i and tile j fall in class i XOR j: the diagonal and the three ways to pair '
            "the four tiles. `slit` is the firmware distance from the reader's CPU node to the tile's HBM node.")
        table(classes.drop(columns=['names']))
        cross = classes[classes.pair_class.ne(tm.Q4B_CLASSES[0])]
        say('Cross-tile classes (measured): ' + '; '.join(
            f"{r.pair_class} {r.gbs_min:.0f}–{r.gbs_max:.0f} GB/s ({r.ratio_min:.2f}–{r.ratio_max:.2f} × local)"
            for r in cross.itertuples()) + f". SLIT {', '.join(sorted(set(cross.slit)))} for every cross-tile pair: "
            'the firmware table does not see the three classes.')
"""),
        md("""### Q6b. Does cross-tile latency depend on which tile?

Idle chase from s0d0 to the HBM and DDR of tiles + 1, + 2, + 3 (tile + 1 is the Q6 launch); `delta_ns` to local (derived)."""),
        code("""q6b = tables['q6b']
if ready(q6b, 'Q6b (block gtile)'):
    table(q6b, 1)
    figure(tm.q6b_figure(q6b, PALETTE, LABEL), 'q6b_tile_latency')
"""),
        md("""### Q9b. Does concurrent HBM + DDR reading beat HBM only?

h of 14 cores per domain on local HBM and 14 − h on local DDR: h = 12, 13 on one domain (against s0d0's HBM-only read), h = 7, 10, 12, 13 on all four domains (against the block's HBM-only anchor). Bands: G14 and G15."""),
        code("""q9b = tables['q9b']
if ready(q9b, 'Q9b (block ghybrid)'):
    table(q9b)
    figure(tm.hybrid_figure(q9b, PALETTE, 'Q9b · concurrent HBM + DDR readers', LABEL,
                            bands={1: (0.90, 1.00, 'G14'), 4: (0.90, 1.05, 'G15')}), 'q9b_hybrid')
"""),
        md("""### Q10. What does each software placement give?

Every placement side by side: one domain (ratio to s0d0's local HBM read), one socket (ratio to the 4-process all-local anchor of the same block) and one 112-thread process over the node (ratio to twice the 56-thread first touch). Bar colour: where the pages were (measured from `numa_maps`)."""),
        code("""q10 = tables['q10']
if ready(q10, 'Q10 (block gplace)'):
    table(q10)
    figure(tm.q10_figure(q10, PALETTE, LABEL), 'q10_placement')
"""),
        md("""### Q11. What happens beyond 16 GiB of HBM per domain?

`--preferred` local HBM at 12, 20, 28 GiB; 20 GiB bound to the local and the next tile's HBM; 48 GiB first-touched by 56 threads. Left: where the pages went (measured); right: the rate over the fitting case (derived)."""),
        code("""q11 = tables['q11']
if ready(q11, 'Q11 (block gplace)'):
    table(q11)
    figure(tm.q11_figure(q11, PALETTE, LABEL), 'q11_capacity')
"""),
        md("""## 13. SNC4 against the Quadrant reference

Every SNC4 case with its Quadrant reference value, the ratio (derived), the match quality, the confounds and the verdict. Every Quadrant reference ran on cresco8-hbm14 (`quadrant_node_states.csv`, column `node`) and every SNC4 campaign on cresco8-hbm13, so every case carries the **different-node confound**, which no Quadrant campaign spread bounds (the 9.7% of the 56-core read is campaign-to-campaign spread on hbm14, not chip-to-chip variation). No GB/s difference therefore reads plain "SNC4 higher". Verdicts: "no difference (within 5%)"; "can't separate mode from node" when a bounded confound (`confound_bound`, estimated; `inf` for a different CPU layout or kernel) explains the difference; otherwise, clipped on both sides, "SNC4 higher (× r, beyond the 9.7% Quadrant campaign spread); can't separate mode from node" (or "bounded confounds" when the bound is not that spread), and elsewhere "SNC4 higher (× r; per core r ×); can't separate mode from node"; "reference has n launch(es); can't separate mode from node" when the Quadrant reference has fewer than 3 launches (`quadrant_launches`; the ratio is kept, but a comparison needs three launches on each side); "no reference". For the clipped cases, `evidence` (estimated) lists what bounds a chip's share of the difference: (a) unclipped one-domain reads agree across the nodes, (b) clipped useful GB/s differs between the sockets of one node far less than the difference, (c) both sockets of hbm13 move more bytes per uncore cycle than the same socket of hbm14, (d) the same-node decode study. Indications, not a separation. Where controller and uncore counters exist on both sides, section 13b describes the ratio as clock × bytes per cycle × accounting, socket-matched; a description that assigns no factor to either mode. Aliases (`same_as`) repeat a measured case under a second name and are shown, not counted twice."""),
        code("""comparison = tables['comparison']
if ready(comparison, 'the comparison'):
    table(comparison[['name', 'question', 'metric', 'snc4_value', 'snc4_low', 'snc4_high', 'launches', 'quadrant_value',
                      'quadrant_min', 'quadrant_max', 'ratio', 'per_core_ratio', 'regime', 'match_quality',
                      'quadrant_campaign', 'quadrant_date', 'launch_method', 'confound_bound', 'node_confound',
                      'verdict', 'mechanism', 'evidence', 'confounds', 'same_as']])
    counted = comparison[comparison.same_as.isna()]
    kinds = counted.verdict.str.replace(r' \\(×.*', '', regex=True)
    say('**Verdicts:** ' + ', '.join(f'{v} {n}' for v, n in kinds.value_counts().items())
        + f' (a difference beyond 5% counts under its direction; each such verdict ends {tm.VERDICT_CONFOUNDED!r}).')
    if counted.verdict.ne(tm.VERDICT_NO_REFERENCE).any():
        figure(tm.comparison_figure(comparison, PALETTE), 'snc4_vs_quadrant')
    explained = counted[counted.mechanism.fillna('').ne('')]
    if len(explained):
        say('**Mechanisms (estimated).** A difference beyond 5% keeps its verdict; where the two modes differ in a '
            'known structural way, `mechanism` names it with the ratio it predicts. Cross-socket: one remote HBM '
            'stack against four hashed stacks. Few cores on local memory: the lower SNC4 idle latency (Q6) at a fixed '
            "number of lines in flight per core (Little's law). One domain's DDR: 2 of the socket's 8 channels.")
        table(explained[['name', 'snc4_value', 'quadrant_value', 'ratio', 'per_core_ratio', 'regime', 'verdict', 'mechanism']])
        export(explained[['name', 'snc4_value', 'quadrant_value', 'ratio', 'per_core_ratio', 'regime', 'verdict',
                          'mechanism']], 'mechanisms')
"""),
        md("""### 13b. The node confound: the factors of a difference, socket-matched

Useful GB/s = uncore GHz × (controller GB/s per uncore GHz) × (useful ÷ controller bytes), so a ratio SNC4 ÷ Quadrant is the product of three factors (all derived from measured values):

* **uncore clock factor**: the clock the package reaches at its power limit;
* **controller GB/s per uncore GHz factor**: the bytes moved per uncore cycle;
* **useful ÷ controller bytes factor**: the kernel's byte accounting.

The split is a **description**: it assigns no factor to either mode. The uncore clock difference cannot be separated from the node (a different chip of the same SKU reaches a different clock at its limit), and now neither can the per-GHz factor: within hbm13 the two sockets differ by up to 11% in controller GB/s per uncore GHz while hbm14's agree within 0.4% (13c), so a chip moves the bytes per cycle too, and "a different chip shifts the clock, not the bytes per cycle" does not hold. Each row is socket-matched: SNC4 socket 0 against Quadrant socket 0 (the q2q5 anchor, the 56-core read and the rest), SNC4 socket 1 against Quadrant socket 1 (`q5_read_hbm_k14_s1`), and the two halves of the two-socket read (`q5_read_hbm_k14_d8`) against the two halves of the Quadrant two-socket read (`s01_split_h56`, per-socket controller CAS from the raw records of `flat-bandwidth-search-20261101T112108Z`). The product of the medians of the factors must reproduce the measured ratio: `residual` is the check. **Resolution:** the clock and per-GHz factors resolve to about ±4% (`resolution`, estimated). On hbm13 the cooler first launch (about 59 °C) reads about 1.1% faster at a lower uncore clock than launches 2 and 3, and the CHA and turbostat uncore clocks differ by up to about 4%; a factor within 1 ± 0.04 is flagged "within resolution" (`clock_reading`, `per_ghz_reading`) and is not distinguished from 1. The figure shades that band. A case without counters on both sides has its per-core ratio instead. The Triad on 4 × 14 cores has no counters in its primary reference (`flat-thesis-20261011T183750Z`, one launch); its factors use the same harness's `flat-ustreams-20261019T205225Z` 56-core Triad (SSH, 19 October 2026; median of the steady windows with the socket-0 package within 2% of PL1, measured). P3f's uncore comparison has its own row for every clipped read (`P3f: SNC4 − Quadrant uncore clock (GHz)`)."""),
        code("""decomposition, node_rows = tables['decomposition'], tables['node_confound']
if ready(decomposition, 'the factor split (counters on both sides)'):
    table(decomposition.drop(columns=['confounds']))
    worst = decomposition.residual.abs().max()
    say(f'**Check:** the product of the three factors reproduces every measured ratio within {worst:.2%} (derived).')
    within = decomposition[decomposition.clock_reading.eq(tm.WITHIN_RESOLUTION) | decomposition.per_ghz_reading.eq(tm.WITHIN_RESOLUTION)]
    say(f'**Within the ±{tm.FACTOR_RESOLUTION:.0%} resolution (estimated):** ' + ('; '.join(
        f"`{r.name}` clock {r.clock_factor:.3f} ({r.clock_reading}), per GHz {r.per_ghz_factor:.3f} ({r.per_ghz_reading})"
        for r in within.itertuples()) or 'no row') + '.')
    figure(tm.decomposition_figure(decomposition, PALETTE), 'node_confound_factors')
if ready(node_rows, 'the node-confound rows'):
    table(node_rows)
    p3f = node_rows[node_rows.factor.eq(tm.P3F_ROW)]
    if len(p3f):
        say('**P3f (uncore clock, SNC4 − Quadrant, derived):** ' + ', '.join(
            f"`{r.name}` {r.value:+.2f} GHz" for r in p3f.itertuples()) + f" — {tm.VERDICT_CONFOUNDED}: the uncore "
            'difference cannot be separated from the node, and now neither can the per-GHz factor (13c: the two '
            'sockets of hbm13 differ by up to 11% in bytes per uncore cycle).')
ctrl = tables['ctrl_useful']
if ready(ctrl, 'controller over useful bytes (blocks q4 and q7q8)'):
    say('**Controller bytes per useful byte of the page interleave (derived from measured rates).** '
        + tm.INTERLEAVE_NOTE)
    table(ctrl.drop(columns=['reading']))
"""),
        md("""### 13c. Chip spread: the two sockets of one node

What a chip can change, measured: every node and kernel where both sockets ran under the same protocol, with each socket's useful GB/s, uncore clock and controller GB/s per uncore GHz (ratio of the medians, derived) and socket 1 ÷ socket 0. hbm14 (Quadrant) comes from the reference campaign `flat-bandwidth-search-20261101T112108Z` (56-core reads, one socket at a time and both at once; per-socket controller CAS from the raw records), hbm13 (SNC4) from block q2q5 (the Triad's socket-0 run from q3b) and, unclipped, the one-domain reads of every domain (Q1b; socket 1 from `gtile`), useful GB/s only."""),
        code("""spread = tables['socket_spread']
if ready(spread, 'the chip spread (both sockets of one node)'):
    table(spread)
    clipped = spread[spread.regime.eq('clipped')]
    unclipped = spread[spread.regime.eq('unclipped')]
    per_node = ', '.join(f"{node}: {(part.gbs_ratio - 1).abs().max():.1%} in useful GB/s, "
                         f"{(part.per_ghz_ratio - 1).abs().max():.1%} in per GHz"
                         for node, part in clipped.groupby('node'))
    say('**Spread (derived), clipped, largest |socket 1 ÷ socket 0 − 1|:** ' + per_node
        + (f"; unclipped one-domain reads {unclipped.gbs_ratio.min():.3f}–{unclipped.gbs_ratio.max():.3f}." if len(unclipped) else '.')
        + ' Within one node and one mode the sockets agree in clipped useful GB/s, but on hbm13 they differ in bytes per '
          'uncore cycle: socket 1 runs a faster uncore for the same or lower bandwidth. So the per-GHz factor of 13b '
          'carries chip variation as well as the clock does.')
"""),
        md("""**Same-node evidence (cited, not measured here).** TinyLlama.c ran on one machine before and after its 4 December 2026 change from Flat/Quadrant to Flat/SNC4 (`~/University/TinyLlama.c-snc4/docs/results/snc4-quadrant.md`; that file calls the machine node B in Quadrant and node E in SNC4 and does not name the host; the campaign coordinator identifies it as hbm13). Its headline cell, 8B HBM on one socket, 128 × 512 tokens, decode: Quadrant 49.22 [49.08–49.26] tok/s (5 launches, measured), SNC4 domain ranks 57.81 [57.70–57.89] tok/s (measured), ratio 1.175 [1.171–1.180] (derived); SNC4 socket ranks decode 0.68–0.88 × Quadrant (derived, the file's summary over its cells). There the node is the same and the gain needs domain-aware ranks, consistent with a part of the bandwidth gain belonging to the mode. Its own confounds: engine tree `b227bf5` against `3391d46`, firmware before the maintenance unrecorded, mostly single-launch Quadrant references."""),
        md("""## 14. The predictions

P1a–P8 (§3, frozen before any two-mode data), G1–G15 (§3.1, frozen before the gap blocks) G16–G17 (§3.2, the Q1c diagnostic, frozen before `ghybrid`), G18–G25 (§3.3–3.4, frozen before `gddr` and `gsweep`) and G26–G34 (§3.5, frozen before `gfill`) against the data. `measured` gives the values (labels in `label`), `in_range` whether the frozen (estimated) range held, `verdict` on four levels with a one-line reason: **held** (the statement and the frozen range both hold), **partly held** (the statement holds, the frozen range is missed; the reason gives the miss), **failed** (the statement fails), **inconclusive** (the data cannot decide). A cross-mode statement inside a confound is inconclusive; a both-modes statement whose Quadrant half needs a Quadrant block is failed when its SNC4 half fails, else inconclusive (`snc4_half` keeps the SNC4 half's verdict). A failed prediction is a valid answer."""),
        code("""table(predictions)
if listed:
    say('**Verdicts:** ' + ', '.join(f'{v} {n}' for v, n in predictions.verdict.value_counts().items()) + '.')
"""),
        md("""## 15. Labels

Every column of the tables above: measured, derived or estimated. Rates, power, clocks, latencies and page shares are measured; ratios, differences, controller GB/s per uncore GHz and pJ per useful byte are derived; confound bounds and predicted ranges are estimated. In a synthetic render every would-be measurement is modelled."""),
        code("""table(tm.label_table(*tables.values(), predictions, synthetic=SYNTHETIC))"""),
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
