# HBM ceiling campaign log

Plan, questions and frozen predictions: [HBM_CEILING.md](HBM_CEILING.md). Times are UTC. Job ids are Slurm job ids;
campaign ids are the directory names under `data/raw/nocap/`.

## 2026-12-13

- 17:30 Base: `develop` at `6c46d3c`; work branch `feat/hbm-ceiling`. `pytest -q`: 497 passed.
- 17:32 Cluster access checked; `cresco8-hbm14` idle, no reservation, no job of mine on it.
  `cresco8-hbm13` (SNC4) runs the SNC4 campaign; nothing of this campaign goes there before its end.
- 17:40 Read the SNC4 campaign's accepted results (`feat/snc4-campaign`, log at `0416695`): on hbm13 in SNC4,
  4 domains × 14 cores of local HBM read **705 GB/s** (smoke, 2 runs) and 691–706 GB/s (q3a anchors), uncore
  1.69–1.74 GHz, 363 W, 100% PCU power clipping, 415 controller GB/s per uncore GHz. hbm13's OS power state
  matches October/November (cpufreq driver, ≈139 W idle per package), not node 14 in December. Decision: the
  optional node-13 block at the end tests only what that campaign has not run (the best kernel of this campaign).
- 17:35 Decision: add an `anchor` block (E6's 56-core read, constants and random, 3 rotated repeats, preceded by
  1 s probes of perf at 10 ms and turbostat at 10 ms) rather than reuse `e6` (24 launches, half of them DDR).
  Reason: a short drift anchor that can run again at the end; the probes decide whether the burst test can sample
  at 10 ms. The node-state snapshot gains read-only sections (idle states, PM QoS holders visible to this user,
  tuned, running services, root-owned process names, hugetlb pools, per-CPU EPB).
- 17:36 New kernels (time-based runs, synchronized starts, bursts, write-only, read concurrency and width options,
  THP control, core-power heaters) are being written on a separate branch and merged before the blocks that use
  them.
- 17:39 Submitted `anchor`: job **6101226**, campaign `flat-nocap_anchor-20261213T173923Z` (predictions frozen
  in `6f9f471`, pushed before the submission). COMPLETED 17:39:36–17:41:10, 6/6 accepted.
- 17:42 Scrub gap found: `run.log`, `slurm-*.out`, `nocap_campaign.json` and the snapshot carry the remote result and
  staging paths (the account part already replaced). The existing policy kept them (3,858 committed files contain
  such paths). Fix: `scripts/scrub_raw.py` now also replaces the two roots, read from the private environment at
  scrub time, by `<results-root>` / `<stage-root>` (commit below); applied to every campaign of this campaign.
  Older campaigns are not rewritten (that would modify committed raw data).
- 17:42 Anchor QA: drift vs 9 Dec E6 +3.5% (constants) / +1.1% (random): pass. Probes: perf 10 ms and turbostat 10 ms
  both work. tuned `hpc-compute` is active: likely source of the 1 µs PM QoS hold and EPB 0 (goes to the admin note).
- 17:43 Submitted `ustreams`: job **6101227**, campaign `flat-nocap_ustreams-20261213T174304Z`.
- 17:47 Lever blocks committed (`ac52a24`) and phase-2 predictions frozen and pushed (`86c9b97`) before any lever
  block ran. Changes against the first plan: `tiers` narrowed to k = 4/8/14 DDR cores because the November search
  already measured the full one-socket split (best 574 against 571 GB/s HBM-only); `cores` dropped 32 and 52 close.
- 17:48 Kernel extensions reviewed and merged (`533cc38`, `a3f92c6`): `--seconds`, `--start-at`, `--burst`,
  `--out`, write-only mix (`--reads 0`), read `--width/--pf/--hint/--streams`, `--thp`, spin heaters. Checked
  against the files: only `stream_gap.c` and a new test file changed; the 97 older triad/copy/mix functions are
  instruction-identical to the base build (disassembly); the default read keeps its loop but is now reached through a
  function pointer (one indirect call per thread per pass). Independent check on the login node (2 threads, 8 MiB):
  zero warnings with the campaign build line; two processes with a common `--start-at` began within 0.1 ms; spin
  `fma` ran 0.500 s; write-only 0 wrong; burst cycles spaced exactly ON + OFF. `pytest -q`: 520 passed, 10 skipped
  (execution tests skip on macOS).
- 17:50 Correction: the two entries above first carried local times (17:55, 18:05) and the phase-2 heading said
  "~18:10 UTC"; the commit times are authoritative (phase 1 frozen 17:39:14, phase 2 17:47:55 UTC). Corrected before
  any lever block ran.
