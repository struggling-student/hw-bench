# HBM ceiling campaign log

Plan, questions and frozen predictions: [HBM_CEILING.md](HBM_CEILING.md). Times are UTC. Job ids are Slurm job ids;
campaign ids are the directory names under `data/raw/nocap/`.

## 2026-12-13

- 17:30 Base: `develop` at `6c46d3c`; work branch `feat/hbm-ceiling`. `pytest -q`: 497 passed.
- 17:32 Cluster access checked; `cresco8-hbm14` idle in `cresco8_hbm`, no reservation, no job of mine on it.
  `cresco8-hbm13` (SNC4) runs the SNC4 campaign; nothing of this campaign goes there before its end.
- 17:40 Read the SNC4 campaign's accepted results (`feat/snc4-campaign`, log at `0416695`): on hbm13 in SNC4,
  4 domains × 14 cores of local HBM read **705 GB/s** (smoke, 2 runs) and 691–706 GB/s (q3a anchors), uncore
  1.69–1.74 GHz, 363 W, 100% PCU power clipping, 415 controller GB/s per uncore GHz. hbm13's OS power state
  matches October/November (cpufreq driver, ≈139 W idle per package), not node 14 in December. Decision: the
  optional node-13 block at the end tests only what that campaign has not run (the best kernel of this campaign).
- 17:45 Decision: add an `anchor` block (E6's 56-core read, constants and random, 3 rotated repeats, preceded by
  1 s probes of perf at 10 ms and turbostat at 10 ms) rather than reuse `e6` (24 launches, half of them DDR).
  Reason: a short drift anchor that can run again at the end; the probes decide whether the burst test can sample
  at 10 ms. The node-state snapshot gains read-only sections (idle states, PM QoS holders visible to this user,
  tuned, running services, root-owned process names, hugetlb pools, per-CPU EPB).
- 17:45 New kernels (time-based runs, synchronized starts, bursts, write-only, read concurrency and width options,
  THP control, core-power heaters) are being written on a separate branch and merged before the blocks that use
  them.
