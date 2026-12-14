# HBM ceiling on node 14: is anything left between ~560 GB/s and "up to 1 TB/s"?

Status: phases 1–2 complete (2026-12-13; analysis corrected after the independent review, [HBM_CEILING_REVIEW.md](HBM_CEILING_REVIEW.md)); phase 3, the 2.0 GHz uncore floor set by the administrators, complete (2026-12-14, §1c, §2.13, §4.1): the PCU overrides the floor under PL1 and nothing gains. Campaign log: [HBM_CEILING_LOG.md](HBM_CEILING_LOG.md).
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

## 1c. Predictions, phase 3: the 2.0 GHz uncore floor (frozen 2026-12-14, before the `floor` block ran)

**Change under test.** On 2026-12-14 the administrators set the uncore minimum of both packages of node 14 to
2.0 GHz (`min_freq_khz` = 2000000 in `intel_uncore_frequency/package_0{0,1}_die_00`, up from 800000). This is
admin request 1 of [NODE14_ADMIN_NOTE.md](NODE14_ADMIN_NOTE.md) at its middle setting. PL1 (350 W, locked) is not
changed. The `floor` block reruns the 350 W reference launches unchanged: the same functions, labels and lengths as
`anchor`, `mix`, `cores` and `tiers`, in one rotation of 3 repeats, then the 120 s sustained random read. The block
refuses to start unless both packages read 2000000, and it records that readback.

**Baselines.** Every comparison is with the same configuration on 2026-12-13 (§2, corrected reduction of §2.12).
The day-to-day level is 5%, and day drift cannot be separated from the floor: there is no way back to an 800 MHz
minimum without root. Two configurations whose uncore already ran at or above 2.0 GHz at 350 W serve as in-block
controls for drift: 28 cores (2.00 GHz) and NT write-only (2.08 GHz).

**Expected mechanism.** PL1 still binds, so the package stays at 350 W and the PCU keeps clipping for power. If the
PCU honours the floor under the power limit, the uncore runs at ≥ 2.0 GHz, and the power it needs is taken from the
cores, whose clock falls. Bandwidth then follows the κ line of §3.2 to 2.0 GHz. If the PCU overrides the floor under
PL1, nothing changes.

Model values at 2.0 GHz from the 13 Dec points (`model.estimate(..., target=2.0)`, controller GB/s, estimated):

| Fit | Read | Copy NT |
| --- | --- | --- |
| launch κ | 695 | 741 |
| burst κ | 663 | 716 |
| burst least squares, constants / random | 632 / 640 | 699 / – |

| Configuration (socket 0 unless stated) | Quantity | Prediction | Basis | Confidence |
| --- | --- | --- | --- | --- |
| all 56-core launches | uncore GHz (perf, steady) | ≥ 1.97 in every accepted launch; P ≈ 0.75. Otherwise (P ≈ 0.25) the PCU overrides the floor under PL1, and every row below collapses to "within 5% of 13 Dec" | floor written through the documented sysfs interface; how the PCU ranks it against RAPL is undocumented | medium |
| all launches | package W, PCU power-clip share | 345–352 W; ≥ 99% clipped (**the floor does not remove the clipping**: PL1 is unchanged) | PL1 350 W locked | high |
| 56-core read, random | busy core MHz | 1,200–1,600 (13 Dec 1,786); the uncore's extra power comes out of the cores | 350 W shared budget | medium |
| `anchor` / `mix` / `cores` 56-core read, random | useful GB/s | 630–700 (+17–30% on 535–543); controller GB/s in the same direction | read model range at 2.0 GHz | medium |
| `anchor` / `mix` read, constants | useful GB/s | 640–720 (+10–24% on 573–584); uncore 2.00–2.15 GHz | κ 350 at 1.64–1.65 GHz | medium |
| `mix` Copy 1:1 NT, random / constants | useful GB/s | 705–765 / 710–780 (+15–25% / +9–20% on 610.7 / 652.3) | Copy model range, useful/ctrl 1.02 | medium |
| `mix` Triad 2:1 NT, random | useful GB/s | 690–750 (+21–31% on 571.8) | κ 368 at 1.53 GHz | medium |
| `mix` write-only NT | useful GB/s | within 5% of 499.3 (control: uncore already 2.08 GHz) | 13 Dec | high |
| `cores` 28 close | useful GB/s; uncore | within 5% of 377.9; 2.0–2.2 GHz (control) | 13 Dec at 2.00 GHz | high |
| `cores` 42 / 48 close | useful GB/s | 520–565 / 575–640 (on 486.5 / 509.7) | κ to 2.0 GHz, capped by 13.5 GB/s per core | medium |
| `cores` | best core count | 56 (no count below 56 within 5% of it) | every count now runs the same uncore clock, so more lines in flight wins | medium |
| `tiers` both sockets, read / Copy NT, random | useful GB/s, node total | 1,260–1,400 / 1,420–1,540 (on 1,092 / 1,237) | 2 × one socket | medium |
| 56-core read, random | κ (controller GB/s per uncore GHz) | 310–355 (13 Dec 347) | burst least squares gives 314 at 2.0 GHz, launch κ 347 | medium |
| model test | 56-core read random and Copy random, controller GB/s | inside the 2.0 GHz model range above (read 632–695, Copy 699–741); a point outside it by more than 5% refutes the κ-line extrapolation | §3.2 | medium |
| sustained 120 s, random | stability | median of the last 20 s within ±2% of seconds 2–22; uncore ≥ 1.97 GHz throughout; package ≤ 68 °C; no thermal stop | 13 Dec sustained (60 °C at 350 W; package power does not change) | high |
| every configuration | 1 TB/s | no socket reaches 1,000 GB/s, useful or controller; Quadrant would still need 2.7–3.3 GHz | §3.2 | high |
| node, idle | package W at the start snapshot | +0–25 W per package against 13 Dec (the uncore idles at 2.0 instead of ~1.5 GHz) | uncore power at idle | low |

