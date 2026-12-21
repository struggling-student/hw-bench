# SNC4 against Quadrant on the Xeon Max 9480

Short Beamer report on the Flat SNC4 campaign of CRESCO8 node 13 against the Flat Quadrant references of node 14.

Rebuild:

1. Refresh the processed data from the repository root:
   `PYTHONPATH=src ~/University/hw-bench/.venv/bin/python scripts/two_modes_notebook.py --execute`
2. In this folder, `make` runs the three steps:
   - `make plots`: `plots.py` reads `data/processed/two_modes/*.csv`, `analysis/two_modes/quadrant_reference.csv`
     and the Jobs table of `docs/SNC4_CAMPAIGN_LOG.md`, and writes the figures (`figures/*.pdf`), the number macros (`figures/numbers.tex`) and the generated tables;
   - `make pdf`: `tectonic -X compile main.tex` (date pinned with `SOURCE_DATE_EPOCH`, deterministic mode);
   - `make render`: PNG previews in `render/` (not committed).

Every number on a slide comes from `figures/numbers.tex` or a generated table, so a data refresh needs only `make`.
A value missing from the data leaves its macro undefined, so the build fails instead of showing a placeholder.
Verdicts come from `predictions.csv` through `figures/tab_verdicts.tex` (`\verdictof{ID}`).
The theme files (`beamerthemesintef.sty`, `sintefcolor.sty`, `assets/`) are copies of the Sapienza theme.
