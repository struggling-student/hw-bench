# HBM ceiling on node 14: is anything left between ~560 GB/s and "up to 1 TB/s"?

Status: in progress (started 2026-12-13). Campaign log: [HBM_CEILING_LOG.md](HBM_CEILING_LOG.md).
Verdict (written at the end): [HBM_CEILING_VERDICT.md](HBM_CEILING_VERDICT.md).

**Question.** Intel's Xeon Max overview quotes "up to 1 TB/s" of HBM bandwidth per socket. One socket of
`cresco8-hbm14` (Flat, Quadrant) sustains about 515–590 GB/s of HBM read and 640–655 GB/s of Triad/Copy, with the
package at the locked 350 W PL1 and the PCU clipping for power 100% of the time ([NODE14_NOCAP.md](NODE14_NOCAP.md)).
(1) Can anything we can still do (user level, then admin level without the BIOS) move one socket's HBM bandwidth
meaningfully toward 1 TB/s? (2) If not, what limits it, and why?

**Rules of this campaign.** Node 14 only, exclusive allocations pinned with `--nodelist`, one job at a time, through
`scripts/submit_nocap.sh`; the per-launch idle, foreign-job and thermal checks of `scripts/nocap_campaign.sh` (stop at
77 °C = TjMax 82 − 5; non-zero steady PCU thermal-limit cycles abort the block). No root, no MSR writes; sudo only for
`perf stat`, `turbostat`, `ipmitool sensor`. Predictions are frozen in this file, in a dated section committed
before the block runs, and are evaluated in a separate section. A change smaller than 5% is not called an effect
(the day-to-day level). Useful (kernel-modelled) bytes and controller (CAS) bytes are reported separately and never
substituted for each other; every "1 TB/s" comparison says which one it uses.

Labels: **measured** (a counter or timer of this node), **derived** (arithmetic on measured values), **estimated**
(a model or extrapolation beyond the measured range).

## 1. Predictions, phase 1 (frozen 2026-12-13, before any block of this campaign ran)

Reference values are medians of 3 launches unless stated; "Oct" is the capped October/November baseline
(`analysis/nocap/baseline.csv`), "Dec" the 9 Dec node-14 blocks (`flat-nocap_smoke-20261209T120159Z`,
`flat-nocap_e6-20261209T121515Z`). Data pattern "varied" is the `hardware.cpp` pattern, which behaves like random
data (STREAMGAP E5).

| Block | Quantity | Prediction | Basis | Confidence |
| --- | --- | --- | --- | --- |
| `anchor` | 56-core HBM read, constants: controller GB/s / kernel GB/s | 540–570 / 545–575 | Dec E6 553.3 / 556.7; smoke 552.5 / 557.1 | high |
| `anchor` | same, random | 505–530 / 508–532 | Dec E6 515.4 / 519.1 | high |
| `anchor` | uncore GHz, package W, PCU power clipping, thermal | const 1.55–1.63, random 1.47–1.53; 345–365 W; ≥ 99%; 0 thermal cycles, ≤ 65 °C | Dec E6 | high |
| `anchor` | drift vs Dec E6 | within ±5% for both patterns (pass) | same node, same OS state reported by the admins | high |
| `anchor` | node state | PL1/PL2 350/420 W enabled+locked (`0x80878d2000158af0`); no cpufreq driver; POLL+C1 only; `cpu_dma_latency` 1 µs; EPB 0; uncore limits 0.8–2.5 GHz; idle 160–235 W per package | 9 Dec snapshot | high |
| `anchor` | sampling probes | perf accepts `-I 10` with `FAST_EVENTS` (including `msr/aperf/`, `msr/mperf/`); turbostat runs at 10 ms | perf 5.14 refuses only < 10 ms; turbostat accepts ≥ 1 ms | medium |
| `ustreams` | 56-core HBM read / Triad / Copy-NT kernel GB/s | 520–556 / 525–560 / 580–622 | Oct 552.6 / 553.4 / 615.7; Dec HBM 1–5% below Oct | medium |
| `ustreams` | 28-core HBM read; 14-core HBM read; 1-core HBM read | 365–395 (clipped, uncore 1.95–2.15); 214–232 (unclipped, uncore ≥ 2.4); 15–20 | Oct 387.1 / 223.4 / 16.5; Dec smoke 14-core 224.5 | medium |
| `ustreams` | DDR read / Triad / Copy at 56 cores | 257–265 / 230–238 / 223–232 (within ±2% of Oct) | Dec E6 DDR within 0.3% of Oct | high |
| `ustreams` | ISA peaks | compute rates within −5% to +15% of Oct (core clock now not lowered by a governor) | no cpufreq driver; low relevance to HBM | low |
| `e7c` | every HBM configuration, kernel GB/s, Dec/Oct ratio | 0.94–1.01 (Copy 620–660, Triad const 605–645, read const 545–582, 28 cores 425–455) | Dec E6 HBM ratios 0.955–0.987 | medium |
| `e7c` | controller GB/s per uncore GHz at 52–56 cores | 340–385 | Oct E7c 349–376; Dec smoke 347 | high |
| `e7c` | uncore GHz at 28 / 36 cores | 2.05–2.25 / 1.95–2.10, with less bandwidth than 56 cores | Oct 2.17 / 2.02 | high |
| `e7c` | DDR configurations, Dec/Oct | 0.98–1.02 | Dec E6 DDR | high |
| `uloaded` | idle HBM chase latency; with 55 streaming cores | 120–142 ns; 195–220 ns | Oct 139.4 / 209.8; Dec idle uncore 1.5–2.4 GHz and cores 2.6 GHz lower the idle latency at most slightly | medium |
| `uloaded` | idle DDR chase; with 55 streaming cores | 105–120 ns; 340–400 ns | Oct 116.3 / 376.4 | medium |
| `sustained` | 120 s HBM read, constants / random, controller GB/s | 540–570 / 505–530 | anchor | high |
| `sustained` | stability over 120 s | median of the last 20 s within ±2% of the median of seconds 2–22; uncore within ±0.05 GHz; no thermal cycles; max package ≤ 68 °C | Oct 10 s runs flat; PL1 window 1 s, so nothing slower than 1 s should act | high |
| `dual` | both sockets HBM read (kernel GB/s, sum) / socket-0 control | 1,030–1,120 / 515–550 | Oct 1,103.9 / 534.2 | medium |
| `dual` | both sockets DDR read / control | 515–527 / 257–265 | Oct 523.5 / 261.8 | high |

Not predicted here: the new lever blocks (traffic shape, concurrency, pages, power sharing, burst, tiers). Their
predictions are frozen in their own section before they run.

## 1b. Predictions, phase 2: the lever blocks (frozen 2026-12-13 17:47 UTC in `86c9b97`, before any of these blocks ran)

Framework used for every number below (derived from E6, E7c, the November search and the 13 Dec anchor). At 56
reading cores the package is held at PL1 (350–363 W) with the PCU clipping 100% of the time; controller bandwidth
then tracks the uncore clock at κ ≈ 345–376 GB/s per GHz. With fewer cores the uncore clock rises but bandwidth falls
(too few lines in flight). A lever can only raise the clipped plateau by (a) moving more bytes per uncore cycle
(higher κ: traffic mix, mode), (b) moving package power from the cores to the uncore (higher clock at the same 350 W),
or (c) removing the power limit. Default data pattern is random mantissas; constants are the control. All launches
are time-based (6 s of passes; 8 s for two-process launches), 3 rotated repeats. "kernel" = useful GB/s,
"ctrl" = controller GB/s of socket 0.