Decision rule: the same as §1b, with the 13 Dec configuration as the reference. "The floor works" means that the
56-core read, random, gains more than 5% in useful and controller GB/s, with non-overlapping launch ranges, while
both controls stay within 5%.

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

| 120 s HBM read, socket 0 | useful GB/s | ctrl GB/s | uncore GHz | Bzy MHz | pkg W | clip | max °C |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| constants | 579.8 | 574.8 | 1.64 | 1900 | 349 | 100% | 61 |
| random | 537.3 | 534.4 | 1.54 | 1781 | 350 | 100% | 60 |

*Values after the review correction (section 2.12): useful = bytes over time in the steady window, controller and
power = time-weighted means. The first version of this table gave median-pass rates (574.8 / 527.1) as "kernel" and
interval medians as controller (574.2 / 528.7).*

Median of the last 20 s over seconds 2–22: 1.001 (constants), 1.002 (random); uncore within ±0.003 GHz.

**Against the predictions.** Controller, constants 574.8 against 540–570: miss by +0.8%; random 534.4 against
505–530: miss by +0.8% (a hit at 528.7 with the first reduction). Stability rows all hit. Nothing slower than the 1 s PL1 window acts: the 6 s lever launches see the steady state.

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
the burst predictions, that the above-PL1 headroom would raise the uncore clock, is **wrong for this block**: after
6 s idle the PCU spends it on the core clock. *Added after the review:* it is not a general rule. In the first 1.5 s
of the back-to-back 6 s launches of the other blocks (376–378 W), the uncore rises by more than 0.05 GHz in 23 of 48
56-core configurations (by 0.06–0.25 GHz, controller +3% to +9%) and stays within ±0.05 GHz in the other 25. The
operating point above PL1 depends on the launch's history, not on the budget alone. The core-clock effect at a
fixed uncore clock is +7% with constants and +2% with random data (table above).

### 2.6 `mix` (job 6101243, `flat-nocap_mix-20261213T184750Z`, 18:48–18:58)

42 of 42 launches accepted (0 wrong, 0 thermal-limit cycles, max package 58 °C). All 56 cores on socket 0, HBM,
6 s per launch, 3 rotated repeats; `useful` is useful (modelled) bytes over the time of the passes inside the steady
window (see the reduction note below), `ctrl` the controller bytes of socket 0 in the same window.

| Traffic (56 cores, random unless stated) | useful GB/s [range] | ctrl GB/s | uncore GHz | Bzy MHz | pkg W | ctrl/GHz | Δ useful vs read |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| read (reference) | 543.1 [541.4–555.3] | 538.4 | 1.55 | 1767 | 349 | 348 | — |
| 4 reads : 1 NT write | 541.5 [541.0–542.7] | 543.8 | 1.53 | 1666 | 349 | 354 | −0.3% |
| 3 : 1 NT | 561.6 [559.7–565.5] | 561.0 | 1.54 | 1585 | 349 | 365 | +3.4% |
| 2 : 1 NT (Triad shape) | 571.8 [570.7–574.1] | 565.6 | 1.53 | 1544 | 349 | 368 | +5.3% |
| **1 : 1 NT (Copy shape)** | **610.7 [609.5–617.6]** | 599.5 | 1.63 | 2105 | 349 | 368 | **+12.4%** |
| 2 : 1 ordinary stores | 561.5 [561.1–564.6] | 557.5 | 1.49 | 1599 | 348 | 373 | +3.4% |
| 1 : 1 ordinary stores | 599.5 [598.0–599.9] | 589.4 | 1.55 | 1918 | 349 | 380 | +10.4% |
| write only, NT (constant written) | 499.3 [498.5–500.5] | 497.6 | 2.08 | 2600 | 349 | 239 | −8.1% |
| write only, ordinary stores | 481.8 [480.5–483.5] | 463.8 | 1.91 | 2558 | 349 | 242 | −11.3% |
| read, constants | 583.6 [581.0–585.1] | 577.7 | 1.65 | 1908 | 349 | 350 | +7.5% |
| 1 : 1 NT, constants | **652.3** [650.9–653.4] | 639.8 | 1.73 | 2212 | 348 | 371 | +20.1% |
| 2 : 1 / 3 : 1 / 4 : 1 NT, constants | 628.9 / 610.2 / 587.5 | 621.5 / 607.1 / 587.8 | 1.68 / 1.67 / 1.66 | | 348–350 | 370 / 364 / 354 | |

