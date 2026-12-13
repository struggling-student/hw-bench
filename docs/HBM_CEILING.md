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

## 2. Results

(Filled in block by block; see the log for ids and decisions.)