| Block | Configuration | Prediction | Basis | Confidence |
| --- | --- | --- | --- | --- |
| `mix` | read, random / constants (kernel) | 515–535 / 560–580 | anchor | high |
| `mix` | 4:1 NT, random / constants (kernel) | 545–575 / 585–615 | E7c 602 (const) | medium |
| `mix` | 3:1 NT, random / constants | 560–595 / 610–640 | E7 629.5 (const) | medium |
| `mix` | Triad 2:1 NT, random / constants | 570–600 / 625–650 | E7c 641 const, 576 varied | medium |
| `mix` | Copy 1:1 NT, random / constants | 590–625 / 640–665 | E7c 657 const; ustreams Oct 616 varied | medium |
| `mix` | write-only NT (constant 3.0 written) | 620–700 kernel, ctrl within 3% of kernel; uncore 1.75–1.95 GHz | never measured; more writes per read raised the total in E7 | low |
| `mix` | Triad / Copy with ordinary stores, random | kernel 560–600 / 550–600; ctrl may differ from kernel by ±10% (write-allocate reads; E7c saw ctrl 7% *below* kernel) | E7c `store_reg` | low |
| `mix` | write-only, ordinary stores | kernel 300–380, ctrl 600–720 (each written line also read) | write-allocate | low |
| `mix` | all configurations | 100% PCU power clipping at 345–365 W; κ for Copy / Triad 1.02–1.10 × κ of read; the best useful rate is Copy-NT constants, **< 700 GB/s**; nothing reaches 1,000 | E7c | high |
| `cores` | close 28 / 36 / 42 / 48 / 56 (kernel, random) | 365–400 / 430–470 / 465–505 / 495–525 / 512–535; uncore 2.0–2.25 at 28 falling to 1.47–1.55 at 56; clipping ≥ 95% from 28 cores | ustreams Oct 28 cores 387 at 2.10 GHz; Nov search 42/48 503/524 | medium |
| `cores` | spread − close at 28 / 32 / 42 / 48 | +0 to +8% / 0 to +6% / ±3% / ±2% | SNC4 q3a spread +14% at 16, +6% at 32 | low |
| `cores` | any core count < 56 against 56 | none higher by more than 5% | E7c, Nov search | high |
| `conc` | 56 cores: 4 or 8 streams, L2 prefetch 32 lines, both, ymm loads | each within −5% to +3% of the 56-core read (concurrency is not the limit when the uncore is clipped) | E3 (prefetch did not help Triad), E7 (ymm −2.4%) | medium |
| `conc` | 28 cores: 4 / 8 streams | +0 to +10% over 28 cores, 1 stream | the L2 streamer tracks more pages per core | low |
| `conc` | 28 cores: L2 prefetch 8 / 16 / 32 / 64 lines | +0–5% / +0–12% / +0–12% / +0–12%; L1 prefetch 32 lines −10% to +3% | more lines in flight per core; E3: L1 prefetch hurt | low |
| `conc` | best 28- or 42-core configuration against the 56-core read | 0.80–0.98; P(> 1.05) ≈ 15%. If it does exceed, the gain comes with a higher uncore clock at the same 350 W (power moved from cores to the uncore) | at 28 cores the package already clips (E7c, ustreams); 28 idle cores in C1 save perhaps 30–60 W | low |
| `heat` | 42 reading cores + 14 idle (kernel, random) | 465–505; uncore 1.75–1.95 | `cores` 42 | medium |
| `heat` | + 14 cores spinning on `pause` / `tpause` (C0.2) | −1% to −6% / 0 to −4% of 42 + idle; uncore −0.02 to −0.10 GHz | spinning C0 costs more than C1 HLT | low |
| `heat` | + 14 cores of AVX-512 FMA | −5% to −20%, uncore −0.10 to −0.35 GHz, package still 345–365 W | the PCU takes the heater's power from the shared budget | medium (direction), low (size) |
| `heat` | 28 reading + 28 FMA against 28 + idle | −10% to −30% | same | low |
| `heat` | 56 reading on socket 0 + 56 FMA cores on socket 1 | socket-0 bandwidth within ±2% of the 56-core read; socket 1 at its own PL1 | PL1 is per package | high |
| `pages` | 1 / 4 / 8 / 16 GiB (THP always) | all within ±3% of each other; 8 GiB = anchor random | memory-bound from 1 GiB | high |
| `pages` | 256 MiB (2.3 × the 112.5 MB L3) | kernel 480–600 (pass of 0.45 ms, barrier overhead); ctrl 0.70–1.00 × kernel | some LLC reuse possible | low |
| `pages` | THP off (4 KiB pages) / THP explicitly on | −3% to −12% / ±2% of THP always | prefetchers stop at 4 KiB pages; more TLB misses | medium |
| `burst` | read 56 cores, constants: first 0.3–1.2 s of each burst after 6 s idle | package 380–420 W (PL2 420 clamps); uncore 1.75–2.20 GHz; ctrl 600–720 GB/s; κ 330–380 (the same line); then decays to the anchor point (≈ 570) with a time constant 0.5–1.5 s | Nov first 1 s windows: 607 GB/s at 1.70 GHz and 377 W; PL1 window 1 s, PL2 window 11.7 ms | medium |
| `burst` | any 10 ms interval at 56 cores with PCU power clipping < 5% | P ≈ 25%; if it occurs: uncore ≥ 2.3 GHz and ctrl ≥ 750 GB/s | an unclipped 56-core read may need more than 420 W | low |
| `burst` | read 56 cores, random | first-second peak 560–670 ctrl, same κ line | anchor random | medium |
| `burst` | Copy NT, constants | first-second peak 680–790 ctrl | E7 best iterations 724–789 | medium |
| `burst` | read 28 cores, constants | unclipped or < 50% clipped at the start, uncore 2.4–2.5 GHz, ctrl 380–420, κ 150–175 (off the 56-core line: concurrency-bound) | ustreams 28 cores | medium |
| `burst` | kernel per-pass rate against controller rate in the same 10 ms intervals | within 5% | E6/E7c kernel–controller agreement | medium |
| `burst` | consequence | the line extrapolated to 2.5 GHz gives 860–940 ctrl GB/s (estimated); the burst calibrates κ only up to the highest uncore clock it reaches | | — |
| `tiers` | socket 0: 52 HBM + 4 DDR / 48 + 8 / 42 + 14 cores, sum of both tiers (ctrl) | within −3% to +3% of the 56-core HBM read (no split gains more than 5%) | Nov search: 572 / 574 / 569 against 571 | high |
| `tiers` | DDR inside the split against DDR alone with the same cores (8 / 14) | 0.55–0.80 (the DDR cores slow down at the lower uncore clock) | Nov: 14 DDR cores 133 in the split, ≈ 213 alone | medium |
| `tiers` | both sockets, read / Copy NT, random (kernel, sum) | 1,030–1,090 / 1,150–1,260; each socket within 3% of its one-socket value | Nov 1,159 (legacy read); `dual` | medium |

Decision rule for "a lever moves the ceiling": the configuration's useful GB/s exceeds the same-block reference
(56-core read, random; or the same kernel at 56 cores) by more than 5%, with non-overlapping launch ranges, and the
change is consistent with its controller GB/s. A gain in controller bytes without useful bytes is reported but is not
a ceiling gain.

## 2. Results

