# Cleanup plan (inventory, nothing removed yet)

Inventory of the repository at `feat/two-modes` (baseline commit `522718c`, re-checked against `8371fed`) before the
two-mode work. Nothing in this file has been executed: every removal and merge waits for a decision in
[Decisions for Lucian](#decisions-for-lucian).

Rules used:

- Source of truth: `docs/SCIENTIFIC_CLAIMS.md`, `configs/analysis.json` (all campaign lists), `configs/bandwidth_search.json`,
  `configs/artifacts.json`, `src/hwbench/claims.py`, and every path the notebook builders (`scripts/build_notebooks.py`,
  `scripts/bandwidth_search_notebook.py`) and `scripts/make_analysis.sh` read. Anything a claim, a pinned campaign or a
  notebook figure depends on is **keep**.
- Raw data behind a claim is never removed. `hwbench.process` reads **every** JSON under `data/raw/cache` and `data/raw/flat`
  (`rglob`), so every campaign there, pinned or not, contributes rows to `data/processed/measurements.csv`,
  `selection_audit.csv`, `summary.csv` and the `dataset_sha256` in `validation.json`. Removing any of them changes the
  Quadrant analysis outputs; none is proposed.
- A file is "dead" when nothing in `src/`, `scripts/`, `slurm/`, `analysis/`, `benchmarks/`, `configs/` or the notebook
  builders references it (word-boundary search over tracked files, transitive within a module). "Dead but tested" means the
  only references are in `tests/`. Names that only occur as strings in `configs/artifacts.json` (retired figure names) do not
  count as callers. Functions with generic names (`total`, `summarize`, ...) can be under-reported by this search.
- When unsure: keep, and say why. Sizes: tracked bytes from `git ls-files | xargs stat`; raw campaigns also with `du -sh`.
- New two-mode files (`src/hwbench/roles.py`, `groups.py`, `two_modes*.py`, `docs/TWO_MODES.md`, `tests/fixtures/topology/`,
  the edits in `topology.py` and `benchmarks/hardware.cpp`) are out of scope and not classified.

## Summary

| | Count |
| --- | --- |
| Rows classified keep | 211 (98 of them raw campaign directories) |
| Removal items proposed | 6 (R1–R6): 8 tracked files, 18,890 bytes (0.019 MB), plus 257 lines of dead code (R5) and 202 lines of dead-but-tested code with its tests (R6) |
| Merge items proposed | 5 (M1–M5): 4 docs folded into others (10,895 bytes, content moves), 1 doc moved to `docs/archive/` |
| Tracked total at `522718c` | 9,450 files, 454.8 MB (data 393.5 MB of which raw 372.4 MB, notebooks 47.7 MB, figures 12.0 MB) |

The cleanup frees almost no space: the size is raw data (all read by code), the executed notebooks (embedded PNG
outputs) and the figure exports, all of which are evidence or are regenerated identically (SVGs up to random ids). Its value is fewer
documents that repeat each other, no dead code paths, and a README that describes the two-mode repository.

## Top level

| Path | Tracked size | Class | Reason |
| --- | --- | --- | --- |
| `README.md` | 5.9 KB | keep (rewrite) | Entry point; rewrite for two modes (brief Phase 1.4). Its "Execution rules" paragraph repeats `docs/02` (see M5). |
| `.gitignore` | 0.3 KB | keep | Drop the two `logs/` lines if R3 is approved. |
| `pyproject.toml`, `requirements.txt` | 0.8 KB | keep | Package, entry points (`hwbench-topology`, `hwbench-platform`, `hwbench-process`), pytest config. |
| `analysis/` | 0.31 MB, 7 files | keep | December node-14 work (see Stray files). |
| `assets/` | 1 file | keep | README banner. |
| `benchmarks/` | 0.10 MB, 10 files | keep, except `legacy/` (R1) | See Benchmarks. |
| `configs/` | 16 KB, 6 files | keep | See Configs. |
| `data/` | 393.5 MB, 9,223 files | keep, except `data/processed/.gitkeep` (R4) | See Raw data, Stray files. |
| `docs/` | 0.22 MB, 21 files | keep / merge | See Docs. |
| `figures/` | 12.0 MB, 83 files | keep, except `.gitkeep` (R4) | See Figures. |
| `logs/` | 1 file | remove (R3) | Nothing writes there. |
| `notebooks/` | 47.7 MB, 9 files | keep | See Notebooks. |
| `scripts/` | 0.29 MB, 34 files | keep, except `finish_bandwidth_search.py` (R2) | See Scripts. |
| `slurm/` | 4 files | keep | See Scripts. |
| `src/` | 0.55 MB, 21 files | keep; dead functions R5, R6 | See src. |
| `tests/` | 0.15 MB, 24 files | keep | Tests touched only by R6 and M1. |
| `third_party/` | 2 files | keep | Vendored STREAM, used by STREAMGAP E2 and E7. |

## Docs

| Path | Size | Class | Reason | What breaks or moves |
| --- | --- | --- | --- | --- |
| `docs/01_SCOPE_AND_TOPOLOGY.md` | 4.0 KB | keep | Scope and Flat/Cache topology; needs the SNC4 topology added (Phase 2). | — |
| `docs/02_RUN_AND_RETRIEVE.md` | 6.7 KB | keep | Execution rules and retrieval; target of M5. Says "the six notebooks" (there are eight). | — |
| `docs/03_METHODS_AND_DATA.md` | 16.2 KB | keep | Kernel definitions, selection, statistics. `tests/test_review_20261016.py` reads it. | — |
| `docs/04_ANALYSIS_AND_RESULTS.md` | 1.7 KB | merge (M1) | 15 lines; its notebook table repeats `notebooks/README.md`, the rest repeats `THESIS_FIGURES_AND_TABLES.md`. | Links in `README.md`, `docs/README.md`, `MEASUREMENT_GAPS_PLAN` and `archive/REVIEW_2026-10-12.md`; the `STALE` entry in `tests/test_review_20261016.py` reads this file (would raise `FileNotFoundError`). |
| `docs/06_COUNTERS.md` | 17.9 KB | keep | Counter availability and validation; cited by `uncore.py`, `analysis/nocap`, tests. | — |
| `docs/BANDWIDTH_CONFIGURATION_STUDY.md` | 6.6 KB | keep | Notebook 07 study notes. Drop the `finish_bandwidth_search.py` paragraph if R2. | — |
| `docs/EXPERIMENTAL_GAP_PLAN.md` | 4.6 KB | merge (M3) | "Completed" table repeats `SCIENTIFIC_CLAIMS.md`; the optional PL1 experiment was attempted in December and is answered by `NODE14_NOCAP.md` (PL1 locked); only the real-weights pattern test is still open. | Links in `STATUS.md`, `FINAL_READINESS.md`, `MEASUREMENT_GAPS_PLAN`. |
| `docs/FINAL_READINESS.md` | 2.9 KB | merge (M2) | Restates the qualifications of `SCIENTIFIC_CLAIMS.md`; verification bullet is stale ("245 tests"; 293 now). | Links in `STATUS.md`, `FINAL_RESEARCH_SUMMARY.md`. |
| `docs/FINAL_RESEARCH_SUMMARY.md` | 11.0 KB | keep | Thesis findings; merge target of M2/M3. Path is linked from notebook 00 text (`build_notebooks.py`): renaming it changes the notebook. | — |
| `docs/MEASUREMENT_GAPS_PLAN_2026-10-31.md` | 16.3 KB | merge (M4: move to `docs/archive/`) | Executed October-31 plan (Phase A/B); called "historical" by `STATUS.md` and `EXPERIMENTAL_GAP_PLAN.md`; results live in `06_COUNTERS.md`. | Its relative links (`../configs`, `0x_*.md`) need `../` adjusted after the move; nothing links to it except STATUS and the gap plan. |
| `docs/NODE14_NOCAP.md` | 18.1 KB | keep | December node-14 state and no-cap E6; cites `data/raw/nocap` and `analysis/nocap`. Section 1.5 still says "awaiting approval" for blocks that later ran or were stopped. | — |
| `docs/README.md` | 2.0 KB | keep | Docs index; merge target of M2's status table (M2). Index misses `NODE14_NOCAP`, `BANDWIDTH_CONFIGURATION_STUDY`, `SCIENTIFIC_CLAIMS`, `THESIS_FIGURES_AND_TABLES`. Read by a `STALE` test. | — |
| `docs/SCIENTIFIC_CLAIMS.md` | 8.2 KB | keep | Evidence matrix (source of truth). | — |
| `docs/STATUS.md` | 1.7 KB | merge (M2) | 13 lines; a link list plus a state table that repeats `FINAL_READINESS.md`; says nothing of the December work. | Link in `docs/README.md`, `MEASUREMENT_GAPS_PLAN`. |
| `docs/STREAMGAP.md` | 21.2 KB | keep | Triad-gap E0–E7c; linked from notebooks 00, 01, 06 text and from `claims.py`, `report.py`. | — |
| `docs/THESIS_FIGURES_AND_TABLES.md` | 6.6 KB | keep | F1–F6, T1–T3 ledger; merge target of M1. | — |
| `docs/VALIDATION.md` | 9.7 KB | keep | Preserved failures and acceptance rules; read by `STALE` tests. | — |
| `docs/archive/05_FOLLOW_UP_RUNS.md` | 12.1 KB | keep | Recipe of every follow-up campaign part that is pinned in `analysis.json`. | — |
| `docs/archive/REVIEW_2026-10-12.md` | 22.6 KB | keep | Source of review item IDs used in code comments and test names. | — |
| `docs/archive/REVIEW_2026-10-16.md` | 7.9 KB | keep | Source of C1–C10, M1–M3, R1–R3, U1–U4 (`tests/test_review_20261016.py`). | — |
| `docs/archive/STATUS_2026-10-12.md` | 22.1 KB | keep | Overlaps `REVIEW_2026-10-12.md` (status of the same items), but `tests/test_review_20261016.py` reads it; archive only. | — |

Other Markdown: `notebooks/README.md` keep (target of M1), `analysis/nocap/BASELINE_NOTES.md` keep (describes the CSVs
next to it), `third_party/stream/NOTES.md` keep, `benchmarks/amx/README.md` keep.

## Scripts and Slurm templates

"Callers" = scripts, sbatch templates, tests or docs that name the file. "Test" = a test that runs it or asserts on its text.

| Path | Size | Class | Callers / test | Reason |
| --- | --- | --- | --- | --- |
| `scripts/make_analysis.sh` | 1.0 KB | keep | README, docs; `notebook.py` message | The analysis pipeline (see Determinism baseline). |
| `scripts/scrub_raw.py` | 1.9 KB | keep | make_analysis, fetch_*; `test_scrub_raw.py` | Account scrubbing gate. |
| `scripts/build_notebooks.py` | 89.3 KB | keep | make_analysis | Source of notebooks 00–06. |
| `scripts/bandwidth_search_notebook.py` | 20.0 KB | keep | build_notebooks | Source of notebook 07; writes `data/processed/bandwidth_search/*.csv`. |
| `scripts/execute_notebooks.py` | 1.3 KB | keep | make_analysis | Executes and normalizes notebooks. |
| `scripts/normalize_notebook.py` | 0.8 KB | keep | execute_notebooks | Removes UUID/Styler ids; the reason notebooks are byte-stable. |
| `scripts/check_artifacts.py` | 1.2 KB | keep | make_analysis | Checks all 41 SVG/PNG pairs of `configs/artifacts.json`. |
| `scripts/build_benchmarks.sh` | 1.3 KB | keep | run_campaign, all sbatch; `test_nocap.py` | Build + disassembly proof. |
| `scripts/collect_system_info.sh` | 2.2 KB | keep | run_campaign | Platform record of every campaign. |
| `scripts/run_campaign.py` | 63.7 KB | keep | run_all, flat_campaign, nocap; `test_campaign_plan.py` | October/December campaign runner. |
| `scripts/run_all.sh` | 0.9 KB | keep | flat_campaign, cache_campaign.sbatch; `test_slurm_exclusion.py` | October campaign body; tests assert on it. |
| `scripts/flat_campaign.sh` | 0.8 KB | keep | submit_cresco8; `test_slurm_exclusion.py` | October Flat-over-SSH path; tests assert on it. Legacy launch path, but it is the provenance of the pinned Flat campaigns. |
| `scripts/submit_cresco8.sh` | 2.6 KB | keep | docs; `test_slurm_exclusion.py` (5 assertions) | October submission; Cache-node exclusion test. |
| `scripts/fetch_results.sh` | 1.7 KB | keep | docs | Retrieves the `analysis.json` campaigns. |
| `scripts/run_bandwidth_search.py` | 6.7 KB | keep | bandwidth_search.sbatch | November search; `groups.py` generalises its `run_case`. |
| `scripts/submit_bandwidth_search.sh` | 1.4 KB | keep | docs; `test_slurm_exclusion.py` | November submission. |
| `scripts/fetch_bandwidth_search.sh` | 1.4 KB | keep | docs, finish script | Retrieval of the pinned November campaign. |
| `scripts/finish_bandwidth_search.py` | 4.1 KB | **remove (R2)** | docs/BANDWIDTH_CONFIGURATION_STUDY.md only; no test | One-shot "wait, fetch, rebuild notebook 07" follow-up for job 5621185, which completed; its state file `followup.json` is the only trace. |
| `scripts/check_read_chunks.py` | 1.8 KB | keep | none; no test | Produced the cited correctness probe `data/probes/read-chunk-check-20261101/` (BANDWIDTH_CONFIGURATION_STUDY); the chunked-window check is reusable for the chunked Triad/Copy of the two-mode kernels. |
| `scripts/submit_cache_probe.sh` | 1.4 KB | keep | docs/02, docs/06 | Submits `cache_probe.sbatch`; provenance of the probes read by `claims.py`. |
| `scripts/streamgap.sh` | 7.3 KB | keep | streamgap_submit; docs | E0–E3. Raw STREAMGAP campaigns carry no source snapshot, so these scripts are their only provenance; they back the STREAM-gap and HBM-plateau claim rows. |
| `scripts/streamgap_e4.sh` | 2.5 KB | keep | streamgap_submit; docs | E4 (claim row). |
| `scripts/streamgap_e5.sh` | 2.5 KB | keep | docs | E5 (claim row). |
| `scripts/streamgap_e6.sh` | 2.4 KB | keep | nocap_campaign (replicates it); docs | E6 = `data_pattern_campaign`. |
| `scripts/streamgap_e7.sh` | 6.2 KB | keep | docs | E7 (claim row). |
| `scripts/streamgap_e7c.sh` | 4.0 KB | keep | nocap_campaign (replicates it); docs | E7c (claim row). |
| `scripts/streamgap_submit.sh` | 1.2 KB | keep | streamgap.sh; docs | Launched E0–E4 (tmux, outside Slurm). Legacy launch path, kept as provenance. |
| `scripts/streamgap_summary.py` | 5.1 KB | keep | docs/STREAMGAP | Produces the E1–E3 tables quoted in STREAMGAP. |
| `scripts/streamgap_e7c_summary.py` | 2.6 KB | keep | docs/STREAMGAP, BASELINE_NOTES | Produces the E7c table. |
| `scripts/nocap_campaign.sh` | 23.1 KB | keep | submit_nocap, nocap.sbatch; `test_nocap.py` | December campaign. |
| `scripts/nocap_check.py` | 18.8 KB | keep | nocap_campaign; `test_nocap.py` | December checks. |
| `scripts/nocap_node_state.sh` | 4.2 KB | keep | nocap_campaign; docs | December node-state probe. |
| `scripts/submit_nocap.sh` | 3.0 KB | keep | `test_nocap.py`, `test_slurm_exclusion.py` | December submission. |
| `scripts/fetch_nocap.sh` | 1.7 KB | keep | `test_nocap.py` | December retrieval. |
| `slurm/cache_campaign.sbatch` | 0.9 KB | keep | submit_cresco8; `test_slurm_exclusion.py` | October Cache campaigns. |
| `slurm/cache_probe.sbatch` | 1.2 KB | keep | submit_cache_probe; named in `data/probes/uncore-cache-20261031/README.md` | Provenance of the Cache-node probes. |
| `slurm/bandwidth_search.sbatch` | 0.8 KB | keep | submit_bandwidth_search; `test_slurm_exclusion.py` | November search. |
| `slurm/nocap.sbatch` | 0.9 KB | keep | submit_nocap; `test_nocap.py`, `test_slurm_exclusion.py` | December campaign. |

Not proposed: grouping the STREAMGAP scripts under `scripts/streamgap/`. It would break the paths quoted in
`docs/STREAMGAP.md`, `docs/SCIENTIFIC_CLAIMS.md`, `analysis/nocap/*` and `nocap_campaign.sh` comments for no functional gain.

## Benchmarks

| Path | Size | Class | Reason | What breaks if removed |
| --- | --- | --- | --- | --- |
| `benchmarks/hardware.cpp` | 33.9 KB | keep | All current kernels (being extended for two modes). | — |
| `benchmarks/probe_counters.cpp` | 6.7 KB | keep | Counter probe; `claims.py`, `06_COUNTERS.md`, included by `torch_gemm.py`. | — |
| `benchmarks/streamgap/stream_gap.c` | 23.0 KB | keep | STREAMGAP E1–E7c and December E6 replica. | — |
| `benchmarks/amx/` (2 files) | 5.0 KB | keep | `torch_amx.py` run by `run_campaign.py`, parsed by `process.py`. | — |
| `benchmarks/gemm/torch_gemm.py` | 19.3 KB | keep | oneDNN GEMM parts of `run_campaign.py`. | — |
| `benchmarks/legacy/` (4 files) | 14.8 KB | **remove (R1)** | `amx_peak.cpp`, `compute_peak.cpp`, `intensity.cpp`, `stream_triad.cpp`: nothing builds or names them; each is byte-identical to the copy in `system/source_snapshot/benchmarks/` of the pinned `flat-thesis-20261011T182042Z`, `flat-thesis-20261011T182357Z`, `cache-thesis-20261011T182120Z` and `cache-thesis-20261011T182359Z` (verified with `cmp`). | Nothing; provenance stays in the raw snapshots. |

## Notebooks

All eight are generated by `scripts/build_notebooks.py` (07 via `bandwidth_search_notebook.py`) and were reproduced
byte-identically by a fresh `make_analysis.sh` run: none is stale.

| Path | Size | Class | Reason |
| --- | --- | --- | --- |
| `notebooks/00_master_analysis.ipynb` | 5.90 MB | keep | F1–F6, T1–T3. |
| `notebooks/01_platform_and_methodology.ipynb` | 5.40 MB | keep | Platform, validity, literature. |
| `notebooks/02_memory_hierarchy_and_bandwidth.ipynb` | 6.27 MB | keep | Hierarchy, streams, Cache capacity. |
| `notebooks/03_numa_and_socket_scaling.ipynb` | 5.40 MB | keep | Locality, dual socket. |
| `notebooks/04_compute_throughput.ipynb` | 5.52 MB | keep | ISA peaks, GEMM controls. |
| `notebooks/05_roofline_atlas.ipynb` | 6.38 MB | keep | Atlas and audit. |
| `notebooks/06_uncore_power_and_clocks.ipynb` | 7.26 MB | keep | Counters, power, E6. |
| `notebooks/07_bandwidth_configuration.ipynb` | 5.54 MB | keep | November search. |
| `notebooks/README.md` | 1.9 KB | keep | Reading order; target of M1. |

## Figures

`configs/artifacts.json` declares 41 figures in 2 formats = 82 files; exactly those 82 are tracked, a fresh run writes
exactly those (no untracked output appeared), and `check_artifacts.py` verifies them. No orphans.

| Path | Size | Files | Class | Reason |
| --- | --- | --- | --- | --- |
| `figures/00_master_analysis/` | 1.55 MB | 12 | keep | Notebook 00 exports (thesis F1–F6). |
| `figures/01_platform_and_methodology/` | 0.32 MB | 2 | keep | Notebook 01. |
| `figures/02_memory_hierarchy_and_bandwidth/` | 2.08 MB | 18 | keep | Notebook 02. |
| `figures/03_numa_and_socket_scaling/` | 0.48 MB | 4 | keep | Notebook 03. |
| `figures/04_compute_throughput/` | 0.71 MB | 6 | keep | Notebook 04. |
| `figures/05_roofline_atlas/` | 2.29 MB | 16 | keep | Notebook 05. |
| `figures/06_uncore_power_and_clocks/` | 3.98 MB | 16 | keep | Notebook 06. |
| `figures/07_bandwidth_configuration/` | 0.59 MB | 8 | keep | Notebook 07. |
| `figures/.gitkeep` | 1 B | 1 | **remove (R4)** | The directory is never empty; `export_figure` creates directories itself. |

## Configs

| Path | Size | Class | Reason |
| --- | --- | --- | --- |
| `configs/analysis.json` | 4.1 KB | keep | Campaign selection; its SHA-256 is pinned in `validation.json` (any byte change forces a re-validation and changes `validation.json`). |
| `configs/artifacts.json` | 2.0 KB | keep | Figure manifest. `retired_root_figures` / `retired_notebook_figures` name files that no longer exist; `check_artifacts.py` indexes `retired_root_figures` directly, so the key must stay (or the script change with it). |
| `configs/bandwidth_search.json` | 0.2 KB | keep | Notebook 07 manifest. |
| `configs/literature.toml` | 4.3 KB | keep | `report.literature_table`. |
| `configs/theory.toml` | 4.8 KB | keep | `hwbench.theory`. |
| `configs/cresco8.env.example` | 0.6 KB | keep (update) | Template of the private env file; needs `HW_BENCH_SNC4_NODE` / `HW_BENCH_QUADRANT_NODE`; its "Flat runs over SSH, not Slurm" comment is stale since December. |

## src/hwbench

Modules (all keep; `topology.py`, `roles.py`, `groups.py` are two-mode work and not classified):

| Module | Lines | Class | Used by |
| --- | --- | --- | --- |
| `analysis.py` | 687 | keep (R5/R6 functions) | process, validate, report, notebooks, make_analysis |
| `bandwidth_search.py` | 221 | keep | notebook 07, run_bandwidth_search, analysis/nocap |
| `cacheprobe.py` | 99 | keep (dead but tested) | only `tests/test_uncore.py`; it re-derives the committed `data/probes/uncore-cache-20261031/accounting.json` (named in that README) |
| `claims.py` | 2,151 | keep (R5 function) | notebooks, tests |
| `disasm.py` | 115 | keep | process, build_benchmarks |
| `execution.py` | 261 | keep | run_campaign, record, extended |
| `extended.py` | 264 | keep | report, validate, claims |
| `ipmi.py` | 157 | keep | process, record |
| `notebook.py` | 86 | keep | notebooks |
| `platform_record.py` | 292 | keep | collect_system_info, entry point |
| `plotting.py` | 1,053 | keep (R5 function) | notebooks |
| `process.py` | 864 | keep | make_analysis, entry point |
| `record.py` | 160 | keep | run_campaign |
| `report.py` | 2,853 | keep (R5/R6 functions) | notebooks, claims |
| `roofline.py` | 318 | keep (R5/R6 functions) | report, claims, plotting |
| `theory.py` | 95 | keep | everywhere |
| `turbostat.py` | 235 | keep | run_campaign, process, nocap |
| `uncore.py` | 528 | keep | run_campaign, process, notebooks |
| `validate.py` | 274 | keep | make_analysis |
| `__init__.py` | 3 | keep | package |

Dead functions (names as of `8371fed`):

| Function | Lines | Class | Tests that use it | Note |
| --- | --- | --- | --- | --- |
| `analysis.bandwidth_scaling` | 27 | remove (R5) | none | Generator of retired root figure `bandwidth_scaling`. |
| `analysis.cache_working_set` | 31 | remove (R5) | none | Retired root figure. |
| `analysis.locality_figure` | 34 | remove (R5) | none | |
| `analysis.dual_scaling` | 34 | remove (R5) | none | Retired root figure (`scaling_table` stays, used by `write_tables`). |
| `claims.decode_energy` | 31 | remove (R5) | none | Not in `all_claims`, not in any notebook. |
| `plotting.mark_y` | 11 | remove (R5) | none | |
| `report.library_ceiling` | 21 | remove (R5) | none | |
| `report.ridge_table` | 22 | remove (R5) | none | |
| `report.measured_theory_table` | 16 | remove (R5) | none | |
| `report.counted_gemm_points` | 28 | remove (R5) | none | Superseded by `counted_gemm_frame`. |
| `roofline._scope` | 2 | remove (R5) | none | Not even used by `compute_ceilings`. |
| `analysis.fp64_rooflines` | 62 | remove (R6) | `test_analysis.py::test_roofline_uses_matching_socket_and_never_mixes_precisions` | Old FP64 figure; the atlas uses `plotting.roofline_figure`. |
| `roofline.compute_ceilings` | 61 | remove (R6) | `test_roofline.py::test_compute_efficiency_is_reported_against_base_and_measured_clock` | Superseded by `report` ceilings. |
| `roofline.memory_ceilings` | 37 | remove (R6) | `test_roofline.py::test_memory_ceiling_prefers_best_sustained_kernel` | |
| `roofline.primary_memory_ceiling` | 27 | remove (R6) | same test | |
| `report.unmeasured_table` | 15 | remove (R6) | two asserts in `test_review_20261016.py::test_placement_uses_the_remote_repeat_and_table4_is_current` | "Table 4" of the October review, no longer rendered. |
| `claims.all_claims`, `uncore_claims`, `decode_bound`, `headline_uncertainty` | 30+22+90+13 | keep (dead but tested) | `test_claims.py`, `test_review_20261016.py` | Test harness that checks every claim group holds; notebooks call the groups one by one. |

R5 total 257 lines; R6 total 202 lines plus the tests named (the test that also checks socket matching should keep
that check if it can be expressed without the dead figure).

## Stray files and other data

| Path | Size | Class | Reason |
| --- | --- | --- | --- |
| `logs/.gitkeep` (+ 2 lines in `.gitignore`) | 1 B | **remove (R3)** | No script, template or test writes to `logs/`; Slurm output goes into each campaign directory. |
| Caches (`__pycache__`, `.pytest_cache`, `.ruff_cache`, `.ipynb_checkpoints`, `.DS_Store`) | — | none tracked | `git ls-files` shows none outside raw data; `.gitignore` covers them. |
| `*.egg-info` | — | keep | Only inside `system/source_snapshot/` of four raw thesis campaigns (raw data). |
| `analysis/nocap/` (7 files) | 0.31 MB | keep | December node-14 baseline (`extract_baseline.py`, `e6_compare.py`, CSVs, `platform_october.json`, notes) cited by `NODE14_NOCAP.md`. Does not follow the src/scripts layout, but moving it breaks those citations and `extract_baseline.py` writes next to itself. |
| `assets/banner.svg` | 1 file | keep | README banner. |
| `third_party/stream/` | 24 KB | keep | Unmodified STREAM (`stream_c.sha256` in E0 must match). |
| `data/processed/` (23 files) | 20.75 MB | keep | All but `followup.json` and `.gitkeep` are rewritten byte-identically by `make_analysis.sh`. |
| `data/processed/bandwidth_search/followup.json` | 294 B | keep | Status record of the finished one-shot follow-up; nothing reads it except R2's script. Could go with R2 (sub-decision). |
| `data/processed/.gitkeep` | 1 B | **remove (R4)** | Directory never empty. |
| `data/probes/counters-20261012/` | 0.04 MB | keep | Read by `claims.py` and `test_claims.py`. |
| `data/probes/read-chunk-check-20261101/` | 0.02 MB | keep | Cited correctness check of the chunked read (BANDWIDTH_CONFIGURATION_STUDY). |
| `data/probes/uncore-20261019/` | 0.04 MB | keep | Cited in notebook 06 text and `06_COUNTERS.md`. |
| `data/probes/uncore-cache-20261020/` | 0.01 MB | keep | `claims.py` reads its `node.txt`; `cache_probe.sbatch` stages its scripts. |
| `data/probes/uncore-cache-20261031/` | 0.22 MB | keep | `uncore.py` event identities; notebook 06; `cacheprobe.py`. |

## Raw data

Every directory below is **keep**. Every `cache/` and `flat/` campaign is read by `hwbench.process` regardless of
pinning; "Pinned in" is the `configs/analysis.json` (or `bandwidth_search.json`) key; "Claim" = the campaign ID appears in
`docs/SCIENTIFIC_CLAIMS.md`. Raw `.gitkeep` files are not listed (raw data is never edited).
Totals (tracked): `bandwidth_search` 71.63 MB / 690 files, `cache` 187.88 MB / 4,031, `flat` 97.27 MB / 3,715,
`nocap` 12.88 MB / 139, `streamgap` 2.72 MB / 583.

| Campaign | du -sh | Tracked MB / files | Pinned in | Claim | Class and what it backs |
| --- | --- | --- | --- | --- | --- |
| `bandwidth_search/flat-bandwidth-search-20261101T112108Z` | 70M | 71.63 / 690 | bandwidth_search.json | Y | keep: notebook 07 (`hwbench.bandwidth_search`), claim rows on socket scaling and HBM plateau |
| `cache/20260921T173410Z` | 3.3M | 1.80 / 825 | — | — | keep: September schema-1.0 archive, rejected `int8_out_of_scope` (03_METHODS); 1,911 rows in measurements.csv together with its Flat twin |
| `cache/cache-bandwidth2-20261011T230639Z` | 1.2M | 1.01 / 82 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-cachefill-20261012T204706Z` | 1.1M | 1.06 / 45 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-copy-20261015T203306Z` | 932K | 0.91 / 19 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-counted-20261012T204644Z` | 1.0M | 0.98 / 33 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-gemm-20261012T063700Z` | 1.6M | 1.43 / 117 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-gemm-20261012T073817Z` | 852K | 0.83 / 20 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-hierarchy-20261012T062600Z` | 1.2M | 1.08 / 67 | earlier_kernel_campaigns.cache | — | keep: pinned |
| `cache/cache-hierarchy-20261015T203411Z` | 1.3M | 1.23 / 67 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-isa-20261011T225344Z` | 1.7M | 1.19 / 176 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-repeat-20261012T204710Z` | 920K | 0.90 / 22 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-repeat-20261012T204716Z` | 920K | 0.90 / 22 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-repeat-20261012T204722Z` | 920K | 0.90 / 22 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-span-20261012T075002Z` | 1.1M | 0.92 / 64 | extended_campaigns.cache | — | keep: pinned |
| `cache/cache-thesis-20261011T180757Z` | 1.3M | 0.91 / 168 | — | — | keep: unpinned early Oct-11 attempt (510 rows in measurements.csv) |
| `cache/cache-thesis-20261011T182046Z` | 424K | 0.41 / 13 | — | — | keep: unpinned early Oct-11 attempt (25 rows) |
| `cache/cache-thesis-20261011T182120Z` | 1.3M | 0.91 / 161 | benchmark_campaigns.cache | — | keep: pinned |
| `cache/cache-thesis-20261011T182359Z` | 1.0M | 0.74 / 112 | primary_campaigns.cache | — | keep: pinned |
| `cache/cache-thesis-20261011T183752Z` | 992K | 0.60 / 114 | supersede.cache | — | keep: pinned |
| `cache/cache-uatlas-20261020T201706Z` | 17M | 17.74 / 143 | — | — | keep: superseded by `cache-uatlas-20261031T192329Z` (Oct-31 base-counter atlas); unpinned, backs no claim, 320 rows in measurements.csv |
| `cache/cache-uatlas-20261031T192329Z` | 28M | 29.21 / 208 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-ucachelat-20261031T182146Z` | 8.6M | 9.01 / 30 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ucachelat-20261031T192333Z` | 8.3M | 8.65 / 30 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-ucacherep-20261031T182148Z` | 1.8M | 1.84 / 33 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ucacherep-20261031T182150Z` | 1.8M | 1.85 / 33 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ucacherep-20261031T182153Z` | 1.8M | 1.84 / 33 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ucacherep-20261031T191037Z` | 1.2M | 1.19 / 26 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ucacherep-20261031T191048Z` | 1.8M | 1.84 / 32 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ucacherep-20261031T191050Z` | 1.2M | 1.19 / 27 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ucacherep-20261031T191726Z` | 1.7M | 1.71 / 32 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ucacherep-20261031T192313Z` | 1.7M | 1.71 / 33 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-ucacherep-20261031T192317Z` | 1.7M | 1.72 / 33 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-ucacherep-20261031T192321Z` | 1.7M | 1.71 / 33 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-ucapacity-20261020T201654Z` | 2.6M | 2.55 / 74 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-ucapacity-20261031T182139Z` | 6.3M | 6.39 / 105 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ucapacity-20261031T192305Z` | 5.3M | 5.35 / 105 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-udual-20261031T192325Z` | 15M | 15.20 / 110 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-ugemm-20261031T182142Z` | 4.9M | 5.07 / 64 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ugemm-20261031T192309Z` | 4.3M | 4.41 / 64 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-ugemmconv-20261020T201700Z` | 6.6M | 6.81 / 109 | uncore_campaigns.cache | — | keep: pinned |
| `cache/cache-uidle-20261031T182137Z` | 7.0M | 7.29 / 30 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-uidle-20261031T183031Z` | 2.2M | 2.23 / 25 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-uidle-20261031T192300Z` | 6.1M | 6.32 / 30 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-uidle-20261031T200541Z` | 11M | 11.63 / 24 | uncore_campaigns.cache | Y | keep: pinned |
| `cache/cache-usmoke-20261020T201408Z` | 1.2M | 1.19 / 42 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-usmoke-20261031T181017Z` | 1.8M | 1.80 / 49 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-usmoke-20261031T190809Z` | 1.8M | 1.79 / 48 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-usmoke-20261031T190810Z` | 1.2M | 1.18 / 43 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-usmoke-20261031T191727Z` | 1.7M | 1.63 / 48 | session_probe_campaigns.cache | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `cache/cache-ustreams-20261020T201649Z` | 1.9M | 1.94 / 42 | uncore_campaigns.cache | — | keep: pinned |
| `cache/cache-ustreams-20261020T202516Z` | 1.7M | 1.74 / 47 | uncore_campaigns.cache | — | keep: pinned |
| `cache/cache-usweep-20261020T201711Z` | 2.6M | 2.58 / 74 | uncore_campaigns.cache | — | keep: pinned |
| `cache/cache-xcheck-20261012T065205Z` | 872K | 0.84 / 22 | extended_campaigns.cache | — | keep: pinned |
| `flat/20260921T173410Z` | 2.5M | 1.73 / 528 | — | — | keep: September schema-1.0 archive (03_METHODS); holds `direct.err`, the Flat staging failures VALIDATION.md cites; no platform.json/hardware.asm, so no claim reads it |
| `flat/flat-bandwidth2-20261011T230637Z` | 1.4M | 1.10 / 125 | extended_campaigns.flat | Y | keep: pinned |
| `flat/flat-chains-20261012T205216Z` | 904K | 0.88 / 19 | extended_campaigns.flat | Y | keep: pinned |
| `flat/flat-copy-20261015T201337Z` | 972K | 0.95 / 23 | extended_campaigns.flat | — | keep: pinned |
| `flat/flat-counted-20261012T204737Z` | 1.1M | 1.03 / 38 | extended_campaigns.flat | — | keep: pinned |
| `flat/flat-flatfar-20261016T121759Z` | 956K | 0.93 / 21 | extended_campaigns.flat | Y | keep: pinned |
| `flat/flat-gemm-20261012T063829Z` | 2.4M | 2.09 / 222 | extended_campaigns.flat | — | keep: pinned |
| `flat/flat-gemmconv-20261016T111248Z` | 1.4M | 1.34 / 68 | extended_campaigns.flat | — | keep: pinned |
| `flat/flat-gemmvalid-20261012T211909Z` | 1.9M | 1.76 / 122 | extended_campaigns.flat | Y | keep: pinned |
| `flat/flat-hierarchy-20261012T062515Z` | 1.6M | 1.39 / 119 | earlier_kernel_campaigns.flat | — | keep: pinned |
| `flat/flat-hierarchy-20261015T201637Z` | 1.7M | 1.60 / 119 | extended_campaigns.flat | Y | keep: pinned |
| `flat/flat-isa-20261011T225342Z` | 1.7M | 1.21 / 175 | extended_campaigns.flat | Y | keep: pinned |
| `flat/flat-loadedlat-20261016T124007Z` | 1.7M | 1.10 / 195 | extended_campaigns.flat | Y | keep: pinned |
| `flat/flat-remotehbm-20261012T215047Z` | 1.3M | 1.26 / 73 | extended_campaigns.flat | Y | keep: pinned |
| `flat/flat-repeat-20261012T210235Z` | 940K | 0.91 / 23 | extended_campaigns.flat | — | keep: pinned |
| `flat/flat-repeat-20261012T210817Z` | 936K | 0.91 / 23 | extended_campaigns.flat | — | keep: pinned |
| `flat/flat-repeat-20261012T211328Z` | 936K | 0.91 / 23 | extended_campaigns.flat | — | keep: pinned |
| `flat/flat-span-20261012T073217Z` | 1.0M | 0.96 / 39 | extended_campaigns.flat | Y | keep: pinned |
| `flat/flat-sweep12-20261012T205655Z` | 1.0M | 1.03 / 39 | extended_campaigns.flat | — | keep: pinned |
| `flat/flat-thesis-20261011T180753Z` | 1.6M | 0.99 / 233 | — | — | keep: unpinned earlier Oct-11 Flat launch, superseded by the pinned `flat-thesis-20261011T182042Z`, `182357Z` and `183750Z` (625 rows in measurements.csv) |
| `flat/flat-thesis-20261011T182042Z` | 1.3M | 0.90 / 160 | benchmark_campaigns.flat | — | keep: pinned |
| `flat/flat-thesis-20261011T182357Z` | 1.3M | 0.83 / 177 | primary_campaigns.flat | — | keep: pinned |
| `flat/flat-thesis-20261011T183750Z` | 1.2M | 0.66 / 171 | supersede.flat | — | keep: pinned |
| `flat/flat-uatlas-20261020T204045Z` | 7.1M | 7.20 / 142 | uncore_campaigns.flat | Y | keep: pinned |
| `flat/flat-udual-20261031T182202Z` | 14M | 14.75 / 109 | uncore_campaigns.flat | Y | keep: pinned |
| `flat/flat-ugemm-20261019T210858Z` | 2.4M | 2.37 / 46 | uncore_campaigns.flat | — | keep: pinned |
| `flat/flat-ugemmconv-20261020T201733Z` | 8.3M | 8.34 / 170 | uncore_campaigns.flat | Y | keep: pinned |
| `flat/flat-uidle-20261031T180522Z` | 6.1M | 6.29 / 29 | session_probe_campaigns.flat | — | keep: pinned; session-perturbation evidence (06_COUNTERS) |
| `flat/flat-uidle-20261031T200539Z` | 11M | 11.55 / 23 | uncore_campaigns.flat | Y | keep: pinned |
| `flat/flat-uloaded-20261019T211812Z` | 5.3M | 4.87 / 197 | uncore_campaigns.flat | Y | keep: pinned |
| `flat/flat-uremote-20261019T205814Z` | 5.7M | 5.86 / 41 | uncore_campaigns.flat | Y | keep: pinned |
| `flat/flat-usmoke-20261020T201307Z` | 1.7M | 1.69 / 47 | uncore_campaigns.flat | — | keep: pinned |
| `flat/flat-ustreams-20261019T205225Z` | 3.6M | 3.57 / 79 | uncore_campaigns.flat | Y | keep: pinned |
| `flat/flat-usweep-20261020T210357Z` | 3.4M | 3.45 / 73 | uncore_campaigns.flat | Y | keep: pinned |
| `flat/flat-xcheck-20261012T074951Z` | 892K | 0.85 / 23 | extended_campaigns.flat | — | keep: pinned |
| `nocap/flat-nocap_e6-20261209T121515Z` | 1.1M | 0.97 / 91 | — | — | keep: December E6 replica (NODE14_NOCAP); `tests/test_topology.py` reads its topology.json |
| `nocap/flat-nocap_probe-20261209T111816Z` | 64K | 0.05 / 5 | — | — | keep: December node-state probe (NODE14_NOCAP); Quadrant topology source for the two-mode fixtures |
| `nocap/flat-nocap_smoke-20261209T120159Z` | 11M | 11.86 / 43 | — | — | keep: December smoke block (NODE14_NOCAP) |
| `streamgap/flat-streamgap-20261016T132035Z` | 620K | 0.42 / 156 | — | Y | keep: E0–E3, STREAM-gap claim row; `analysis/nocap` reads its node_state.txt |
| `streamgap/flat-streamgap_e4-20261016T132755Z` | 188K | 0.13 / 36 | — | Y | keep: E4, STREAM-gap claim row |
| `streamgap/flat-streamgap_e5-20261016T135914Z` | 172K | 0.10 / 38 | — | Y | keep: E5, STREAM-gap claim row |
| `streamgap/flat-streamgap_e6-20261019T212743Z` | 812K | 0.73 / 51 | data_pattern_campaign | Y | keep: `data_pattern_campaign`, read by `report.data_pattern_counters` (notebooks 00, 06); `tests/test_nocap.py` |
| `streamgap/flat-streamgap_e7-20261101T100644Z` | 784K | 0.47 / 191 | — | — | keep: E7, cited by label in the STREAM-gap claim row and STREAMGAP.md |
| `streamgap/flat-streamgap_e7c-20261101T103151Z` | 1.0M | 0.87 / 111 | — | Y | keep: E7c, HBM plateau claim row; `tests/test_nocap.py`, nocap baseline |

Considered and not proposed (they back no claim and no pinned entry, but `hwbench.process` reads them, so removing them
changes `measurements.csv`, `selection_audit.csv`, `summary.csv`, `validation.json` and every notebook that loads the full
table; `VALIDATION.md` and `03_METHODS_AND_DATA.md` also say these attempts are kept on purpose):
`cache-uatlas-20261020T201706Z` (17.74 MB, superseded by `cache-uatlas-20261031T192329Z`), the two September
`20260921T173410Z` archives (3.53 MB), `flat-thesis-20261011T180753Z`, `cache-thesis-20261011T180757Z`,
`cache-thesis-20261011T182046Z` (2.31 MB). Together 23.58 MB tracked. Only with an explicitly approved change of the
Quadrant outputs.

## Proposed removals

| ID | Path | Tracked files | Bytes | What breaks or must change with it |
| --- | --- | --- | --- | --- |
| R1 | `benchmarks/legacy/` | 4 | 14,829 | Nothing (identical copies in four pinned raw snapshots). |
| R2 | `scripts/finish_bandwidth_search.py` | 1 | 4,058 | Paragraph in `docs/BANDWIDTH_CONFIGURATION_STUDY.md` (lines 74–79). `followup.json` stays unless also approved. |
| R3 | `logs/.gitkeep` | 1 | 1 | Remove `logs/*` and `!logs/.gitkeep` from `.gitignore`. |
| R4 | `figures/.gitkeep`, `data/processed/.gitkeep` | 2 | 2 | Nothing. |
| R5 | dead functions without tests (11, listed under src/hwbench) | 0 | 257 lines | Possibly now-unused imports in `analysis.py`/`report.py` (ruff `F401`). No output changes (no notebook calls them). |
| R6 | dead-but-tested functions (5) and the tests that only exercise them | 0 | 202 lines + tests | Test count drops (two tests and parts of two others); keep the socket-matching assertion if it can be expressed otherwise. |
| | **Total files** | **8** | **18,890 (0.019 MB)** | |

## Merges

| ID | Source | Target | What moves |
| --- | --- | --- | --- |
| M1 | `docs/04_ANALYSIS_AND_RESULTS.md` | `notebooks/README.md` and `docs/THESIS_FIGURES_AND_TABLES.md` | Notebook-to-evidence table into `notebooks/README.md` (merge with its reading order); the sentence on where shared code lives and on `configs/artifacts.json` into `THESIS_FIGURES_AND_TABLES.md`. Update links in `README.md`, `docs/README.md`; drop the `docs/04_ANALYSIS_AND_RESULTS.md` entry of `STALE` in `tests/test_review_20261016.py` (or point it at the target). |
| M2 | `docs/STATUS.md` and `docs/FINAL_READINESS.md` | `docs/README.md` (state table) and `docs/FINAL_RESEARCH_SUMMARY.md` (readiness/reproducibility closing section) | Status table (October, October 31, STREAMGAP, November, plus a December line pointing to `NODE14_NOCAP.md`) into the docs index; Ready/Qualified/Reproducibility bullets into the summary, with the verification numbers re-derived (tests, warnings, pairs) instead of copied. |
| M3 | `docs/EXPERIMENTAL_GAP_PLAN.md` | `docs/FINAL_RESEARCH_SUMMARY.md` (open questions) | Keep only what is still open: the real-weights data-pattern test and the remote-HBM requester question; record that the PL1 experiment was tried in December and the PL1 could not be changed (`NODE14_NOCAP.md`). Drop the "completed" table (it repeats `SCIENTIFIC_CLAIMS.md`). |
| M4 | `docs/MEASUREMENT_GAPS_PLAN_2026-10-31.md` | `docs/archive/` (unchanged content) | Move; fix its relative links; list it in the archive row of `docs/README.md`. |
| M5 | `README.md` "Execution rules" section | `docs/02_RUN_AND_RETRIEVE.md` | The README paragraph repeats 02's execution rules; leave one link in the README (done as part of the two-mode README rewrite). Also fix "six notebooks" in 02. |

Paths that must not change during merges: `docs/FINAL_RESEARCH_SUMMARY.md` and `docs/STREAMGAP.md` are linked from
notebook text generated by `scripts/build_notebooks.py`; renaming them changes notebooks 00, 01 and 06.

## Decisions for Lucian

- **R1** Remove `benchmarks/legacy/` (4 files, 14,829 B; identical copies stay in the raw source snapshots). Decision: approved 2026-12-12, applied in `15a514f`
- **R2** Remove `scripts/finish_bandwidth_search.py` and its doc paragraph (4,058 B). Sub-decision: also remove `data/processed/bandwidth_search/followup.json` (294 B)? Decision: approved 2026-12-12, applied in `5ff4bb5`; sub-decision approved, `followup.json` removed in `f14c165`
- **R3** Remove `logs/.gitkeep` and the two `logs/` lines of `.gitignore`. Decision: approved 2026-12-12, applied in `312ac32`
- **R4** Remove `figures/.gitkeep` and `data/processed/.gitkeep`. Decision: approved 2026-12-12, applied in `d442aab`
- **R5** Remove the 11 dead functions without tests (257 lines). Decision: approved 2026-12-12, applied in `18ed450`
- **R6** Remove the 5 dead-but-tested functions (202 lines) and the tests that only exercise them. Decision: approved 2026-12-12, applied in `5e7b838`
- **M1** Fold `docs/04_ANALYSIS_AND_RESULTS.md` into `notebooks/README.md` / `THESIS_FIGURES_AND_TABLES.md`, adjust the `STALE` test. Decision: approved 2026-12-12, applied in `99f9f59`
- **M2** Fold `docs/STATUS.md` and `docs/FINAL_READINESS.md` into `docs/README.md` / `FINAL_RESEARCH_SUMMARY.md`. Decision: approved 2026-12-12, applied in `c5c2c45` and `91619cd`
- **M3** Fold the open items of `docs/EXPERIMENTAL_GAP_PLAN.md` into `FINAL_RESEARCH_SUMMARY.md`, drop the rest. Decision: approved 2026-12-12, applied in `26ab8e4`
- **M4** Move `docs/MEASUREMENT_GAPS_PLAN_2026-10-31.md` to `docs/archive/`. Decision: approved 2026-12-12, applied in `9e04a83`
- **M5** Move the README's execution rules into `docs/02_RUN_AND_RETRIEVE.md`. Superseded: the README update of the two-mode work rewrote those rules for the current Slurm-only path and links `docs/02`. No patch.

- **X1** Fix the stale statements and complete the documentation indexes listed under "Other findings". Decision: approved 2026-12-12, applied in `b559f02`
- **R7** *(found while preparing the patches)* `analysis.compute_scaling` and its helper `_trace` have no caller either
  (the name also occurs as a notes value, which hid it from the first search). Not in a patch. Decision: approved 2026-12-13,
  applied in `8dd886f`, together with `COLORS`, `LABELS` and the `make_subplots` import that only these functions used

### Prepared patches

Every item above except M5 is prepared as one commit, in the order R3, R4, R1, R2, R2b, R5, R6, M4, M2, M3, M1, X1, plus
an M2 follow-up that keeps the verification line free of a fixed notebook and test count. They are exported as numbered
patches outside the repository, next to the campaign brief (`cleanup-patches/`, with a README mapping each patch to its
item). Each was checked after its own commit, on top of the two-mode work: `pytest -q` green, `scripts/make_analysis.sh`
exits 0, every processed table, notebook and PNG byte-identical to the committed files, and the SVGs identical after
replacing Plotly's random ids. Dependencies: R6 needs R5; M2 needs M4; M3 needs M2; X1 needs M4, M2 and M1; the M2
follow-up needs M2. Approved items are applied with `git am`, one commit per item. All thirteen were approved and
applied on 2026-12-12; R7 was approved and applied directly on 2026-12-13.

## Determinism baseline

Run of `bash scripts/make_analysis.sh` on a copy of the worktree at `522718c` (no `.git`), local, 2026-12-12:

- Needs `HW_BENCH_PYTHON` pointing to a Python with the analysis requirements (the script defaults to `<repo>/.venv/bin/python`,
  which this worktree does not have), a `python3` Jupyter kernel, Kaleido 1.x and a local Chrome/Chromium for static
  export. Network is not needed.
- Steps: `scrub_raw.py --check` (0 files need scrubbing), `hwbench.process`, `hwbench.validate`, `hwbench.analysis`
  (7 thesis tables), `build_notebooks.py`, `execute_notebooks.py` (8 notebooks), `check_artifacts.py --clean-retired`
  (verified 41 SVG/PNG pairs; no retired file existed). Exit 0, 3 min 50 s wall time.
- Outputs it rewrites: `data/processed/{measurements.csv, selection_audit.csv, summary.csv, validation.json}`,
  `data/processed/thesis/*.csv` (11), `data/processed/bandwidth_search/*.csv` (6), `notebooks/0*.ipynb` (8),
  `figures/*/*.{svg,png}` (82). It writes no file that is not tracked.
- Compared with the committed files (`cmp`):
  - **Byte-identical:** the 21 rewritten `data/processed` files, all 8 notebooks, all 41 PNGs.
  - **Different:** all 41 SVGs. The only differences are Plotly's random per-render identifiers: the 6-hex uid in
    `defs-`, `clip…`, `trace…`, `legend…`, `topdefs-` ids and the `p<hex>-<hex>-<n>` ids of pattern fills (bar hatching in
    `00_master_analysis/placement.svg`). After replacing those ids with a placeholder, all 41 SVGs are identical.
- Comparison rule for the cleanup commits: `cmp` on everything except `figures/**/*.svg`; for SVGs, compare after
  normalising with
  `(?<=defs-)[0-9a-f]{6}|(?<=clip)[0-9a-f]{6}|(?<=trace)[0-9a-f]{6}|(?<=legend)[0-9a-f]{6}|(?<=topdefs-)[0-9a-f]{6}|(?<=-)[0-9a-f]{6}(?=["\s)])|(?<=\bp)[0-9a-f]{6}-[0-9a-f]{6}(?=-\d)`
  replaced by a constant. Do not commit regenerated SVGs whose only change is these ids (restore them with
  `git checkout -- figures`).
- `followup.json` is not written by the pipeline. `validation.json` pins the SHA-256 of `measurements.csv` and of
  `configs/analysis.json`: any byte change to either (including whitespace) changes `validation.json` and makes the
  notebooks refuse stale data until the pipeline is rerun.
- Commits after the baseline (`2a707d1`, `8371fed`) change `claims.py` (HMAT claims now read the first Quadrant Flat
  record); rerun the baseline before the first cleanup commit.

## Other findings

- `src/hwbench/claims.py` (`platform_caveats`) cites `configs/nocap.json` in a comment; that file does not exist (the
  December campaigns have no manifest; `data/raw/nocap` is skipped by path).
- Stale statements: `docs/02_RUN_AND_RETRIEVE.md` "the six notebooks" (eight); `docs/FINAL_READINESS.md` "245 tests"
  (293 at the start of this work); `README.md` badge "Python 3.9+" while analysis needs 3.11 (cluster side 3.9 is correct);
  `configs/cresco8.env.example` says Flat runs over SSH outside Slurm (December runs use exclusive Slurm allocations);
  `docs/NODE14_NOCAP.md` section 1.5 still reads "awaiting approval".
- Index gaps: `README.md` "Documentation" omits `STREAMGAP.md`, `06_COUNTERS.md`, `NODE14_NOCAP.md`,
  `BANDWIDTH_CONFIGURATION_STUDY.md`; `docs/README.md` omits `NODE14_NOCAP.md`, `BANDWIDTH_CONFIGURATION_STUDY.md`,
  `SCIENTIFIC_CLAIMS.md`, `THESIS_FIGURES_AND_TABLES.md`. No broken relative links in any tracked Markdown file.
- Tests that read data directly: `test_nocap.py` (STREAMGAP E6/E7c records, `flat-ustreams` topology), `test_topology.py`
  (`flat-nocap_e6` topology), `test_disasm.py` (`flat-chains`, `flat-xcheck` disassembly), `test_claims.py`
  (`data/probes/counters-*`, any Flat `hardware.asm`), `test_scrub_raw.py` (all of `data/raw`), and several tests read
  `data/processed/measurements.csv` / `thesis/knees.csv`. `test_review_20261016.py` reads eight doc files (`STALE`), so
  renaming or folding `04_ANALYSIS_AND_RESULTS.md`, `VALIDATION.md`, `06_COUNTERS.md`, `03_METHODS_AND_DATA.md`,
  `docs/README.md` or `archive/STATUS_2026-10-12.md` needs that list updated.