- 17:52 `ustreams` (job 6101227): COMPLETED in 8 min 33 s, fetched and scrubbed (44 files). Controller side inside
  the predicted ranges (56-core HBM read 575.8, Triad 548.4, Copy-NT 603.4 GB/s, 100% clipped; 14 cores 225.5 at
  2.50 GHz, unclipped). The useful-byte reduction of `run_campaign.py` records against the October baseline is given
  to a QA engineer (`analysis/ceiling/replicates.py`).
- 17:52 `e7c`, `uloaded`, `sustained`, `dual` run as a chain: one job at a time, each fetched, scrubbed and checked
  for COMPLETED before the next submission. `e7c`: job 6101229, `flat-nocap_e7c-20261213T175157Z`.
- 17:54 Source check of the sysfs flag: upstream Linux 5.14 `get_domain_enable()` (drivers/powercap/
  intel_rapl_common.c) returns "disabled" for any domain in `DOMAIN_STATE_BIOS_LOCKED` without reading the enable
  bit. The RHEL build was not inspected, but this explains `enabled: 0` with PL1 enabled in the MSR.
- 18:03 `e7c` QA: 54/54 accepted with E7c's own reduction (`analysis/ceiling/e7c_compare.py`; the 2 s steady window
  of `launches.py` does not fit 3.6 s launches, so it is not applied to them: a reduction choice, not a rejection).
  Dec/Oct 0.98–1.025 on HBM, 1.000 on DDR. Best useful rate so far: Copy NT, constants, 673.8 GB/s.
- 18:03 `uloaded`: job 6101231, `flat-nocap_uloaded-20261213T180245Z`, COMPLETED 18:03–18:12.
- 18:13 `sustained`: job 6101234, `flat-nocap_sustained-20261213T181302Z`, COMPLETED 18:13–18:21. 120 s reads stable:
  last 20 s / first 20 s of the steady window = 1.001 (constants, 574 ctrl GB/s) and 1.002 (random, 529); uncore
  ±0.003 GHz; 350 W; max 61 °C. The two 100-pass calibration launches (1.5 s) only set `--ntimes`; they are not
  result launches and are not reduced.
- 18:22 `dual`: job 6101236, `flat-nocap_dual-20261213T182145Z`, COMPLETED 18:22–18:30. Both sockets reading HBM:
  571.2 + 586.6 = 1,157.8 ctrl GB/s, both packages at about 361 W and 100% clipped.
- 18:31 Lever chain started: burst, mix, conc, cores, heat, pages, tiers, then the closing anchor; same rules (one job
  at a time, fetch, scrub, stop on anything but COMPLETED).
- 18:40 Data QA report on the replicas (ustreams, uloaded, dual) checked against the files: `replicates.py` rerun
  locally gives the same table, 64/64 accepted, October reproduction to 0.0003%. **Correction:** the replica numbers
  quoted in the 17:52, 18:03 and 18:22 entries (575.8, 581.9, 1,157.8 GB/s) are the run-time summary lines, which
  average the whole launch including its above-PL1 start; the comparable values are in HBM_CEILING.md §2.3
  (551.3, 557.2, 1,114.8 ctrl GB/s). Predictions evaluated there: 8 of 10 hit; misses are the 14-core "unclipped"
  (23% clip) and the both-socket sum (+0.1% over the range).
- 18:47 `burst` (job 6101238, `flat-nocap_burst-20261213T183107Z`) COMPLETED 18:31–18:47; fetched, scrubbed,
  committed (`98143f3`). Analysis with `burst.py`: alignment spread 5–15 ms per launch, 18 cycles per configuration.
  Main result, checked on the raw 11.6 ms intervals and not only the bins: the PCU clips the 56-core uncore within
  the first full interval; the over-PL1 headroom (370–395 W for 1.7 s) goes to the cores at 2.59 GHz while the
  uncore sits at 1.57 GHz; when PL1 forces the cores down to 2.0 GHz the read rate rises 7%. The burst predictions
  were built on the opposite assumption and mostly miss (HBM_CEILING.md §2.5). Consequence for the plan: the core
  clock is a lever on the uncore share of the budget; the `heat` block (idle vs pause vs FMA) and the admin request
  for a core-clock cap become the most informative items. Uncore readings > 2.5 GHz occur only in onset intervals
  (timing artefact) and are excluded.
- 18:48 `mix` submitted: job 6101243, `flat-nocap_mix-20261213T184750Z`.
- 18:58 `mix` (job 6101243, `flat-nocap_mix-20261213T184750Z`) COMPLETED 18:48–18:58, 42/42 accepted; fetched,
  scrubbed. **Bug check:** the read's median-pass rate was 3–4% above its controller bytes. Traced to the median of a
  skewed per-pass distribution (14 ms passes); timings themselves exact (passes are barrier-closed parallel regions,
  summed times = span). Fixed in the reduction, not by rerunning: `launches.py` gains `useful_gbs` (bytes over time
  in the steady window), used for every lever comparison from here on; median kept as a column. Tests green (520).
  Result: Copy-shaped traffic is the one traffic lever that passes the 5% rule (+12.4% useful over the read, random
  data; best 652.3 useful with constants). Write-only NT runs the uncore at 2.09 GHz but at κ 240 (499 GB/s).