*Controller, uncore, power and κ columns after the review correction (section 2.12); useful and Bzy unchanged.*

PCU power clipping 100% in every configuration. Decision rule (more than 5% over the same-block reference, launch
ranges apart, consistent with controller bytes): **Copy-shaped traffic (1 : 1, NT or ordinary) passes** (+12.4% and
+10.4% useful, +11.4% and +9.5% controller); 2 : 1 NT passes narrowly (+5.3% useful, +5.1% controller after the
review correction of section 2.12; +3.9% controller and "not counted" with the first reduction); constants against random are a data-pattern effect (section 2.11), not a traffic lever.
The gain of the Copy shape has two parts: κ is 6% higher than for the read (368 against 348: a read and a write per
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
| 42 + 14 idle (reference) | 488.4 | 482.9 | 1.75 | 1966 | 349 / 182 | — |
| 42 + 14 `tpause` | 483.6 | 477.9 | 1.74 | 1909 | 348 / 183 | −1.0% |
| 42 + 14 `pause` | 479.0 | 473.5 | 1.72 | 1918 | 349 / 182 | −1.9% |
| 42 + 14 FMA | 467.9 | 462.0 | 1.71 | 1714 | 348 / 187 | −4.2% |
| 28 + 28 idle (reference) | 378.1 | 374.6 | 2.00 | 2404 | 349 / 200 | — |
| 28 + 28 FMA | 350.0 | 346.3 | 1.87 | 1924 | 348 / 200 | −7.4% |
| 56 on socket 0 + 56 FMA on socket 1 | 532.3 | 526.0 | 1.52 | 1827 | 348 / 278 | −1.3% vs `cores` 56 |

*Controller, uncore and power after the review correction (section 2.12); the first version counted the window from
perf start, 5 s before the kernels, and included their over-PL1 start. Useful GB/s and Bzy are unchanged.*

**What this shows.** Every neighbour type costs the readers something and nothing helps, so "pausing" idle cores
is not a lever: idle (C1 via HLT) is already the cheapest state available to a user, and `tpause`/`pause` spin only
adds cost. Under the clip, extra core work is paid mostly by the cores themselves (the busy clock falls from 1966 to
1714 MHz with 14 FMA neighbours) and only a little by the uncore (−0.04 GHz): the PCU does not take the FMA power
from the uncore one-for-one. Socket 1's load does not reach socket 0 (PL1 is per package). The converse experiment,
lowering the readers' own core clock to give the uncore more power, needs a core-clock cap and is on the admin list;
the only in-hand evidence for its size is the burst (section 2.5), where the PCU itself moved the cores from 2.59
to 2.0 GHz and the read rate rose 7% (constants; random +2%) at nearly the same uncore clock.

**Against the predictions** (corrected values). 42 + idle 465–505, uncore 1.75–1.95 → 488.4, 1.75 (hit, at the
edge). `pause` / `tpause` −1 to −6% / 0 to −4%, uncore −0.02 to −0.10 → −1.9%, −0.03 / −1.0%, −0.01 (hit / **miss**
on the uncore: it was a hit at −0.02 with the first reduction). 14 FMA −5% to −20%, uncore −0.10 to −0.35, package
345–365 W → −4.2%, −0.04 GHz, 348 W (**miss** on size: smaller than predicted; package hit).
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
| 52 HBM + 4 DDR | 499.5 | 36.6 | 536.1 | −0.6% | 1.61 | 349 |
| 48 HBM + 8 DDR | 469.2 | 70.2 | 539.2 | 0.0% | 1.60 | 349 |
| 42 HBM + 14 DDR | 418.0 | 108.3 | 526.2 | −2.4% | 1.64 | 349 |
| 8 DDR alone / 14 DDR alone | | 130.2 / 212.5 | | | 2.50 / 2.50 | 308 / 340 (0% clip) |
| **both sockets, read** | 542.3 + 550.9 | | **1,092.0** | per socket +0.6% / +2.2% | 1.55 / 1.60 | 349 / 349 |
| **both sockets, Copy NT** | 618.2 + 619.2 | | **1,237.4** | vs `mix` Copy 610.7: +1.2% / +1.4% | 1.63 / 1.68 | 349 / 348 |

*Uncore, power and controller values after the review correction (section 2.12). The first version gave 368–373 W
for the splits and 1,107 / 1,225 controller GB/s for the node: its window opened 2 s after perf start, i.e. during
the kernels' over-PL1 start, and its interval medians above a traffic floor dropped the low half of oscillating
traces.*

**What this shows.** Adding DDR traffic to the same 350 W socket does not add bandwidth: every DDR byte gained is
an HBM byte lost, because the DDR readers share the clipped uncore (the 14 DDR readers deliver 108 GB/s in the split
against 212 alone, 0.51 ×). The best split is 48 + 8 at 539.2, equal to HBM alone. Two sockets are two independent
350 W budgets: the node delivers twice one socket within 2%, **1,092 GB/s read and 1,237 GB/s Copy-shaped** (useful;
controller 1,082 and 1,214).

**Against the predictions.** Splits within −3% to +3% of the 56-core HBM read (hit ×3). DDR inside the split against
alone 0.55–0.80 → 0.54 / 0.51 (**miss**, both slightly lower). Both sockets read 1,030–1,090 → 1,092.0 (**miss**, +0.2%);
Copy NT 1,150–1,260 → 1,237.4 (hit); each socket within 3% of its one-socket value (hit, read and Copy).

### 2.11 Closing anchor (job 6101261, `flat-nocap_anchor-20261213T194728Z`, 19:47–19:53) and the data pattern

6 of 6 launches accepted. The same configurations as the opening anchor, 2 h 8 min later, after every other block.

| 56-core HBM read | opening useful / ctrl | closing useful / ctrl | Δ useful | uncore GHz open / close |
| --- | ---: | ---: | ---: | ---: |
| constants | 573.1 / 575.2 | 580.6 / 576.0 | +1.3% | 1.64 / 1.65 |
| random | 534.9 / 529.5 | 538.2 / 533.8 | +0.6% | 1.53 / 1.53 |

**Drift over the session: pass** (≤ 1.3% useful, ≤ 0.8% controller; controller as time-weighted means, section
2.12). `MSR_PKG_POWER_LIMIT` reads
`0x80878d2000158af0` (locked) on both packages at the end, as at the start. Against the phase-1 anchor rows, the
closing values miss the constants ranges by about 1% on the high side (controller 576.0 against 540–570, uncore 1.65
against 1.55–1.63) and the random controller range by 0.7% (533.8 against 505–530); random uncore 1.53 is a hit.

**Data pattern.** Constants against random data, same kernel and day: read +7.1% (anchor), +7.5% (`mix`); Copy NT
+6.8%; Triad-shaped +10.0%; 3 : 1 +8.7%; 4 : 1 +8.5%. With constants the uncore runs 0.09–0.14 GHz faster at the same
350 W, i.e. moving constant data costs less uncore power, which the clipped PCU turns into clock. Random mantissas are
the default here because real data are not constant; every lever comparison above is made within one data pattern.

### 2.12 Correction after the independent review (reduction of controller, uncore and power values)

The review found that `launches.py` counted the 2 s skip from the first perf interval. That is right only when perf
and the kernel start together. In `heat` and `tiers` (synchronized start) the kernels start 5.00 s after perf, so
their windows held the first ~3 s of each kernel, i.e. the over-PL1 start (measured from each launch's
`.launch_epoch` and the processes' pass times; 0.02–0.5 s in every other lever block, 6 s in `burst` by design). In
addition, the window kept only intervals with traffic ≥ 0.8 × the window maximum and reported their median; in
oscillating traces this dropped the low intervals and biased controller GB/s and package W upwards by 1–3.5%.

Fixed in `launches.py`: where the kernels' span is known (every lever block) the window is counted from the kernels
and keeps every interval; all rates are time-weighted means (bytes or energy over time, the same definition as useful
GB/s). Tests: `tests/test_ceiling_analysis.py`. **Useful GB/s and every lever verdict on useful bytes are
unchanged**, because useful bytes were always counted from each process's own passes. What changed:

| Where | First reduction | Corrected |
| --- | --- | --- |
| `tiers` splits, package W | 368–373 | 349 |
| `tiers` node totals, controller GB/s | 1,107 read / 1,225 Copy | 1,082 / 1,214 (below useful, as expected) |
| `heat`, uncore GHz / package W | 1.56–2.03 / 352–355 | 1.52–2.00 / 348–349 |
| `mix` read reference, controller GB/s | 543.1 | 538.4 |
| `mix` 2 : 1 NT random | "useful only" (+3.9% ctrl) | **moves** (+5.3% useful, +5.1% ctrl), narrowly |
| `sustained`, controller GB/s const / random | 574.2 / 528.7 | 574.8 / 534.4 |
| anchors, controller GB/s (opening, closing) | 572.4 / 521.2; 575.3 / 534.1 | 575.2 / 529.5; 576.0 / 533.8 |
| `cores`, `conc`, `pages` controller GB/s | | within 1.7% of the first values, no verdict changes (tables in 2.7 and 2.9 keep the first values; `levers.csv` holds the corrected ones) |

Prediction evaluations that change: `heat` `tpause` uncore (−0.02 → −0.01 GHz: hit → **miss**) and `sustained`
random controller (528.7 → 534.4 against 505–530: hit → **miss**). Sections 2.1–2.3 use the repository's own
October-comparable reduction and are not affected.

### 2.13 `floor`: the 2.0 GHz uncore minimum (job 6110707, `flat-nocap_floor-20261214T102409Z`, 2026-12-14 10:24–10:35)

COMPLETED in 10 min 38 s; 43 of 44 launches accepted. The rejected one is the 1.6 s calibration launch of the
sustained read, which has no steady window and was rejected the same way on 13 Dec. The block's guard read
`min_freq_khz` = 2000000 on both packages at the start, and the end snapshot still reads it. PL1 is unchanged
(`0x80878d2000158af0`, locked), there were no foreign jobs or thermal events, and the hottest package reached 59 °C.
Reduction: `analysis/ceiling/floor.py` (`floor.csv`, `floor_sustained.csv`, figure `bandwidth_vs_uncore_floor`).
Each row is compared with the same configuration on 13 Dec; for the anchors, the opening and closing anchors are
pooled.

**The floor holds only where power allows. Under PL1 the PCU overrides it (measured).** At idle, both packages' uncore
reads 1.98 GHz (13 Dec: 1.38–1.77 GHz at the same snapshot). Under load, every launch with 42 or more reading cores
ran at 1.50–1.62 GHz by the perf CHA clock, and turbostat `UncMHz` independently reads 1.40–1.60 GHz. That is
the same as on 13 Dec or lower. The only configurations at or above 2.0 GHz are the two that were already there at
350 W: 28 cores (2.03) and NT write-only (2.08). Package power is 347.5–349.7 W with 100% PCU power clipping, as
before.

| Configuration | Role | Useful GB/s [range] | 13 Dec | Δ useful | Δ ctrl | Uncore GHz (13 Dec) | Busy core MHz (13 Dec) | κ (13 Dec) | Verdict |
| --- | --- | --- | ---: | ---: | ---: | --- | --- | --- | --- |
| anchor read, constants | floor | 559.4 [558.5–560.0] | 576.8 | −3.0% | −3.4% | 1.601 (1.642) | 1,996 (1,908) | 347 (351) | within 5% |
| anchor read, random | floor | 521.2 [521.1–522.1] | 536.5 | −2.9% | −2.7% | 1.503 (1.532) | 1,901 (1,849) | 344 (347) | within 5% |
| `mix` read, random | floor | 521.3 [520.6–522.6] | 543.1 | −4.0% | −4.0% | 1.503 (1.548) | 1,904 (1,767) | 343 (348) | within 5% |
| `mix` read, constants | floor | 556.8 [556.6–557.6] | 583.6 | −4.6% | −4.0% | 1.600 (1.645) | 2,000 (1,908) | 346 (350) | within 5% |
| `mix` Copy 1:1 NT, random | floor | 610.7 [600.1–612.5] | 610.7 | 0.0% | +0.5% | 1.620 (1.627) | 2,104 (2,105) | 372 (368) | within 5% |
| `mix` Copy 1:1 NT, constants | floor | 591.0 [582.5–591.7] | 652.3 | **−9.4%** | −9.1% | 1.565 (1.726) | 2,587 (2,212) | 367 (371) | **lower** |
| `mix` Triad 2:1 NT, random | floor | 557.9 [556.3–558.8] | 571.8 | −2.4% | −1.7% | 1.513 (1.535) | 2,008 (1,544) | 367 (368) | within 5% |
| `mix` write-only NT | control | 497.2 [496.6–497.3] | 499.3 | −0.4% | +0.1% | 2.080 (2.078) | 2,600 (2,600) | 240 (239) | within 5% |
| `cores` 28 close | control | 378.3 [377.4–378.5] | 377.9 | +0.1% | +0.1% | 2.034 (2.004) | 2,203 (2,400) | 185 (187) | within 5% |
| `cores` 42 close | floor | 410.8 [409.6–410.9] | 486.5 | **−15.6%** | −15.3% | 1.548 (1.746) | 2,586 (1,980) | 263 (276) | **lower** |
| `cores` 48 close | floor | 484.2 [484.1–484.8] | 509.7 | −5.0% | −4.2% | 1.606 (1.645) | 2,092 (1,883) | 301 (306) | within 5% |
| `cores` 56 close | floor | 520.0 [519.1–521.1] | 539.2 | −3.6% | −2.9% | 1.507 (1.534) | 1,903 (1,786) | 344 (348) | within 5% |
| `tiers` both sockets, read (node) | node total | 1,052.0 [1,051.4–1,053.2] | 1,092.0 | −3.7% | −3.4% | 1.508 (1.552) | 1,906 (1,746) | 342 (346) | within 5% |
| `tiers` both sockets, Copy NT (node) | node total | 1,207.5 [1,204.7–1,211.5] | 1,237.4 | −2.4% | −2.0% | 1.617 (1.629) | 2,105 (2,020) | 366 (373) | within 5% |
| sustained 120 s, random | floor | 521.1 (one launch) | 537.3 | −3.0% | −3.3% | 1.503 (1.537) | 1,900 (1,781) | 344 (348) | within 5% |

Busy core MHz is turbostat `Bzy_MHz` (perf APERF is not in the base event set); uncore and κ are perf.

What the table shows:

- **No configuration gains.** Every 56-core read sits 2.9–4.6% below 13 Dec. That is inside the 5% rule, but it is
  consistent across seven configurations and their launch ranges do not overlap with 13 Dec. The two drift
  controls moved by +0.1% and −0.4%, so the node did not drift. Day drift alone therefore does not explain the
  read shift (derived). Calling it an effect of the floor is an inference: there is no way back to 800 MHz to test
  it on the same day.
- **Two configurations fall clearly.** In 42-core read (−15.6%) and Copy with constants (−9.4%), the busy cores now
  run at 2.59 GHz, the 2.6 GHz maximum (13 Dec: 1.98 and 2.21 GHz), and the uncore lost 0.16–0.20 GHz. The 13 Dec
  configurations that had given part of the budget to the uncore now give it to the cores. In every 56-core read
  the cores are also 50–140 MHz faster and the uncore 0.03–0.05 GHz slower.
- **The uncore trace changed shape.** On 13 Dec the 100 ms uncore trace of a 56-core launch wandered (read, random:
  1.40–1.77 GHz; Copy, constants: phases of 1.8–1.9 GHz for seconds). Under the floor it is flat, at 1.50–1.52 GHz
  (read, apart from one 0.2 s dip to 1.38) and 1.55–1.60 GHz (Copy, constants). The first 100 ms are unchanged (2.26–2.43 GHz, inside PL2). The
  120 s sustained read is flat: last 20 s against seconds 2–22 −0.07%, and the uncore stayed at 1.47–1.50 GHz
  throughout.
- **The κ line holds.** Bytes per uncore cycle are within 2% of 13 Dec for every 56-core configuration (343–372 GB/s
  per GHz); at 42 cores κ is 4.7% lower. Evaluated at each launch's own measured clock, the 13 Dec model range contains the 56-core reads
  (read, random, 520.0 controller GB/s at 1.507 GHz: range 500–524). Copy is 0.3–0.4% above it. The
  floor launches moved *along* the line, toward lower clocks, not off it. But they never reached 2.0 GHz, so the
  extrapolation to 2.0–2.5 GHz is still untested.
- **Idle cost.** At the start snapshot (0.2 s, idle) package power is 205 / 198 W against a median of 175 / 171 W
  over the 13 Dec block starts: +30 / +27 W per package (measured). Every job on node 14 pays this while the floor
  is set, whether or not it is memory-bound.

How the PCU arbitrates between the floor and RAPL is not documented. One reading fits every row: with the floor
set, the uncore no longer moves with demand inside the power budget. RAPL cuts it to one fixed level, and the cores
take whatever power remains, up to their 2.6 GHz maximum. This is an interpretation of the counters, not something
measured.

## 3. Analysis

Code: `analysis/ceiling/launches.py` (reduction), `levers.py` (lever table), `model.py` (ceiling model), `gap.py`
(gap decomposition), figures in `figures/09_hbm_ceiling/` from `notebooks/09_hbm_ceiling.ipynb` (generator
`scripts/hbm_ceiling_notebook.py`); tables in `data/processed/hbm_ceiling/`. Every 1 TB/s comparison below is in
**controller** bytes of one socket; for the 56-core read and Copy configurations useful and controller bytes agree
within 3% (corrected reduction).

### 3.1 Lever table (`levers.csv`, figure `levers`)

60 lever configurations over 6 blocks (68 rows with the two anchors and `sustained`; the 2 rejected rows are its
1.5 s calibration launches), each the median of 3 rotated launches, compared with the same block's reference
(constants with constants). Passing the 5% rule (useful and controller both more than 5% up, launch ranges apart):

| Configuration (traffic shape) | useful GB/s | ctrl GB/s | uncore GHz | pJ / useful B | Δ useful / ctrl vs read | verdict |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| 1 : 1 NT (Copy), random | 610.7 | 599.5 | 1.63 | 571 | +12.4% / +11.4% | **moves** |
| 1 : 1 NT, constants | 652.3 | 639.8 | 1.73 | 534 | +11.8% / +10.8% vs read const | **moves** |
| 1 : 1 ordinary stores, random | 599.5 | 589.4 | 1.55 | 582 | +10.4% / +9.5% | **moves** |
| 2 : 1 NT, constants | 628.9 | 621.5 | 1.68 | 553 | +7.8% / +7.6% | **moves** |
| 2 : 1 NT, random | 571.8 | 565.6 | 1.53 | 610 | +5.3% / +5.1% | **moves**, narrowly |
| 3 : 1 NT, constants | 610.2 | 607.1 | 1.67 | 570 | +4.6% / +5.1% | controller only |

Everything else is within 5% or lower:
- core count / placement: 28–48 cores, close or spread, −2.6% to −29.9%
- concurrency (4 / 8 streams, software prefetch, 256-bit loads, at 28 / 42 / 56 cores): −4.0% to +0.7%
- idle-core state (`pause`, `tpause`, FMA neighbours): −1.0% to −7.4%
- pages (1–16 GiB, 4 KiB / 2 MiB): −1.7% to 0%
- HBM + DDR splits: −2.4% to 0%
- data pattern (constants against random, not a lever): +6.8% to +10.0%

Every row that moves is a change of *traffic shape*, i.e. of the workload: a read-only code cannot use it. For a
fixed workload nothing in our hands moves one socket's bandwidth by more than 5%.

### 3.2 Ceiling model (`ceiling_points.csv`, `ceiling_fits.csv`, `ceiling_model_range.csv`, figure `bandwidth_vs_uncore`)

**What is measured.** At 56 cores, controller GB/s per uncore GHz (κ) is nearly constant for one traffic shape:

| Points (56 cores, clipped) | family | n | uncore GHz | κ median [5–95% of points] | points within ±5% of their median κ |
| --- | --- | ---: | --- | --- | ---: |
| 6 s launches at 350 W | read | 53 | 1.51–1.66 | 347 [338–351] | 100% |
| 6 s launches at 350 W | Copy NT | 6 | 1.62–1.73 | 370 [368–371] | 100% |
| burst intervals (11.6 ms) | read | 7,102 | 1.38–1.89 | 332 [316–350] | 90% |
| burst intervals (11.6 ms) | Copy NT | 3,502 | 1.39–2.02 | 358 [341–365] | 96% |

The bracket is the dispersion of the points, not an uncertainty of the median. The point selection (56 cores only;
write-only and partly L3-served launches excluded; burst intervals from 30 ms after onset with more than 300 GB/s)
was decided after seeing the data, not before; it is stated here as post hoc. κ is **not one constant**:
- burst κ is 4–5% below launch κ;
- at the same uncore clock κ rises when the cores slow down: 324 → 341 with constants (+5%) and 332 → 339 with random
  data (+2%) as the burst's cores go from 2.6 to 2.0 GHz;
- with fewer cores κ is much lower (28 cores: 187), so the line holds for 56 cores only;
- the burst least-squares lines, the only point sets spanning more than 0.3 GHz, are flatter than proportional
  (read: slope 267–278 with intercept 84–97; Copy: 325 with intercept 48). The launches of one data pattern span
  only 0.07–0.16 GHz, so no slope is fitted to them; pooling constants with random data would make the data-pattern
  contrast look like a slope.

**Estimate at the 2.5 GHz uncore maximum: the model range** (the lowest and highest of the forms the data allow; a
spread between models, not a confidence interval). The highest measured 56-core point is 2.02 GHz (Copy, one burst
interval); reads reach 1.89 GHz.

| family | κ of the 350 W launches | κ of the burst intervals | burst least squares, constants / random | **model range** |
| --- | ---: | ---: | ---: | ---: |
| read | 868 | 829 | 765 / 779 | **765–868** |
| Copy NT | 926 | 895 | 861 / — | **861–926** |

**A second, independent check for reads: concurrency.** 28 cores at a 2.0 GHz uncore deliver 13.5 GB/s per core;
56 cores at the same per-core rate, i.e. with the same lines in flight per core *and* the same loaded latency,
carry 756 GB/s (derived). At the 209 ns loaded latency measured with 55 streaming cores, 13.5 GB/s per core is about
43 lines in flight (derived; the latency at 28 cores was not measured, and a lower latency means fewer lines). The
upper end of the read range, 868, needs a loaded latency of ≤ 182 ns at the same concurrency; a faster uncore may
deliver that, but it is not measured. The concurrency check sits at the bottom of the clock-model range: both say a
56-core Quadrant read stays below 1 TB/s.

Reference lines, each by its source and counting basis (none is a controller-byte measurement of this node): 1,000
(Intel product page, "up to"), 869 (HMAT bandwidth entry: a firmware descriptor, not a measurement), ~820 (Reguly
et al., a benchmark on another system and configuration), 1,638 (HBM2e interface, 4 stacks × 409.6 GB/s, nominal).

### 3.3 Gap decomposition (`gap.csv`, `gap_orderings.csv`, figure `gap_waterfall`)

| Step (one socket, controller GB/s) | label | value | factor |
| --- | --- | ---: | ---: |
| Quadrant, 56-core read, 350 W, node 14 (`mix_read_random`) | measured | 538 | — |
| + Copy-shaped traffic (same block, `mix_k1nt_random`) | measured | 600 | × 1.11 |
| + SNC4 clustering (node 13, ordinary-store Copy) | measured, other node, **confounded** | 756 | × 1.26 |
| + uncore at 2.5 GHz (no power clip) | estimated | 1,047–1,184 | × 1.39–1.57 |

The SNC4 step is measured on node 13 and confounded: acpi-cpufreq with schedutil, EPB 6, packages at 363 W rather
than 349 W, cores at 1.43–1.6 GHz rather than 1.8–2.1 GHz, ordinary rather than NT stores. Slower cores raise κ by
2–5% on node 14, so up to 5% of the step may be the core clock; the low end of the SNC4 rows below includes that.

The steps interact, so their factors depend on the order (`gap_orderings.csv`): traffic shape × 1.06–1.20,
clustering mode × 1.14–1.29, uncore clock × 1.44–1.62 (proportional). The bridge is one path, not a split of the gap
into shares.

| Configuration, one socket | κ | at 2.5 GHz (estimated, model range) | uncore GHz for 1,000 GB/s |
| --- | ---: | ---: | ---: |
| Quadrant read (node 14) | 347 | 766–869 | 2.88–3.27: above the maximum |
| Quadrant Copy (node 14) | 368 | 857–921 | 2.71–2.92: above the maximum |
| SNC4 read (node 13) | 395 | 827–988 | 2.53–3.02: above the maximum |
| SNC4 Copy (node 13) | 474 | 1,047–1,184 | 2.11–2.39 |

**Reading.** In every model form, a socket reaches 1,000 controller GB/s only with SNC4 clustering, Copy-shaped
traffic *and* an uncore clock of 2.1–2.4 GHz, which the 350 W limit does not allow (measured 1.6 GHz). Quadrant
stays below 1,000 in every form and traffic shape, and so does a read in SNC4. Mesh or HBM-device saturation above
2.02 GHz would lower every estimated value further; this data cannot show it.

## 4. Prediction scorecard

A row is a hit only if every quantity in it hits.

| Phase | rows scored | hits | misses | notes |
| --- | ---: | ---: | ---: | --- |
| 1 (replicas, anchor) | 20 | 14 | 6 | scored with the reduction of sections 2.1–2.3 (October-comparable; median-pass "kernel" rates). With the useful-bytes reduction the opening random anchor (534.9 against 508–532) also misses: 13 / 20. December sits 0–2.5% above October where 1–5% below was expected; the 14-core read is now 23% clipped |
| 2 (levers) | 32 of 34 | 12 | 20 | scored on useful GB/s although several rows say "kernel". Not scored: the consequence row of `mix` and the burst row "unclipped interval, P ≈ 25%" (a probability; the event did not occur) |
| 3 (uncore floor) | 17 | 6 | 11 | evaluated in §4.1 |

The phase-2 misses are not all narrow. Large ones:
- burst, mechanism: the over-PL1 headroom went to the cores after idle (and only sometimes to the uncore in
  back-to-back launches);
- burst read controller: −15% against the range;
- write-only NT: −20%, no write-allocate, κ falls to 240;
- 256 MiB array controller/useful: 0.43 against 0.70;
- `heat` costs: about half the predicted size.

The others miss range edges by 1–2%.

No prediction was edited after its block ran: phase 1 frozen in `6f9f471`, phase 2 in `86c9b97`, phase 3 in
`3c28377`. The only later
change is the phase-2 header time, corrected from "~18:10 UTC" to the commit time "17:47 UTC".

### 4.1 Phase 3 (§1c) against `floor` (§2.13)

| Row | Predicted | Measured | Score |
| --- | --- | --- | --- |
| uncore under load | ≥ 1.97 GHz in every 56-core launch (P ≈ 0.75); otherwise every row within 5% of 13 Dec | 1.50–1.62 GHz: the less likely branch. Its corollary missed in 2 of 15 rows (−9.4%, −15.6%) | miss |
| package W, clipping | 345–352 W, ≥ 99% | 347.5–349.7 W, 100% | hit |
| busy core MHz, 56-core read random | 1,200–1,600 | 1,903 (13 Dec 1,786): rose | miss |
| 56-core read random, useful | 630–700 | 520.0–521.3 (sustained 521.1) | miss |
| read constants, useful; uncore | 640–720; 2.00–2.15 GHz | 556.8–559.4; 1.60 GHz | miss |
| Copy NT random / constants | 705–765 / 710–780 | 610.7 / 591.0 | miss |
| Triad NT random | 690–750 | 557.9 | miss |
| write-only NT (control) | within 5% of 499.3 | 497.2 (−0.4%) | hit |
| 28 cores (control) | within 5% of 377.9; 2.0–2.2 GHz | 378.3; 2.03 GHz | hit |
| 42 / 48 cores | 520–565 / 575–640 | 410.8 / 484.2 | miss |
| best core count | 56; no count below within 5% | 56 (520.0); 48 at −6.9% | hit |
| both sockets read / Copy, node | 1,260–1,400 / 1,420–1,540 | 1,052.0 / 1,207.5 | miss |
| κ, 56-core read random | 310–355 | 344 | hit |
| model test at 2.0 GHz | read 632–695, Copy 699–741 controller GB/s | not reached: the launches ran at 1.5–1.6 GHz; at their own clock the read is inside the model range and Copy 0.3–0.4% above | miss (as worded) |
| sustained 120 s | ±2% late vs early; uncore ≥ 1.97 GHz; ≤ 68 °C; no stop | −0.07%; uncore 1.47–1.50 GHz; 59 °C; no stop | miss (uncore) |
| 1 TB/s | no socket at 1,000 GB/s | best socket 610.7 useful | hit |
| idle package W | +0–25 W per package | +30 / +27 W | miss, narrowly |

Apart from the first row itself, nine of the ten misses follow from it: every bandwidth and clock row was written for the branch
in which the floor holds (P ≈ 0.75), and the other branch happened. Of the rows that do not depend on that
branch, the controls, κ, package power, best core count and 1 TB/s hit; idle power missed narrowly. What no branch
predicted is that the floor would *lower* bandwidth: two configurations by 9–16%, and the 56-core reads by 2.9–4.6%.