Block by block, each evaluated against the frozen predictions of its section. Values are medians of the accepted
launches with the launch range; reduction `analysis/ceiling/launches.py` (steady intervals: first 2 s and last 0.5 s
excluded, socket-0 controller traffic ≥ 0.8 of the launch maximum, edges dropped), which reproduces the 9 Dec E6
table of [NODE14_NOCAP.md](NODE14_NOCAP.md) exactly (553.3 / 515.4 controller GB/s).

### 2.1 `anchor` (job 6101226, `flat-nocap_anchor-20261213T173923Z`, 2026-12-13 17:39–17:41)

6 of 6 launches accepted (0 wrong elements, 0 PCU thermal-limit cycles, max package 59 °C).

| 56-core HBM read, socket 0 | kernel GB/s | controller GB/s | uncore GHz | Bzy MHz | pkg W | PCU power clip | ctrl GB/s per uncore GHz |
| --- | --- | --- | ---: | ---: | ---: | ---: | ---: |
| constants | 569.4 [567.1–574.5] | 572.4 [571.3–578.0] | 1.63 | 1912 | 350 | 100% | 351 |
| random | 524.4 [522.1–529.5] | 521.2 [518.3–525.8] | 1.51 | 1868 | 350 | 100% | 345 |

**Against the predictions.** Random: hit on every quantity. Constants: kernel GB/s (569.4) inside 545–575, controller
GB/s 572.4 just above the predicted 540–570 (a miss by 0.4%); uncore 1.63 GHz at the top of 1.55–1.63. Drift against
the 9 Dec E6 medians: constants +3.5% (controller) / +2.3% (kernel), random +1.1% / +1.0%, both inside ±5%: **pass**.
Today's constant-data point sits on the October one (E6 Oct 573.6 controller, 1.63 GHz), not on 9 Dec (553.3,
1.59 GHz); the busy core clock is lower than on 9 Dec (1,912 against 1,988 MHz). The difference is below the 5% level
and is not called an effect; it is the size of the day-to-day spread this campaign has to live with.

**Node state (measured, `system/node_state_start`).** Unchanged from 9 Dec: `MSR_PKG_POWER_LIMIT =
0x80878d2000158af0` (locked) on both packages, i.e. PL1 350 W / 1 s and PL2 420 W / 11.7 ms, both enabled and
clamped; no cpufreq driver; EPB 0 on cpu0 and cpu56 (also `energy_perf_bias` 0 in sysfs); idle driver `acpi_idle`
with POLL and C1 (ACPI HLT) only, although `intel_idle.max_cstate` is 9; C1E auto-promotion disabled;
`/dev/cpu_dma_latency` constrained to 1 µs; uncore limits 0.8–2.5 GHz. New in the wider snapshot:
**tuned is active with the `hpc-compute` profile** (manual mode). In RHEL 9 that profile includes
`latency-performance`, which sets `force_latency` (the 1 µs PM QoS hold) and `energy_perf_bias=performance`
(EPB 0). This is the likely holder of `/dev/cpu_dma_latency`; the descriptor itself belongs to root and cannot be
read by this user, so the attribution is an inference from the profile, not a readback. `tuned-adm active` crashed
(segmentation fault) when run as this user; the active profile was read from `/etc/tuned/active_profile`. No hugetlb
pages are reserved on any node (2 MiB and 1 GiB pools 0); THP `always`. BMC power sensors expose no thresholds
(`na`), so no Node Manager cap is visible to `ipmitool sensor`.

**Sampling probes (idle node).** perf accepts `-I 10` with `FAST_EVENTS`; the real interval is 11.6 ms (86
intervals in 1 s: each read takes about 1.6 ms), and `msr/aperf/` and `msr/mperf/` count per socket. turbostat runs
at 10.3 ms intervals. Both resolutions are usable for the burst test.

### 2.2 `e7c` (job 6101229, `flat-nocap_e7c-20261213T175157Z`, 17:52–18:02)

54 of 54 launches accepted (0 wrong, no thermal-limit cycles, ≥ 5 phase intervals). Reduction:
`analysis/ceiling/e7c_compare.py`, E7c's own convention (`uncore.kernel_phase(..., write_cap=None)`) on both
campaigns, because these launches carry only about 3.6 s of kernel (the 2 s steady window of `launches.py` would leave
9–14 intervals). It reproduces the October baseline (Copy 657.3 / 639.6, 28 cores 452.4 / 439.9 GB/s kernel / ctrl).

| HBM, socket 0 (constants unless stated) | Oct kernel | Dec kernel [range] | Dec/Oct | Oct / Dec ctrl | Oct / Dec uncore GHz | Dec pkg W | Dec ctrl/GHz |
| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: |
| Copy NT (1 read per write) | 657.3 | **673.8** [673.6–675.3] | 1.025 | 639.6 / 670.6 | 1.74 / 1.84 | 374 | 364 |
| Triad NT (reference) | 641.4 | 640.0 [639.2–640.7] | 0.998 | 621.3 / 627.3 | 1.68 / 1.69 | 359 | 370 |
| Triad NT, 67-line stagger | 647.6 | 641.9 [640.0–643.4] | 0.991 | 631.9 / 627.5 | 1.68 / 1.68 | 359 | 373 |
| 4 reads per write | 601.9 | 613.7 [611.1–615.1] | 1.020 | 590.3 / 600.6 | 1.65 / 1.69 | 356 | 356 |
| read-only | 579.7 | 592.7 [590.7–598.1] | 1.022 | 576.2 / 595.3 | 1.64 / 1.68 | 368 | 354 |
| Triad, varied data | 576.2 | 587.1 [575.6–591.6] | 1.019 | 567.7 / 576.9 | 1.53 / 1.56 | 361 | 369 |
| Triad, ymm / ordinary stores | 635.0 / 636.8 | 632.4 / 623.8 | 0.996 / 0.980 | 622.6 / 630.9; 590.4 / 597.3 | 1.68 / 1.70; 1.65 / 1.66 | 363 / 354 | 370 / 360 |
| Triad, 52 / 48 / 42 / 36 / 28 cores | 637.7 / 617.7 / 597.1 / 524.9 / 452.4 | 632.9 / 630.5 / 593.7 / 532.4 / 453.7 | 0.99–1.02 | — | 1.76→1.78 … 2.17→2.19 | 356–360 | 347 / 325 / 290 / 247 / 198 |
| DDR, all 6 configurations | | | 0.999–1.000 | | | | |

PCU power clipping 100% in every HBM configuration (0% only for the DDR Copy and DDR 28-core cases).

**Against the predictions.** Dec/Oct for HBM: predicted 0.94–1.01, measured 0.980–1.025: six configurations miss
on the high side by up to 1.5 points (Copy 1.025, read 1.022, 48 cores 1.021, 4 reads 1.020, varied 1.019, 36 cores
1.014), all within the 5% level, so none is an effect. Copy: predicted 620–660, measured 673.8 (miss, +2%). κ at
52–56 cores 347–373 (predicted 340–385: hit). Uncore at 28 / 36 cores 2.19 / 2.06 GHz (hit). DDR 0.999–1.000 (hit).

