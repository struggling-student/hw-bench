# Independent review of the HBM ceiling campaign, and how each point was resolved

*Reviewer: a fresh-context reviewer given only the repository at `3c39179` (data, analysis code, outputs, the
documents), read-only, with no cluster access. It recomputed values from `records/*.json` with its own parser and
read the SNC4 values from node 13's own reduction on the SNC4 campaign branch. Below: each finding in short, how it
was checked here, and the resolution. Every finding was verified against the files before acting.*

**Confirmed by the reviewer without change:**
- `levers.csv` rebuilds from raw.
- The headline useful rates match an independent parser: 610.7, 543.1, 539.2, 1,092.0, 1,237.4.
- The SNC4 Copy constants match node 13's reduction.
- The MSR decode is correct.
- 14 COMPLETED jobs, no reruns.
- The prediction tables are unchanged since freezing, except the phase-2 header time, corrected to the commit time.

| # | Severity | Finding (short) | Checked here | Resolution |
| ---: | --- | --- | --- | --- |
| 1 | blocking | "Bandwidth is proportional to the uncore clock" and "all points within ±5% of the line" are overstated. Burst κ is off the launch line, κ depends on the core clock at fixed uncore, and the line holds for 56 cores only. | Confirmed in part: against their *own* κ, 90% (read) and 96% (Copy) of burst intervals are within ±5%, but burst κ is 4–5% below launch κ. At fixed uncore κ rises +5% (constants) / +2% (random) as the cores slow. 28-core κ is 187. | VERDICT, §3.2 and the thesis proposal now say "nearly in proportion, at 56 cores only", give the fraction within ±5% per point set, and state the three ways κ varies. The 2.5 GHz value became a model range that includes the flatter burst lines (`model.estimate`). |
| 2 | blocking | The uncertainty bands are not uncertainties. They were inconsistent between documents, fit forms were chosen selectively, launch least squares pooled data patterns, and Copy's spread was applied to reads. | Confirmed: launch least squares within one pattern spans 0.07–0.16 GHz (slopes 132 and 475). | One range everywhere, the **model range** (spread between model forms, labelled as such): read 766–869, Copy 861–926 (gap rows 857–921 use the same-block Copy point). Least squares only where points span ≥ 0.3 GHz, i.e. the burst sets, fitted per data pattern. Each family carries its own ratio. The 5–95% κ bracket is labelled as point dispersion. Not done: a bootstrap over configurations, because the model-form spread is wider than any sampling band here. |
| 3 | major | The concurrency figure (756) sits below the extrapolation, and the 42–44 lines applied a latency measured with 55 streamers to 28 cores. | Confirmed. | The 756 GB/s figure is presented as a second, independent estimate for reads, at the bottom of the clock model's range. The latency caveat is stated (28-core latency not measured). The text gives the latency (≤ 182 ns) that 869 would need. |
| 4 | major | SNC4 is not "at the same 350 W". Node 13 runs at 363 W with slower cores and EPB 6; the read constant is a q3 case, not q1; the +27% attribution is wrong. | Confirmed from node 13's `cases.csv`: q3 spread case 691.4 at 1.737 GHz, 363 W, Bzy 1,427. Its anchors read 697–699 (κ ≈ 406). | `gap.py` labels the case correctly, with campaign, power and the anchor note. The SNC4 step is labelled "measured, other node, confounded", with the low end widened by up to 5% for the core-clock effect. The admin note splits the read +27% into uncore clock and κ. "Same 350 W" is removed everywhere. |
| 5 | major | The gap bridge is order-dependent, mixes blocks, and the headline dropped Copy-shaped traffic. | Confirmed: traffic × 1.06–1.20, mode × 1.14–1.29, clock × 1.39–1.62 over the six orders. | `gap.orderings` and `gap_orderings.csv` give every order. Steps 1–2 come from one block (`mix`). The headline says SNC4 *and* Copy-shaped traffic *and* a 2.1–2.4 GHz uncore are needed, "in every model form". |
| 6 | major | Reduction bug in the two-process blocks: the 2 s skip was counted from perf start (5 s before the kernels), the steady window held the over-PL1 start, and the floor plus median inflated values. | Confirmed: offset 5.00 s in every `heat` and `tiers` launch (0.02–0.5 s elsewhere). The floor plus median inflated split d8 ctrl from 536 to 554 and package power from 349 to 363 W. | `launches.py` anchors the window to the kernels' span from `.launch_epoch`, keeps every interval when that span is known, and reports time-weighted means. All tables were regenerated; see `HBM_CEILING.md` §2.12. Two prediction evaluations flip to miss. Useful GB/s and all useful-byte verdicts are unchanged; `mix` 2 : 1 NT random moves from "useful only" to "moves". Tests were added. |
| 7 | major | "The PCU gives the over-PL1 headroom to the cores" is generalised from the burst block. | Confirmed: in the first 1.5 s of back-to-back launches the uncore rises by more than 0.05 GHz in 23 of 48 56-core configurations. | Stated as history-dependent in VERDICT, §2.5 and the admin note. The core-clock effect is quoted for both data patterns (+7% / +2%). |
| 8 | major | The admin note's gains lacked a basis. Request 1's range stopped at 2.0 GHz while the test goes to 2.2; the Copy baseline used constants; request 2's "+10%" was unmeasured; the launch count was wrong (161); the power range contradicted the tiers table. | Confirmed: 174 launches, 173 at ≥ 99% clipping, one at 91%. | Gains are now given per setting from the model range, with the concurrency estimate noted where they exceed it. Copy uses random data. Request 2 is "unmeasured, indication +2% to +7%", and caps below 1.6 GHz are outside the data. Counts and power values are corrected (348–350 W after the reduction fix). |
| 9 | minor | Reference lines were mislabelled as controller-side, the HMAT match was used as corroboration, and "devices not the bound below 1.2 TB/s" had no basis. | Confirmed. | Each reference is labelled by source and counting basis. "Equals HMAT" is removed, and the thesis proposal says explicitly not to present it as corroboration. The 1.2 TB/s claim is removed. |
| 10 | minor | VERDICT numbers did not match the data (527 was a median-pass rate, Dec/Oct +2.7%, useful vs controller "1–2%", κ written three ways). | Confirmed. | Corrected: one socket read 535–543 useful, Dec/Oct −2% to +2.7%, useful vs controller "within 3%". §2.4 now gives useful rather than median-pass rates. κ is 347 / 370 for the launch fits and 348 / 368 where one `mix` configuration is meant. |
| 11 | minor | The scorecard mixed metrics, understated the misses, and silently excluded 2 rows. | Confirmed. | §4 scores phase 1 under both reductions (14 / 20 and 13 / 20) and phase 2 as 12 / 32 of 34 after the two flips, names the 2 unscored rows, and lists the large misses. |
| 12 | minor | The model point selection was post hoc; §3.1 omitted `mix_k3nt_const` ("controller only"). | Confirmed. | The selection is declared post hoc in §3.2, and `mix_k3nt_const` is listed in §3.1. |
| 13 | minor | The tests did not cover the risky parts. | Confirmed. | Tests added for: the window anchored at the kernel, no floor on oscillating traces, time-weighted means, `model.estimate` (forms, minimum span), and `gap.orderings` (all orders compose to the same end point). 14 tests in `tests/test_ceiling_analysis.py`. |
| 14 | minor | 87 raw files carry `"hostname"` with the site's full DNS domain. | Confirmed. The repository already holds the same field in thousands of earlier raw files; the scrub targets login alias, account, user names and paths, and none of those was found. | **Not changed; left to the user's decision.** Scrubbing the FQDN would mean changing the scrub rules for the whole archive, which is beyond this campaign. |

**The reviewer's overall judgement** (paraphrased):
- The negative result is well supported: no fixed-workload lever moves one socket by more than 5%, and PL1 is
  350 W, enabled and locked.
- The explanatory half and the 1 TB/s statements rested on a single proportional fit.
- The weakest point is the extrapolation from 1.67 / 1.89 GHz to 2.5 GHz with one constant κ.

**After the fixes:**
- The extrapolation is still the weakest point, but it is now a range over every model form the data allow.
- The conclusions that remain are the ones that hold in every form:
  - Quadrant stays below 1,000 GB/s.
  - An SNC4 read stays below 1,000 GB/s.
  - Only SNC4 with Copy-shaped traffic and a 2.1–2.4 GHz uncore exceeds it.
