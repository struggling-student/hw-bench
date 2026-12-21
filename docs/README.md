# HW Bench documentation

Start with the [final hardware characterization](FINAL_RESEARCH_SUMMARY.md), which closes with the open questions (the former gap plan) and the readiness assessment. The [claims matrix](SCIENTIFIC_CLAIMS.md) and [final figure and table selection](THESIS_FIGURES_AND_TABLES.md) complete the final research artifacts. The [status](#status) below gives the state of each campaign family.


| Guide | Purpose |
| --- | --- |
| [01 — Scope and topology](01_SCOPE_AND_TOPOLOGY.md) | What this repository measures, Flat versus Cache Mode, and the discovered socket/NUMA mapping. |
| [Two memory modes](TWO_MODES.md) | Quadrant against SNC4 under one protocol: questions, frozen predictions, blocks and stop conditions; every launch in [the dry run](two_modes_dry_run.txt). The SNC4 side has run; the Quadrant side was not rerun. |
| [SNC4 findings](SNC4_FINDINGS.md) | What the December SNC4 campaign found, ordered by certainty, with the Quadrant runs still needed. See also the [campaign log](SNC4_CAMPAIGN_LOG.md), the [proposed thesis changes](SNC4_PROPOSED_THESIS_CHANGES.md) and the [slides](../reports/snc4_vs_quadrant/). |
| [HBM ceiling verdict](HBM_CEILING_VERDICT.md) | Why one Quadrant socket stays near 540 GB/s, and why raising the uncore minimum does not help. See also the [measurements](HBM_CEILING.md), the [log](HBM_CEILING_LOG.md), the [review](HBM_CEILING_REVIEW.md), the [proposed thesis changes](HBM_CEILING_PROPOSED_THESIS_CHANGES.md) and the [administrator note](NODE14_ADMIN_NOTE.md). |
| [Cleanup plan](CLEANUP_PLAN.md) | Inventory of every area with the proposed removals and merges, and the decision on each. |
| [02 — Run and retrieve](02_RUN_AND_RETRIEVE.md) | Dependencies, site configuration, compute-node execution, and local retrieval. |
| [03 — Methods and data](03_METHODS_AND_DATA.md) | Kernel definitions, working sets, affinity, normalization, statistics, and Roofline equations. |
| [Notebook guide](../notebooks/README.md) | Reading order of the notebooks and the evidence each one holds (formerly `04_ANALYSIS_AND_RESULTS.md`). |
| [Claims matrix](SCIENTIFIC_CLAIMS.md) | Evidence matrix: each claim with its scope and the campaigns behind it. |
| [Figure and table selection](THESIS_FIGURES_AND_TABLES.md) | Thesis figures F1–F6 and tables T1–T3: captions, code paths and exact sources. |
| [Validation appendix](VALIDATION.md) | Preserved failed/superseded runs and the explicit acceptance rules. |
| [Triad gap](STREAMGAP.md) | Why the Flat HBM Triad is below the published STREAM Triad: unmodified STREAM on this node, array size, kernel variants, data pattern. |
| [06 — Hardware counters](06_COUNTERS.md) | Which counters work without privileges (instructions, reference cycles, DRAM read and write lines), how they were validated, and what needs an administrator. |
| [Bandwidth configuration study](BANDWIDTH_CONFIGURATION_STUDY.md) | November Flat read search behind notebook 07: design, submission, retrieval and acceptance. |
| [Node 14 after the December reconfiguration](NODE14_NOCAP.md) | December node-state check, capped baseline and E6 replica under the unchanged 350 W PL1. |
| [Archive](archive/) | Process documents kept for the record: the two scientific reviews (2026-10-12 and 2026-10-16, source of the item IDs C1–C10, M1–M3, R1–R3, U1–U4), the status report of the first review, the run plan with the recipe of every follow-up campaign part (`05_FOLLOW_UP_RUNS.md`), and the executed October 31 measurement plan (`MEASUREMENT_GAPS_PLAN_2026-10-31.md`, Phase A and B; results in [06 — Hardware counters](06_COUNTERS.md)). |
| [Current status](#status) | Current campaign state (below) and links to the final research artifacts. |

The local raw archives, processed datasets and generated notebooks can be rebuilt with `scripts/make_analysis.sh`. See the [repository guide](../README.md) for dependencies and the [validation appendix](VALIDATION.md) for accepted and excluded records.

## Status

The archived campaigns are sufficient for the scoped hardware chapter.

| Evidence | State |
| --- | --- |
| October baseline and follow-ups | Primary, extended and counted runs selected by [analysis policy](../configs/analysis.json). The validation report and selection audit retain warnings, superseded sources and exclusions. |
| October 31 Cache and energy campaigns | Complete. Base controller events give effective lookup bytes and DDR fills. Kept comparison launches document the intrusive tag-event session. Idle and dual-socket energy controls are present. |
| STREAMGAP E0–E7c | Complete. Raw controls and scripts support the throughput, data pattern, timing, traffic and power comparisons in [STREAMGAP](STREAMGAP.md). |
| November Flat read search | Complete. `flat-bandwidth-search-20261101T112108Z` contains 342 accepted launches across 114 configurations in one exclusive allocation. [Study notes](BANDWIDTH_CONFIGURATION_STUDY.md) and [notebook 07](../notebooks/07_bandwidth_configuration.ipynb) describe the observed ranges. |
| December node-14 re-check | Stopped after the `smoke` and `e6` blocks (2026-12-09): PL1 is still 350 W, enabled and locked, and the HBM read stays at the capped operating point. The campaigns under `data/raw/nocap/` are outside the October/November selection and change no thesis-facing result. See [Node 14 after the December reconfiguration](NODE14_NOCAP.md). |
| December HBM ceiling, node 14 (Quadrant) | Complete, 2026-12-13 and 2026-12-14. Under the locked 350 W PL1 no lever available to us moves a fixed workload by more than 5%, and the 2.0 GHz uncore minimum is overridden under load. The thesis changes are proposed, not applied. See the [verdict](HBM_CEILING_VERDICT.md). |
| December SNC4 campaign, node 13 | Complete, 2026-12-13 and 2026-12-14: 13 result blocks, 753 of 753 launches accepted. The Quadrant references come from node 14, so mode and node are not separable. The thesis changes are proposed, not applied. See the [findings](SNC4_FINDINGS.md). |
| Additional cluster measurements | None blocking under the final thesis scope. Optional follow-ups are in the [open questions](FINAL_RESEARCH_SUMMARY.md#open-questions). |

The [October 31 plan](archive/MEASUREMENT_GAPS_PLAN_2026-10-31.md), [earlier reviews](archive/) and [validation history](VALIDATION.md) document the development sequence and earlier failed or superseded attempts.