- 18:58 `conc` submitted: job 6101247, `flat-nocap_conc-20261213T185840Z`.
- 19:11 `conc` (job 6101247, `flat-nocap_conc-20261213T185840Z`) COMPLETED 18:58–19:11, 48/48 accepted; fetched,
  scrubbed, committed. At 56 cores no concurrency variant gains (−3.7% to 0% against the `mix` read); at 28 cores
  every variant gives 363–378 GB/s at a clipped 2.0 GHz uncore. Evaluation waits for `cores` (same-day 28/42/56
  references), then written up together.
- 19:20 **Optional SNC4 block on node 13: not run.** The best configuration found here is Copy-shaped traffic at 56
  cores (1 : 1; NT and ordinary stores within 2% of each other on node 14). The SNC4 campaign's `q1` block already
  contains the 56-core (4 × 14, local HBM, random) Copy with ordinary AVX-512 stores. Reduced read-only with that
  campaign's own pipeline (`two_modes_analysis.case_table`, from a detached scratch checkout of
  `origin/feat/snc4-campaign`, nothing written to that branch): 759.8 useful / 756.3 controller GB/s, uncore
  1.60 GHz, 363 W, 100% clipped, 3 launches (755.97–761.81). In addition the SNC4 campaign still has jobs queued or
  running on node 13, so the brief's second condition is not met either. The value is used in the gap
  decomposition with the node caveat (node 13 has a different OS power state: cpufreq driver, EPB 6).
- 19:20 `cores` (job 6101251, `flat-nocap_cores-20261213T191130Z`) COMPLETED 19:11–19:20, 27/27 accepted; fetched,
  scrubbed, committed. `cores` and `conc` evaluated together (HBM_CEILING.md §2.7): no core count, placement or
  concurrency option moves the ceiling; the 56-core read is both the fastest and the cheapest per byte.
- 19:30 `heat` (job 6101254, `flat-nocap_heat-20261213T192015Z`) COMPLETED 19:20–19:30, 21/21 accepted; fetched,
  scrubbed, committed. Neighbour work costs 1–7% and nothing helps; the PCU charges FMA neighbours mostly to the
  cores, little to the uncore. Predictions: direction right, size overestimated (HBM_CEILING.md §2.8).
- 19:30 `pages` submitted: job 6101256, `flat-nocap_pages-20261213T192958Z`.
- 19:37 `pages` (job 6101256, `flat-nocap_pages-20261213T192958Z`) COMPLETED 19:30–19:37, 21/21 accepted; fetched,
  scrubbed, committed. Page and array size are not levers (≤ 1.7% from 1 GiB up). Controller < useful at 1 GiB
  (0.90) checked as L3 residency (112.5 MB of 1.07 GB), not a counting gap.
- 19:37 `tiers` submitted: job 6101258, `flat-nocap_tiers-20261213T193743Z`; then the closing anchor.
- 19:47 `tiers` (job 6101258, `flat-nocap_tiers-20261213T193743Z`) COMPLETED 19:37–19:47, 21/21 accepted. No HBM+DDR
  split beats HBM alone (best 48 + 8 = 539.2, equal); node totals 1,092.0 read and 1,237.4 Copy-shaped (useful).
- 19:53 Closing anchor (job 6101261, `flat-nocap_anchor-20261213T194728Z`) COMPLETED 19:47–19:53, 6/6 accepted. Drift
  against the opening anchor +1.3% (constants) and +0.6% (random): pass. PL1 still 350 W, locked, at the end.
  Lever chain finished: 8 blocks, 8 jobs, all COMPLETED, nothing rerun. No foreign Slurm job at any per-launch
  check (`check_alone` runs before every launch and stops the block on one; every block ran to its end).
- 20:40 Analysis run on the final data: notebook 09 executed (3 figures, 4 tables), §3 and the scorecard written,
  VERDICT and PROPOSED_THESIS_CHANGES drafted, dry-run listing `docs/hbm_ceiling_dry_run.txt` added with a staleness
  test; `pytest -q` 529 passed, 10 skipped.
- 20:50 Self-review. Fixed: the verdict said Quadrant "would stay below" 1 TB/s although the estimate reaches 990
  ("most likely", and which fit reaches it); SNC4 κ is one point per shape on node 13 (stated); the admin note's SNC4
  κ read 415–475 (corrected to 395 / 474) and its gain +27–28% (+27%, same shape); the tiers controls and two-socket
  rows were scored against a one-socket reference (now "control" / "node total"); two-socket pJ/B divided one
  package's power by the node's bytes (both packages now); the proposed thesis text claimed the κ line passes
  through the origin, which data spanning 1.4–2.0 GHz cannot show (removed).