**Caveat on short launches.** The package medians here are 354–374 W, not 350: a 3.6 s launch spends its first second
above PL1 (the 1 s running average starts from the previous launch's idle gap). Short-launch rates are therefore
slightly optimistic against sustained ones; the time-based lever blocks (6 s) and `sustained` (120 s) bound this.

### 2.3 Replicas `ustreams`, `uloaded`, `dual` (jobs 6101227, 6101231, 6101236)

64 of 64 records accepted (returncode 0 and valid, no interference flag, no foreign jobs before or after, all perf
and turbostat windows counted, 0 PCU thermal-limit cycles, hottest package 64 °C). Reduction:
`analysis/ceiling/replicates.py` (output `replicates.csv`), which feeds the raw records through the repo's own
`process` path and the October baseline extractor (`analysis/nocap/extract_baseline.py`). It reproduces the
October `ustreams` baseline to within 0.0003% on kernel and controller GB/s, uncore, package power and clip share.
This is the reduction used for every Dec/Oct ratio of these blocks. The one-line summaries printed during the run
(for example 575.8 GB/s for the 56-core read) are a monitoring aid that averages the whole launch including its
over-PL1 start (372 W) and is not comparable with October; the log entries that quote them are superseded here.

| Configuration (socket 0, HBM unless stated) | Oct kernel | Dec kernel | Dec/Oct | Dec ctrl | Oct / Dec uncore GHz | Dec pkg W | Dec clip |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| read, 56 cores | 552.6 | 549.7 | 0.995 | 551.3 | 1.535 / 1.550 | 351 | 100% |
| Triad, 56 cores | 553.4 | 550.5 | 0.995 | 544.9 | 1.475 / 1.484 | 349 | 100% |
| Copy NT, 56 cores | 615.7 | 609.1 | 0.989 | 603.8 | 1.604 / 1.612 | 350 | 100% |
| read, 28 cores | 387.1 | 386.0 | 0.997 | 388.4 | 2.099 / 2.096 | 353 | 100% |
| read, 14 cores | 223.4 | 223.4 | 1.000 | 224.2 | 2.496 / 2.462 | 352 | 23% |
| read, 1 core | 16.5 | 16.5 | 1.000 | 16.8 | 2.497 / 2.497 | 257 | 0% |
| DDR read, 56 cores | 261.8 | 261.5 | 0.999 | 260.6 | 2.011 / 1.989 | 350 | 100% |
| loaded (55 streamers + chase) | 552.1 | 559.8 | 1.014 | 557.2 | 1.571 / 1.597 | 354 | 99% |
| both sockets, sum | 1,103.9 | 1,121.1 | 1.016 | 1,114.8 | 1.553 / 1.566 | 352 | 100% |
| both-socket run, socket-0 control | 534.2 | 548.6 | 1.027 | 545.2 | 1.513 / 1.542 | 349 | 100% |
| DDR both sockets, sum | 523.5 | 523.0 | 0.999 | 520.2 | 2.012 / 1.994 | 352 | 98% |

Loaded latency: HBM chase 139.2 ns idle, 209.5 ns with 55 streamers (Oct 139.4 / 209.8); DDR 116.5 / 376.7 ns
(Oct 116.3 / 376.4). ISA peaks: Dec/Oct 0.995–1.000 on all six paths.

**Against the predictions.** 8 of 10 rows hit. Misses: (1) 14-core read: the rate (223.4) and uncore (2.46 GHz) are
inside the range, but the run was not "unclipped": PCU power clipping 23% (October 0%). Package power 352 W at 14
cores means cores at 2.6 GHz plus uncore at 2.5 GHz already reach PL1; the uncore gives up 0.03 GHz. (2) Both-socket
HBM sum 1,121.1 against 1,030–1,120 (0.1% over the edge). The predicted "Dec HBM 1–5% below Oct" for the 56-core
rows came out 0.5–1.1% below, the same direction but smaller. **No replica moves more than 5% from October**:
the December node is the capped October node.

### 2.4 `sustained` (job 6101234, `flat-nocap_sustained-20261213T181302Z`)

Two 120 s reads after a short calibration launch each (the calibration launches are 1.5 s and fail the 15-interval
rule of `launches.py` by design; they are not result launches).

| 120 s HBM read, socket 0 | kernel GB/s | ctrl GB/s | uncore GHz | Bzy MHz | pkg W | clip | max °C |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| constants | 574.8 | 574.2 | 1.64 | 1900 | 350 | 100% | 61 |
| random | 527.1 | 528.7 | 1.52 | 1781 | 350 | 100% | 60 |

Median of the last 20 s over seconds 2–22: 1.001 (constants), 1.002 (random); uncore within ±0.003 GHz.

**Against the predictions.** Random 528.7 in 505–530: hit. Constants 574.2 against 540–570: miss by +0.7%. Stability
rows all hit. Nothing slower than the 1 s PL1 window acts: the 6 s lever launches see the steady state.

### 2.5 `burst` (job 6101238, `flat-nocap_burst-20261213T183107Z`, 18:31–18:47)

12 of 12 launches complete (0 wrong, 0 thermal-limit cycles, max package 57 °C). Each launch is 6 cycles of 2.5 s of
passes after 6 s idle (`OMP_WAIT_POLICY=passive`, the waiting threads sleep), sampled with perf `FAST_EVENTS` at
10 ms and turbostat at 10 ms. Reduction: `analysis/ceiling/burst.py`; binned output in
`analysis/ceiling/out/burst_bins.csv` (50 ms bins, median over 18 cycles) and `burst_alignment.csv`.

**Real resolution.** perf intervals are 11.6 ms (measured, each read takes about 1.6 ms); turbostat 10.3 ms; one
56-core pass lasts 9–10 ms (Copy) to 11 ms (read). Burst onsets in perf are aligned to the kernel's cycle start with
a per-launch offset whose spread over the 6 cycles is 5–15 ms, i.e. about one interval. The interval that contains
the onset is a mixture of idle and load; its uncore readings above 2.5 GHz (35 intervals, all within 20 ms of an
onset) are timing artefacts and are not used. Anything faster than about 12 ms (including the 11.7 ms PL2 window)
is below the resolution; the first fully loaded interval starts 12–23 ms after the onset.

| Phase (median over 18 cycles, socket 0) | ctrl GB/s | uncore GHz | core MHz (APERF) | pkg W | PCU power clip | ctrl/GHz |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| read 56, constants: idle before | 0 | 2.50 | 2600 | 239–248 | 0% | — |
| read 56, constants: 0.1–1.6 s | 510 | 1.57 | 2585 | 374 | 100% | 324 |
| read 56, constants: 1.9–2.45 s | 544 | 1.60 | 2000 | 347 | 100% | 341 |
| read 56, random: 0.1–1.6 s / 1.9–2.45 s | 502 / 512 | 1.51 / 1.51 | 2478 / 1911 | 377 / 348 | 100% | 332 / 339 |
| Copy NT 56, constants: 0.1–1.6 s / 1.9–2.45 s | 568 / 567 | 1.58 / 1.58 | 2586 / 2586 | 349 / 350 | 100% | 360 / 359 |
| read 28, constants: 0.1–1.6 s / 1.9–2.45 s | 392 / 375 | 2.38 / 2.20 | 2313 / 2198 | 379 / 352 | 100% | 164 / 170 |

Highest single intervals at 56 cores: Copy NT 730 ctrl GB/s at 2.02 GHz uncore (κ 361), 51 ms after onset; read
constants 659 at 1.84 GHz (κ 358) and random 616 at 1.70 GHz, both at 1.7 s, the moment the core clock falls. Every
interval with real traffic at 56 cores is clipped (no 56-core interval with clip < 5%); unclipped intervals occur
only with 28 cores in the first 25–35 ms (126 intervals, 340–420 GB/s at 2.2–2.5 GHz).

**What the burst shows (measured).** (1) The PCU clips the uncore within the first fully loaded interval
(≤ 23 ms) after 6 s idle at 56 cores: no unconstrained state is observable at this resolution. (2) For the first
1.6–1.7 s the package runs above PL1 (370–395 W, below PL2 420 W), and that headroom goes to the **cores**
(2.5–2.6 GHz busy-waiting on memory), not to the uncore (1.51–1.57 GHz). When the PL1 average catches up the PCU
lowers the cores to 1.9–2.0 GHz; the uncore then rises slightly and the read bandwidth goes **up** by 7% (510 → 544,
constants). Copy NT keeps its cores at 2.59 GHz throughout at 350 W and never changes phase. (3) All 56-core points
between 1.5 and 2.02 GHz fall on the clipped line with κ 324–361. (4) Kernel per-pass rate and controller rate in
the same bins agree within 1–2.5%.

**What it cannot show.** Bandwidth at 56 cores with the uncore above 2.02 GHz: no such point exists, so the line
above 2.0 GHz is an extrapolation (section 3). It also cannot separate a PL2 response from a PL1 one at the start
(both act inside the first interval), and it cannot show what happens without PL1, because PL1 and PL2 are both
active on every cycle.

**Against the predictions.** Read 56 constants, first 0.3–1.2 s: package 380–420 predicted, 374 measured (miss, just
below); uncore 1.75–2.20 predicted, 1.57 (miss); ctrl 600–720 predicted, 510 (miss); κ 330–380 predicted, 324 (miss);
"then decays to ≈ 570 with τ 0.5–1.5 s" (miss: it rises to 544 at 1.7 s). Unclipped 10 ms interval at 56 cores
(P ≈ 25%): did not occur. Read random first-second 560–670: 502 (miss). Copy NT first-second peak 680–790: 50 ms bin
peak 642, single-interval peak 730 (miss on the bin median, inside on the single interval). Read 28 constants: clip
< 50% at the start (hit for the first 2–3 intervals only), uncore 2.4–2.5 (2.30–2.40: miss by a little), ctrl
380–420 (392: hit), κ 150–175 (164: hit). Kernel against controller within 5%: hit. The central assumption behind
the burst predictions, that the above-PL1 headroom would raise the uncore clock, is **wrong**: on this node the PCU
spends it on the core clock.

### 2.6 `mix` (job 6101243, `flat-nocap_mix-20261213T184750Z`, 18:48–18:58)

42 of 42 launches accepted (0 wrong, 0 thermal-limit cycles, max package 58 °C). All 56 cores on socket 0, HBM,
6 s per launch, 3 rotated repeats; `useful` is useful (modelled) bytes over the time of the passes inside the steady
window (see the reduction note below), `ctrl` the controller bytes of socket 0 in the same window.

| Traffic (56 cores, random unless stated) | useful GB/s [range] | ctrl GB/s | uncore GHz | Bzy MHz | pkg W | ctrl/GHz | Δ useful vs read |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| read (reference) | 543.1 [541.4–555.3] | 543.1 | 1.56 | 1767 | 351 | 349 | — |
| 4 reads : 1 NT write | 541.5 [541.0–542.7] | 541.3 | 1.53 | 1666 | 347 | 354 | −0.3% |
| 3 : 1 NT | 561.6 [559.7–565.5] | 560.9 | 1.54 | 1585 | 348 | 365 | +3.4% |
| 2 : 1 NT (Triad shape) | 571.8 [570.7–574.1] | 564.3 | 1.54 | 1544 | 349 | 369 | +5.3% |
| **1 : 1 NT (Copy shape)** | **610.7 [609.5–617.6]** | 602.2 | 1.64 | 2105 | 349 | 369 | **+12.4%** |
| 2 : 1 ordinary stores | 561.5 [561.1–564.6] | 558.9 | 1.50 | 1599 | 349 | 375 | +3.4% |
| 1 : 1 ordinary stores | 599.5 [598.0–599.9] | 590.5 | 1.55 | 1918 | 349 | 380 | +10.4% |
| write only, NT (constant written) | 499.3 [498.5–500.5] | 499.6 | 2.09 | 2600 | 348 | 240 | −8.1% |
| write only, ordinary stores | 481.8 [480.5–483.5] | 462.5 | 1.91 | 2558 | 348 | 241 | −11.3% |
| read, constants | 583.6 [581.0–585.1] | 578.3 | 1.65 | 1908 | 350 | 351 | +7.5% |
| 1 : 1 NT, constants | **652.3** [650.9–653.4] | 641.5 | 1.73 | 2212 | 349 | 371 | +20.1% |
| 2 : 1 / 3 : 1 / 4 : 1 NT, constants | 628.9 / 610.2 / 587.5 | 622.9 / 609.0 / 586.9 | 1.68 / 1.67 / 1.65 | | 348–350 | 371 / 364 / 355 | |

PCU power clipping 100% in every configuration. Decision rule (more than 5% over the same-block reference, launch
ranges apart, consistent with controller bytes): **Copy-shaped traffic (1 : 1, NT or ordinary) passes** (+12.4% and
+10.4% useful, +10.9% and +8.7% controller); 2 : 1 NT passes narrowly (+5.3% useful, but only +3.9% controller: not
consistent, so not counted); constants against random are a data-pattern effect (section 2.11), not a traffic lever.
The gain of the Copy shape has two parts: κ is 6% higher than for the read (369 against 349: a read and a write per
line pair keep the controllers busier per uncore cycle) and the uncore runs 5% faster at the same 350 W. Write-only
traffic shows the opposite: the uncore runs at 1.9–2.1 GHz but κ falls to 240, so the controllers, not the uncore
clock, limit pure writes.

**Write-allocate.** Ordinary (non-NT) full-line 512-bit stores generate no read-for-ownership traffic: controller
bytes equal the useful bytes for Copy and Triad with ordinary stores (−1.5%, −0.5%) and are *below* them for pure
writes (462.5 against 481.8, −4%). The 4% gap of the pure-write case is not explained (the kernel's useful bytes are
exact; possibly writes still resident in the LLC at the window edges or a write-CAS counting gap); it is the largest
controller/useful disagreement of the campaign and is reported, not used.

**Reduction note (bug found and fixed before use).** With the median-pass convention (`kernel`, as E6/E7) the read
came out 3–4% *above* its controller bytes (601.0 against 578.3), which is impossible for an 8 GiB array. Cause:
the per-pass rates of 14 ms read passes are skewed (5th/50th/95th percentile 504 / 601 / 656 GB/s) and their
median overstates the throughput; each pass is its own parallel region with an implicit barrier, and the pass times
add up to the launch span, so bytes over time (the mean) is exact. `launches.py` now reports `useful_gbs`, bytes
over time of the passes in the same steady window as perf, and the median as before. With it, useful and controller
bytes agree within −1.5% to +1.3% across all NT and read configurations of this block. Anchor values under this
reduction: constants 573.1, random 534.9 useful GB/s (median-pass 569.4 / 524.4; controller unchanged).

**Against the predictions** (scored on useful GB/s; the predictions said "kernel"). Read random 515–535 → 543.1
(miss, +1.5%); read constants 560–580 → 583.6 (miss, +0.6%); 4 : 1 random 545–575 → 541.5 (miss, −0.6%), constants
585–615 → 587.5 (hit); 3 : 1 560–595 / 610–640 → 561.6 / 610.2 (hit / hit); 2 : 1 570–600 / 625–650 → 571.8 / 628.9
(hit / hit); 1 : 1 590–625 / 640–665 → 610.7 / 652.3 (hit / hit). Write-only NT 620–700 → 499.3 (**miss**, −20%),
controller within 3% of useful (hit), uncore 1.75–1.95 → 2.09 (miss). Ordinary-store Triad / Copy 560–600 / 550–600
→ 561.5 / 599.5 (hit / hit), controller within ±10% (hit). Write-only ordinary stores 300–380 useful, 600–720
controller → 481.8 / 462.5 (**miss**: no write-allocate). All configurations clipped at 345–365 W (hit); κ of Copy /
Triad 1.06 × read (hit); best useful rate Copy NT constants 652 < 700 (hit); nothing reaches 1,000 (hit).

### 2.7 `cores` and `conc` (jobs 6101251 and 6101247; `flat-nocap_cores-20261213T191130Z`, `flat-nocap_conc-20261213T185840Z`)

27 of 27 and 48 of 48 launches accepted (0 wrong, 0 thermal-limit cycles, max package 58 °C). HBM read, random data,
6 s launches; every configuration clipped 100% at 347–351 W. `conc` variants are compared with the `cores` read of
the same core count and placement (close), run 13 minutes later on the same node.

| Cores (read, random) | useful GB/s | ctrl GB/s | uncore GHz | Bzy MHz | ctrl/GHz | pJ / useful B | Δ vs 56 close |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 28 close / spread | 377.9 / 379.7 | 375.9 / 378.0 | 2.00 / 1.98 | 2400 / 2433 | 189 / 191 | 925 / 919 | −29.9% / −29.6% |
| 32 spread | 417.0 | 413.3 | 1.90 | 2230 | 216 | 837 | −22.7% |
| 36 close | 448.6 | 446.2 | 1.84 | 2081 | 242 | 780 | −16.8% |
| 42 close / spread | 486.5 / 494.3 | 483.3 / 490.4 | 1.75 / 1.75 | 1980 / 1955 | 276 / 280 | 717 / 705 | −9.8% / −8.3% |
| 48 close / spread | 509.7 / 525.0 | 507.5 / 521.9 | 1.65 / 1.65 | 1883 / 1829 | 308 / 316 | 681 / 665 | −5.5% / −2.6% |
| **56 close (reference)** | **539.2** | 531.5 | 1.52 | 1786 | 348 | 646 | — |

| `conc` variant | 56 cores: Δ useful | 42 cores | 28 cores |
| --- | ---: | ---: | ---: |
| 4 streams per thread | +0.7% | +0.3% | −0.3% |
| 8 streams | +0.5% | | −0.7% |
| software prefetch 8 / 16 / 32 / 64 lines ahead, to L2 | — / — / −1.3% / — | | −1.3% / −1.0% / −0.9% / −1.1% |
| prefetch 32 lines, to L1 | | | +0.1% |
| 4 streams + prefetch 32 to L2 | −3.0% | −3.9% | −3.2% |
| 256-bit loads | −0.9% | | −4.0% |

**What this shows.** Under the 350 W clip, removing reading cores raises the uncore clock (1.52 → 2.00 GHz from 56
to 28 cores) but lowers bytes per uncore cycle faster (κ 348 → 189), so bandwidth falls monotonically with core
count; spread placement helps by 0.5–3%. No concurrency variant changes a core's output by more than 4% in either
direction, at 28 cores or at 56: extra streams and software prefetch do not add lines in flight. At 28 cores this
points to a per-core limit on outstanding misses (derived, Little's law: 13.5 GB/s per core = 211 M lines/s; with
the 200–210 ns loaded HBM latency measured in `uloaded`, about 42–44 lines in flight per core, the size of an L2
miss queue of 48 entries). At 56 cores the same per-core concurrency would carry 56 × 13.5 = 756 GB/s at a 2.0 GHz
uncore; the measured 539 is set by the clipped uncore, not by concurrency.

**Lever verdict.** No core count, placement or concurrency variant moves the ceiling: all are within 5% of, or
below, the 56-core read. pJ per useful byte is lowest at 56 cores (646): at a pinned 350 W, the most bytes is also
the cheapest bytes.

**Against the predictions.** `cores` close 28 / 36 / 42 / 48 / 56: 365–400 / 430–470 / 465–505 / 495–525 / 512–535
→ 377.9 / 448.6 / 486.5 / 509.7 / 539.2 (hit ×4; 56 a miss by +0.8%); uncore 2.0–2.25 at 28 (2.00, hit) to 1.47–1.55
at 56 (1.52, hit); clipping ≥ 95% from 28 cores (hit). Spread − close at 28 / 32 / 42 / 48: +0 to +8% / 0 to +6% /
±3% / ±2% → +0.5% (hit) / not measurable (no 32-core close run) / +1.6% (hit) / +3.0% (miss). No count below 56
higher by more than 5% (hit). `conc`: 56-core variants within −5% to +3% (hit, all five); 28 cores with 4 / 8
streams +0 to +10% → −0.3% / −0.7% (miss, both, by less than 1%); L2 prefetch 8 / 16 / 32 / 64 +0–5% / +0–12% ×3 →
−1.0% to −1.3% (miss, all four, by about 1%); L1 prefetch −10% to +3% → +0.1% (hit); best 28- or 42-core
configuration against the 56-core read 0.80–0.98 → 0.917 (42 spread, hit); P(> 1.05) ≈ 15%: did not occur.

### 2.8 `heat` (job 6101254, `flat-nocap_heat-20261213T192015Z`, 19:20–19:30)

21 of 21 launches accepted (two processes per launch started together, overlap ≥ 0.95, 0 thermal-limit cycles, max
package 57 °C). Readers: HBM read, random data, 8 s; neighbours on the remaining cores of socket 0 (bound to DDR,
no memory traffic) idle, spinning on `pause`, spinning on `tpause` (C0.2) or running AVX-512 FMA; or 56 FMA cores on
socket 1.

| Readers + neighbours | useful GB/s | ctrl GB/s | uncore GHz | Bzy MHz (socket 0) | pkg W s0 / s1 | Δ useful vs idle neighbours |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 42 + 14 idle (reference) | 488.4 | 489.1 | 1.78 | 1966 | 354 / 183 | — |
| 42 + 14 `tpause` | 483.6 | 483.1 | 1.75 | 1909 | 352 / 184 | −1.0% |
| 42 + 14 `pause` | 479.0 | 479.9 | 1.73 | 1918 | 354 / 183 | −1.9% |
| 42 + 14 FMA | 467.9 | 470.7 | 1.75 | 1714 | 353 / 188 | −4.2% |
| 28 + 28 idle (reference) | 378.1 | 377.7 | 2.03 | 2404 | 354 / 202 | — |
| 28 + 28 FMA | 350.0 | 350.6 | 1.93 | 1924 | 352 / 198 | −7.4% |
| 56 on socket 0 + 56 FMA on socket 1 | 532.3 | 543.6 | 1.56 | 1827 | 355 / 280 | −1.3% vs `cores` 56 |

**What this shows.** Every neighbour type costs the readers something and nothing helps, so "pausing" idle cores
is not a lever: idle (C1 via HLT) is already the cheapest state available to a user, and `tpause`/`pause` spin only
adds cost. Under the clip, extra core work is paid mostly by the cores themselves (the busy clock falls from 1966 to
1714 MHz with 14 FMA neighbours) and only a little by the uncore (−0.03 GHz): the PCU does not take the FMA power
from the uncore one-for-one. Socket 1's load does not reach socket 0 (PL1 is per package). The converse experiment,
lowering the readers' own core clock to give the uncore more power, needs a core-clock cap and is on the admin list;
the only in-hand evidence for its size is the burst (section 2.5), where the PCU itself moved the cores from 2.59
to 2.0 GHz and the read rate rose 7% at nearly the same uncore clock.

**Against the predictions.** 42 + idle 465–505, uncore 1.75–1.95 → 488.4, 1.78 (hit). `pause` / `tpause`
−1 to −6% / 0 to −4%, uncore −0.02 to −0.10 → −1.9%, −0.04 / −1.0%, −0.02 (hit / hit). 14 FMA −5% to −20%, uncore
−0.10 to −0.35, package 345–365 W → −4.2%, −0.03 GHz, 353 W (**miss** on size: smaller than predicted; package hit).
28 + 28 FMA −10% to −30% → −7.4% (**miss**, smaller). 56 + socket-1 FMA: socket 0 within ±2% → −1.3% (hit); socket 1
"at its own PL1" → 280 W (**miss**: 56 FMA-spinning cores stay at 280 W, below PL1).

### 2.9 `pages` (job 6101256, `flat-nocap_pages-20261213T192958Z`, 19:30–19:37)

21 of 21 launches accepted. 56-core HBM read, random data, 6 s; array size varied (THP default `always`), and the
8 GiB array with THP disabled (`madvise(MADV_NOHUGEPAGE)`, 34 MB of 8.6 GB in huge pages) and requested explicitly.

| Array (read, 56 cores) | useful GB/s | ctrl GB/s | ctrl / useful | pass ms | uncore GHz | Δ useful vs 8 GiB |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 256 MiB | 481.6 | 207.0 | 0.43 | 0.56 | 1.68 | −11.5% |
| 1 GiB | 539.1 | 482.9 | 0.90 | 2.0 | 1.52 | −0.9% |
| 4 GiB | 535.4 | 515.2 | 0.96 | 8.2 | 1.53 | −1.6% |
| **8 GiB (reference)** | **543.9** | 540.5 | 0.99 | 16.1 | 1.55 | — |
| 16 GiB | 534.9 | 525.2 | 0.98 | 31.7 | 1.51 | −1.7% |
| 8 GiB, THP off (4 KiB pages) | 535.7 | 534.3 | 1.00 | 15.9 | 1.55 | −1.5% |
| 8 GiB, THP requested | 538.2 | 539.9 | 1.00 | 15.9 | 1.55 | −1.0% |

**What this shows.** From 1 GiB up, the rate does not depend on array size or page size (within 1.7%); 4 KiB pages
cost 1.5%, inside the day-to-day spread. Controller bytes below useful bytes at 1 and 4 GiB are cache hits, not a
counting gap: the fraction served from cache (10% at 1 GiB, 4% at 4 GiB) matches the 112.5 MB L3 holding a fixed
part of the array between passes (112.5 MB / 1.07 GB = 10.5%), which a strictly LRU cache would not do on a cyclic
sweep. 1 GiB hugepages cannot beat the 2 MiB THP case by more than its 1.5% margin over 4 KiB pages: **page size is
not a lever**, and the admin request for 1 GiB pages is ranked last.

**Against the predictions.** 1 / 4 / 8 / 16 GiB within ±3% of each other (hit; 8 GiB 543.9 = `mix` read 543.1).
256 MiB kernel 480–600 (481.6, hit at the edge); controller 0.70–1.00 × kernel (0.43, **miss**: more L3 reuse than
predicted). THP off −3% to −12% (−1.5%, **miss**: smaller); THP requested ±2% (−1.0%, hit).

### 2.10 `tiers` (job 6101258, `flat-nocap_tiers-20261213T193743Z`, 19:37–19:47)

21 of 21 launches accepted (processes started together, overlap ≥ 0.95, 0 thermal-limit cycles, max package 59 °C).
Socket 0 split between HBM and DDR readers, the DDR readers alone, and both sockets at once. Per-process rates are
bytes over time in the steady window; sums are over the processes.

| Configuration (read, random unless stated) | HBM part | DDR part | sum, useful GB/s | Δ vs `cores` 56 (539.2) | uncore GHz | pkg W |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 52 HBM + 4 DDR | 499.5 | 36.6 | 536.1 | −0.6% | 1.61 | 370 |
| 48 HBM + 8 DDR | 469.2 | 70.2 | 539.2 | 0.0% | 1.63 | 368 |
| 42 HBM + 14 DDR | 418.0 | 108.3 | 526.2 | −2.4% | 1.65 | 373 |
| 8 DDR alone / 14 DDR alone | | 130.2 / 212.5 | | | 2.50 / 2.50 | 308 / 339 (0% clip) |
| **both sockets, read** | 542.3 + 550.9 | | **1,092.0** | per socket +0.6% / +2.2% | 1.59 / 1.62 | 356 / 355 |
| **both sockets, Copy NT** | 618.2 + 619.2 | | **1,237.4** | vs `mix` Copy 610.7: +1.2% / +1.4% | 1.64 / 1.70 | 351 / 351 |

**What this shows.** Adding DDR traffic to the same 350 W socket does not add bandwidth: every DDR byte gained is
an HBM byte lost, because the DDR readers share the clipped uncore (the 14 DDR readers deliver 108 GB/s in the split
against 212 alone, 0.51 ×). The best split is 48 + 8 at 539.2, equal to HBM alone. Two sockets are two independent
350 W budgets: the node delivers twice one socket within 2%, **1,092 GB/s read and 1,237 GB/s Copy-shaped** (useful;
controller 1,107 and 1,225).

**Against the predictions.** Splits within −3% to +3% of the 56-core HBM read (hit ×3). DDR inside the split against
alone 0.55–0.80 → 0.54 / 0.51 (**miss**, both slightly lower). Both sockets read 1,030–1,090 → 1,092.0 (**miss**, +0.2%);
Copy NT 1,150–1,260 → 1,237.4 (hit); each socket within 3% of its one-socket value (hit, read and Copy).

### 2.11 Closing anchor (job 6101261, `flat-nocap_anchor-20261213T194728Z`, 19:47–19:53) and the data pattern

6 of 6 launches accepted. The same configurations as the opening anchor, 2 h 8 min later, after every other block.

| 56-core HBM read | opening useful / ctrl | closing useful / ctrl | Δ useful | uncore GHz open / close |
| --- | ---: | ---: | ---: | ---: |
| constants | 573.1 / 572.4 | 580.6 / 575.3 | +1.3% | 1.63 / 1.64 |
| random | 534.9 / 521.2 | 538.2 / 534.1 | +0.6% | 1.51 / 1.53 |

**Drift over the session: pass** (≤ 1.3% useful, ≤ 2.5% controller). `MSR_PKG_POWER_LIMIT` reads
`0x80878d2000158af0` (locked) on both packages at the end, as at the start. Against the phase-1 anchor rows, the
closing values miss the constants ranges by under 1% on the high side (controller 575.3 against 540–570, uncore 1.64
against 1.55–1.63) and the random controller range by 0.8% (534.1 against 505–530); random uncore 1.53 is a hit.

**Data pattern.** Constants against random data, same kernel and day: read +7.1% (anchor), +7.5% (`mix`); Copy NT
+6.8%; Triad-shaped +10.0%; 3 : 1 +8.7%; 4 : 1 +8.5%. With constants the uncore runs 0.09–0.14 GHz faster at the same
350 W, i.e. moving constant data costs less uncore power, which the clipped PCU turns into clock. Random mantissas are
the default here because real data are not constant; every lever comparison above is made within one data pattern.

## 3. Analysis

Code: `analysis/ceiling/levers.py` (lever table), `model.py` (ceiling model), `gap.py` (gap decomposition), figures in
`figures/09_hbm_ceiling/` from `notebooks/09_hbm_ceiling.ipynb` (generator `scripts/hbm_ceiling_notebook.py`); tables in
`data/processed/hbm_ceiling/`. Every 1 TB/s comparison below is in **controller** bytes of one socket; for the
memory-bound configurations used here useful and controller bytes agree within 1–2%.

### 3.1 Lever table (`levers.csv`, figure `levers`)

60 lever configurations over 6 blocks (68 rows with the two anchors and `sustained`; the 2 rejected rows are its 1.5 s calibration launches), each the median of 3 rotated launches, compared with the same block's reference
(constants with constants). Only one family passes the 5% rule:

| Lever | Configuration | useful GB/s | ctrl GB/s | uncore GHz | pJ / useful B | Δ useful vs ref | verdict |
| --- | --- | ---: | ---: | ---: | ---: | ---: | --- |
| traffic shape | 1 : 1 NT (Copy), random | 610.7 | 602.2 | 1.64 | 572 | +12.4% vs read | **moves** |
| traffic shape | 1 : 1 ordinary stores, random | 599.5 | 590.5 | 1.55 | 583 | +10.4% | **moves** |
| traffic shape | 1 : 1 NT, constants | 652.3 | 641.5 | 1.73 | 535 | +11.8% vs read const | **moves** |
| traffic shape | 2 : 1 NT, constants | 628.9 | 622.9 | 1.68 | 553 | +7.8% | **moves** |
| traffic shape | 2 : 1 NT, random | 571.8 | 564.3 | 1.54 | 610 | +5.3% | useful only |
| core count / placement | 28–48 cores, close or spread | 378–525 | | 1.65–2.00 | 665–925 | −2.6% to −29.9% | within 5% or lower |
| concurrency | streams, prefetch, 256-bit loads (28/42/56 cores) | | | | | −4.0% to +0.7% | within 5% |
| idle-core state | `pause` / `tpause` / FMA neighbours | | | | | −1.0% to −7.4% | within 5% or lower |
| pages | 1–16 GiB, 4 KiB / 2 MiB pages | | | | | −1.7% to 0% | within 5% |
| tiers | HBM + DDR splits | 526–539 | | 1.61–1.65 | 683–709 | −2.4% to 0% | within 5% |
| data pattern (not a lever) | constants vs random | | | | | +6.8% to +10.0% | — |

The traffic-shape gain is a change of *workload*, not of the machine: a read-only code cannot use it. For a fixed
workload nothing in our hands moves the per-socket bandwidth by more than 5%.

### 3.2 Ceiling model (`ceiling_fits.csv`, figure `bandwidth_vs_uncore`)

Every clipped 56-core HBM launch and every loaded burst interval lies on a proportional line, controller GB/s =
κ × uncore GHz, with κ set by the traffic shape:

| Points | family | n | uncore GHz range | κ (GB/s per GHz) [5–95%] | at 2.5 GHz, proportional | at 2.5 GHz, least squares [95% PI] |
| --- | --- | ---: | --- | --- | ---: | ---: |
| 6 s launches | read | 53 | 1.49–1.66 | 348 [337–351] | 869 [841–878] | 923 [888–959] |
| 6 s launches | Copy NT | 6 | 1.62–1.73 | 371 [368–371] | 928 [921–928] | 952 [915–990] |
| burst intervals | read | 7,102 | 1.38–1.89 | 332 [316–350] | 829 [789–875] | (not used: correlated intervals) |
| burst intervals | Copy NT | 3,502 | 1.38–2.02 | 358 [341–365] | 895 [852–914] | (not used) |

**Estimate (one socket, Quadrant, uncore at its 2.5 GHz maximum): read 830–960, Copy-shaped 850–990 controller GB/s.**
The spread is the spread between fit forms and point sets. The 2.5 GHz value lies 0.5 GHz beyond the highest measured
56-core point (2.02 GHz, one burst interval); a mesh or HBM-device limit above 2.02 GHz would lower it, and nothing
in this data can show one. Reference lines (all controller-side numbers): 1,000 (Intel, "up to"), 869 (the firmware's
HMAT bandwidth entry: equal to the proportional read estimate), ~820 (Reguly et al., measured), 1,638 (HBM2e
interface, 4 stacks × 409.6 GB/s).

### 3.3 Gap decomposition (`gap.csv`, figure `gap_waterfall`)

| Step (one socket, controller GB/s) | label | value | factor |
| --- | --- | ---: | ---: |
| Quadrant, 56-core read, 350 W, node 14 | measured | 532 | — |
| + Copy-shaped traffic | measured | 602 | × 1.13 |
| + SNC4 clustering (node 13, ordinary-store Copy, 4 × 14 cores on local HBM) | measured, other node | 756 | × 1.26 |
| + uncore at 2.5 GHz (no power clip) | estimated | 1,184 [1,142–1,215] | × 1.57 |

| Configuration | κ | at 2.5 GHz (estimated) | uncore GHz needed for 1,000 GB/s |
| --- | ---: | ---: | ---: |
| Quadrant read | 349 | 872 [841–895] | 2.87 (above the 2.5 GHz maximum) |
| Quadrant Copy | 368 | 920 [888–945] | 2.72 (above the maximum) |
| SNC4 read | 395 | 988 [954–1,015] | 2.53 (at the maximum) |
| SNC4 Copy | 474 | 1,184 [1,142–1,215] | 2.11 |

Reading of the gap between the measured 532 and 1,000: the **power limit** (the clipped uncore clock) is the
largest single factor: × 1.57–1.64 depending on the configuration's clip point. In **Quadrant it is not sufficient**:
even unclipped, a 56-core read or Copy needs a 2.7–2.9 GHz uncore for 1,000 GB/s, above the part's 2.5 GHz maximum.
The **clustering mode** (× 1.26 measured, on the other node) and the **traffic shape** (× 1.13) are what make 1,000
reachable at all: SNC4 Copy needs 2.11 GHz, which only a higher power limit can buy. The "unexplained" remainder is
zero by construction in this bridge; its real size is whatever a future 2.5 GHz measurement falls short of the
proportional line (mesh or HBM-device saturation), which this campaign cannot measure.

## 4. Prediction scorecard

A row is a hit only if every quantity in it hits; most misses are narrow ranges missed by under 2%.

| Phase | rows | hits | misses | what was wrong |
| --- | ---: | ---: | ---: | --- |
| 1 (replicas, anchor) | 20 | 15 | 5 | December 0–2.5% above October where 1–5% below was expected; the 14-core read is now 23% clipped |
| 2 (levers) | 32 | 13 | 19 | **burst**: the over-PL1 headroom goes to the cores, not the uncore (mechanism wrong); **write-only**: no write-allocate, and κ falls to 240; **heat**: neighbour costs a third to a half of the predicted size; **conc** at 28 cores: −1% instead of +0–12%; the rest within 1–2% of range edges |

No prediction was edited after its block ran (phase-1 frozen in `6f9f471`, phase-2 in `86c9b97`).