- 21:05 Independent review (fresh-context reviewer, read-only, given the data, code and documents at `3c39179`):
  2 blocking, 6 major, 6 minor findings. Each one checked against the files before acting; all confirmed, the
  burst-κ fraction only in part (90–96% of intervals within ±5% of their own κ, not of the launch κ).
- 21:10 Decision: the reduction bug (window counted from perf start, 5 s before the kernels in `heat`/`tiers`;
  floor + median biasing oscillating traces) is fixed in code and every table regenerated, not patched by hand.
  Useful GB/s is unaffected; controller, uncore and power values change by up to 7% in `tiers`/`heat`, ≤ 1.7%
  elsewhere. Two prediction evaluations flip to miss; `mix` 2 : 1 NT random now "moves" narrowly.
- 21:20 Decision: the 2.5 GHz estimate becomes a model range (launch κ, burst κ, burst least squares per data
  pattern; least squares only on point sets spanning ≥ 0.3 GHz), read 766–869 and Copy 857–926, used identically in
  every document. The headline now names all three conditions for 1 TB/s (SNC4, Copy-shaped traffic, a 2.1–2.4 GHz
  uncore) and holds in every model form. SNC4 is labelled confounded (node 13 at 363 W, slower cores, EPB 6).
- 21:25 Not changed: the FQDN in raw `hostname` fields (finding 14). It follows the archive's existing practice and
  the scrub rules name alias, account, user and paths; left to the user. Resolution table:
  `docs/HBM_CEILING_REVIEW.md`.
- 21:40 User decision on review finding 14: raw `hostname` fields keep the full domain name, as in the rest of the
  archive. No scrub change.

## 2026-12-14: phase 3, the 2.0 GHz uncore floor

- The administrators set the uncore minimum of both packages of node 14 to 2.0 GHz through sysfs `min_freq_khz`
  (admin request 1 at its middle setting). PL1 is unchanged. Node 14 idle, no job queued.
- Decision: one block, `floor`, reruns the 350 W reference launches unchanged (`anchor` reads, `mix` read, Copy,
  Triad and write-only, `cores` 28/42/48/56 close, both-socket read and Copy, 120 s sustained random read) for
  direct pairs with 13 Dec. No separate probe job: the block reads both packages' `min_freq_khz` itself and stops
  before any launch unless both read 2000000. The 28-core read and NT write-only already ran at ≥ 2.0 GHz on 13 Dec,
  so they act as in-block drift controls. The burst test is left out: the question is the steady state.
- Predictions frozen in `docs/HBM_CEILING.md` §1c before submission. Main ones: clipping stays (PL1 binds), uncore
  holds ≥ 1.97 GHz with P ≈ 0.75, 56-core random read 630–700 useful GB/s, Copy 705–765, no socket at 1 TB/s.
- 10:24 `floor` submitted (job 6110707, `flat-nocap_floor-20261214T102409Z`) after the predictions commit `3c28377`
  was pushed. A fix went in just before it, in its own commit (`93d317f`): `model.estimate(target=...)` had
  evaluated every form at 2.5 GHz whatever the target. No earlier table used another target, so no published number
  changes, and the regenerated CSVs are byte-identical.
- 10:35 COMPLETED in 10 min 38 s, 43 of 44 launches accepted (the 1.6 s calibration launch is rejected by design,
  as on 13 Dec). The guard read 2000000 on both packages at the start, and the end snapshot reads it too. PL1
  unchanged, no foreign job, hottest package 59 °C. Fetched and scrubbed (`scrub_raw.py --check` clean). What
  remains in the raw files is the FQDN `hostname` (kept by the user's decision) and a kernel-thread name with the
  filesystem label, as in the 13 Dec campaigns.
- 10:50 Result: the floor is overridden under PL1. The uncore runs at 1.50–1.62 GHz at 42 or more reading cores, and
  turbostat `UncMHz` agrees with the perf CHA clock. At idle it reads 1.98 GHz, at +27–30 W per package. No
  configuration gains. The 56-core reads lose 2.9–4.6% with non-overlapping launch ranges while both controls stay
  within 0.4%. 42-core read −15.6% and Copy with constants −9.4%, with the busy cores at their 2.6 GHz maximum. κ is
  unchanged at 56 cores.
- 10:55 Decision: no further job. The question asked (does the floor fix the clipping?) is answered: clipping
  stays at 100% and the floor does not hold under load. Settings of 1.8 and 2.2 GHz would meet the same override.
  The admin note now asks for the floor to be reverted (§5) and moves the core-clock cap to the top of the
  software requests. Prediction scorecard for phase 3: 6/17 (§4.1), with most misses following from the
  P ≈ 0.75 branch that did not happen.
