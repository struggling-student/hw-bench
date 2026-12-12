# Node 14 after the December reconfiguration: does the HBM bandwidth ceiling move?

Status: stopped after the `smoke` and `e6` blocks (2026-12-09) on Lucian's decision at Checkpoint B. PL1 is still 350 W, enabled and locked. Thesis-facing documents are unchanged.

**Question.** On one socket of `cresco8-hbm14` (Flat, quadrant), the capped October and November campaigns sustained about 530–590 GB/s of HBM read bandwidth. The package held 350 W, and the PCU clipped frequency for power 100% of the time. The node was reconfigured after the November campaigns and reported to have no power cap and no power governor. Is the per-socket HBM read ceiling still near 500–600 GB/s, and what limits it now?

## 1. Node state on 2026-12-09

Source: `data/raw/nocap/flat-nocap_probe-20261209T111816Z/system/node_state/`, written by `scripts/nocap_node_state.sh` on the node inside a 5-minute exclusive Slurm allocation (job 6041704). Every command was read-only. The October values come from `analysis/nocap/platform_october.json`, which cites a source file for each field.

| Item | October 2026 (capped campaigns) | 2026-12-09 | Changed? |
| --- | --- | --- | --- |
| Boot | 2026-10-12 | 2026-12-04 | yes |
| Kernel, command line | 5.14.0-427.13.1.el9_4, `intel_pstate=disable … mitigations=off` | identical | no |
| Microcode | 0x2c0003e0 | 0x2c0003e0 | no |
| Topology | 4 NUMA nodes, HBM 2/3, local HBM distance 13, SMT off | identical | no |
| cpufreq driver / governor | `acpi-cpufreq` / `schedutil`, 0.8–1.901 GHz (1901 = turbo entry), boost enabled | **no driver loaded**, no governor | **yes** |
| Core clock observed | up to 2.59 GHz effective (14 cores), 1.68 GHz at 56 HBM cores under clipping | 2.6 GHz busy at rest | to be measured under load |
| Idle driver / states | `acpi_idle` (state list not recorded) | `acpi_idle`, POLL + C1 only, C6 0%, `cpu_dma_latency` 1 µs | probably (October C-state residency not recorded) |
| EPB | not recorded | 0 (performance) | unknown |
| Uncore limits | 0.8–2.5 GHz (initial not recorded) | 0.8–2.5 GHz, initial 0.8–2.5 GHz | no |
| Uncore clock at rest | 0.80 GHz both sockets (`flat-uidle-20261031T200539Z`) | 2.1 / 2.2 GHz | **yes** |
| RAPL at rest (pkg0 + pkg1 + DRAM) | 136.0 + 134.2 + 40.1 = 310 W | 223 + 224 + 40 ≈ 490 W (turbostat, one 1 s interval; a 0.2 s perf read gave lower and less reliable package values, 216 + 175 W) | **yes, roughly +100–180 W; the `smoke` block's idle records measure it properly** |
| Wall at rest | ≈ 400 W | 460 W (BMC Sys Power) | **yes** |
| Package temperature at rest | 37.1 °C (socket 0) | 39 / 42 °C | marginal |
| PL1 / PL2 | 350 W / 420 W, read from powercap sysfs on 2026-10-19 (socket 0, hand-entered in `configs/theory.toml`; no raw file) | 350 W / 420 W, **enabled and locked** in the MSR, both sockets | **no** |
| TDP, TjMax | 350 W (ARK), TjMax not recorded | 350 W (MSR), TjMax 82 °C | — |
| THP | `always`, defrag `madvise` | identical | no |
| gcc, perf | 11.4.1, 5.14.0-427.13.1 | identical | no |
| sudoers rule | perf stat*, turbostat, ipmitool sensor | identical | no |
| Slurm | Flat runs outside Slurm (SSH + tmux); November search used an exclusive allocation | node in `cresco8_hbm`, used by another job today | **yes** |

### 1.1 Power limits: the readback does not show an uncapped package

turbostat decodes `MSR_PKG_POWER_LIMIT = 0x80878d2000158af0 (locked)` on both packages:

| Limit | Value | State |
| --- | --- | --- |
| PL1 (long term) | 350 W, 1.0 s window | **enabled, clamp enabled** |
| PL2 (short term) | 420 W, 11.7 ms window | enabled, clamp enabled |
| PL4 | 550 W | locked |
| Package TDP (`MSR_PKG_POWER_INFO`) | 350 W (RAPL range 220–812 W) | |
| DRAM limit | 0 W | disabled |
| Lock bit (bit 63) | set | Software cannot change the limit until reset. |

The raw value checks out bit for bit. The low word `0x00158af0` gives bits 0–14 = 0xaf0 = 2800 × 0.125 W = 350 W, with bit 15 (enable) and bit 16 (clamp) set. The high word `0x80878d20` gives 0xd20 = 3360 × 0.125 W = 420 W, with bit 47 (enable) and bit 63 (lock) set.

The powercap sysfs files report `enabled: 0` for `package-0` and `package-1`, with `constraint_0_power_limit_uw = 350000000`. The MSR decode is the authoritative readback. The kernel's RAPL driver reports a domain whose limit is BIOS-locked as not enabled. So the sysfs flag reflects the lock and does not mean the limit is off. This explanation is an inference that has not been checked against the source of this RHEL kernel, so the analysis does not rest on the sysfs flag.

**Consequence.** The package-level limit the October analysis identified, PL1 = 350 W with the PCU clipping, is still programmed and enabled. What the reconfiguration removed is the OS frequency control (section 1.2). Any BMC- or Node-Manager-level cap may also have changed, but this node cannot read it. The `smoke` block tests directly whether the PCU still clips for power at 350 W under the 56-core HBM read.

### 1.2 What did change: OS power management

| Item | 2026-12-09 | Evidence |
| --- | --- | --- |
| cpufreq driver and governor | **none**: `/sys/devices/system/cpu/cpu*/cpufreq` is absent (turbostat: `NSFOD .../scaling_driver`) | `node_state.txt` §cpufreq, `turbostat_header.txt` |
| `intel_pstate` | `intel_pstate=disable` on the command line, no HWP (`No-HWP` in CPUID 6) | same |
| Energy-performance bias | EPB 0 (performance) on cpu0 and cpu56 | `turbostat_header.txt` |
| Idle states | `acpi_idle`, POLL and C1 only. C1E auto-promotion is disabled, `/dev/cpu_dma_latency` is constrained to 1 µs, and CPU%c6 is 0 | `turbostat_header.txt` |
| Core clock when busy (idle node, 1 s) | Bzy_MHz 2600 on both packages; TSC 1900 MHz | turbostat summary rows |
| Turbo ratio limits | 3.5 GHz at ≤ 28 active cores, 2.7 GHz at 48–50, 2.6 GHz at 54–56 | `MSR_TURBO_RATIO_LIMIT{,1}` |
| Uncore clock at rest | 2.1 / 2.2 GHz (turbostat UncMHz, packages 0 / 1); limits 0.8–2.5 GHz, initial 0.8–2.5 GHz | turbostat, `intel_uncore_frequency` sysfs |
| Package power at rest | 223 / 224 W (turbostat, 1 s), 216 / 175 W (perf RAPL, 0.2 s) | `turbostat_header.txt`, `perf_idle.csv` |
| DRAM power at rest | 20.6 / 19.0 W | turbostat |
| BMC at rest | Sys Power 460 W, CPU Power 370 W, Mem Power 40 W | `ipmi_sensor.txt` |
| Temperatures at rest | Package 39 / 42 °C, inlet water 35 °C, ambient 43 °C | turbostat, `ipmi_sensor.txt` |
| TjMax | 82 °C (`MSR_IA32_TEMPERATURE_TARGET`, offset 0); hwmon `temp1_crit` 82 °C, `temp1_max` 74 °C | `turbostat_header.txt`, hwmon |

"Fixed at 1900 MHz" matches the TSC and base frequency only. With no OS driver, nothing lowers the P-state request, and the busy cores ran at 2.6 GHz, the 56-core turbo limit. The thermal stop for this campaign is therefore **77 °C** (TjMax − 5 °C), and the reference is the 82 °C TjMax from the MSR, not the hwmon `temp1_max` of 74 °C.

### 1.3 Unchanged

- **Topology.** Flat quadrant, 4 NUMA nodes. Nodes 0 and 1 are DDR with CPUs 0–55 and 56–111. Nodes 2 and 3 are CPU-less HBM nodes of 64 GiB each, local distance 13 and remote 23. SMT is off (`smt/active = 0`).
- **Software.** Kernel 5.14.0-427.13.1.el9_4, gcc 11.4.1 20231218, perf 5.14.0-427.13.1, THP `always`, Python 3.9.18.
- **CPU and access.** Microcode 0x2c0003e0, BIOS USE134F-7.10 (2024-11-12). The sudoers rule is unchanged: `perf stat*`, `ipmitool sensor` and `turbostat`, NOPASSWD.
- **Counters.** All `uncore.BASE_EVENTS` open at idle on both sockets, and the PCU power and thermal clip counters read 0.

### 1.4 Slurm state and launch path

`cresco8-hbm14` is in partition `cresco8_hbm` and is idle with no features. It booted on 2026-12-04, and `LastBusyTime` was 2026-12-09 10:08, so other users' jobs now land on it. The historical SSH-plus-tmux path outside Slurm cannot exclude them. This campaign therefore uses an **exclusive allocation pinned with `--nodelist=cresco8-hbm14`**, like the November search. Every launch still checks the load (below 0.5) and that the allocation's own job is the only one on the node. `hwbench.execution.require_flat` gains a matching, default-off acceptance for this case. The SSH path is unchanged.

### 1.5 Run plan (as proposed; stopped after `smoke` and `e6`, see Status)

Each block is one exclusive Slurm job and one campaign directory, `flat-nocap_<block>-<UTC>`, submitted by `scripts/submit_nocap.sh <block>` (`slurm/nocap.sbatch` → `scripts/nocap_campaign.sh`). Each block is retrieved with `scripts/fetch_nocap.sh` into `data/raw/nocap/`, outside the October/November selection, then scrubbed and checked before the next block is submitted. Every block takes a node-state snapshot at start and end. Every launch runs the base perf session (`uncore.BASE_EVENTS`, 100 ms) and turbostat (100 ms), with an idle and foreign-job check before it. The thermal stop applies throughout: a 1 s package-temperature watchdog kills the launch at 77 °C, and non-zero steady-state PCU thermal-limit cycles also abort the block.

| # | Block | Replicates | Launches | Estimate |
| --- | --- | --- | --- | --- |
| 1 | `smoke` | `uidle` (idle 300 s, 14-core HBM and DDR reads) + one counted 56-core HBM read, constants, `--ntimes 900` | 4 | ≈ 13 min |
| 2 | `e6` | `flat-streamgap_e6-20261019T212743Z` exactly: read kernel, 4 patterns, HBM and DDR, 3 rotated repeats | 24 | ≈ 7 min |
| 3 | `ustreams` | `flat-ustreams-20261019T205225Z`: read/triad/copy_nt at 1/14/28/56 cores, 56-core uncounted controls, ISA peaks (≈ 1 min, kept) | 36 | ≈ 8 min |
| 4 | `e7c` | `flat-streamgap_e7c-20261101T103151Z` exactly: 18 configurations + read references, 3 rotated repeats | 54 | ≈ 9 min |
| 5 | `uloaded` | `flat-uloaded-20261019T211812Z`: chase beside 0/1/4/14/28/55 streaming cores, HBM and DDR | 12 | ≈ 9 min |
| 6 | `sustained` | 120 s HBM read at 56 cores, constants and random (iteration count from a 100-pass calibration launch) | 4 | ≈ 6 min |
| 7 | `dual` | read cases of `udual` only (socket-local HBM and DDR on both sockets) | 4 | ≈ 6 min |

Total node time is about 57 minutes, plus queue waits, retrieval and checks between blocks. The estimates come from the capped baselines' launch durations and are probably upper bounds. Before any further block is submitted, `smoke` is evaluated against the stop conditions: PCU power clipping near 100% at about 350 W, thermal clipping, or broken counters. Given the PL1 readback in section 1.1, the first of these is the expected outcome.

Not in this plan, pending separate approval: the decode GEMM (`ugemm`/`ugemmconv` at M ≤ 64) and the real-weights pattern test.

## 2. Smoke block: the stop condition "still capped" is met

Campaign `flat-nocap_smoke-20261209T120159Z` (job 6041869, 10 min 52 s, `COMPLETED`). Steady-state values exclude the first 2 s and the last 0.5 s of each launch, are medians over the 100 ms perf intervals, and are socket 0 unless stated. They were recomputed independently of `nocap_check.py summary`, and the two agree. All of these are single launches, so they show no launch range.

| Quantity | Capped baseline | 2026-12-09 | Source of baseline |
| --- | --- | --- | --- |
| **56-core HBM read, constants**: controller GB/s | 570.7 / 577.9 / 573.5 (3 launches) | **552.5** | E6 `e6_read_hbm_const_r1–3` (same method; `ntimes` 600 vs 900 here) |
| kernel GB/s (median iteration) | 569.1 / 572.0 / 574.2 | 557.1 | same |
| uncore GHz s0 | 1.62–1.64 | 1.59 | same |
| package W s0 | 348–350 | 349 | same |
| PCU power clipping s0 | 100% | **100%** | same |
| PCU thermal-limit cycles | 0 | 0 | same |
| core Bzy_MHz s0 (turbostat) | not recorded in E6; 1.68 GHz effective in `u1_read_hbm_t56` | 1980 (loaded intervals) | `flat-ustreams-20261019T205225Z` |
| controller GB/s per uncore GHz | 349–376 at 52–56 cores | 347 | E7c |
| max package temperature | — | 61 °C (stop at 77 °C) | |
| socket 1 (idle) uncore GHz / W | 1.58–1.61 / 163–166 | 2.37 / 229 | E6 |
| **14-core HBM read** (`u_idle_load_hbm`): controller GB/s, uncore, W, power clipping | 225.2, 2.49 GHz, 349 W, 19.5% | 224.5, 2.44 GHz, 350 W, 8.7% | `flat-uidle-20261031T200539Z` |
| 14-core DDR read | 213.0, 2.50 GHz, 336 W, 0% | 214.0, 2.50 GHz, 343 W, 0% | same |
| **Idle** (300 s): package W s0 / s1, uncore GHz | 136 / 134 W, 0.80 GHz | 171 / 167 W, 1.50 GHz | same |
| PL1 / PL2 readback at block end | — | 350 W / 420 W, enabled and locked (unchanged) | `system/node_state_end/turbostat_header.txt` |

**Reading.** The 56-core HBM read still holds the package at 350 W with PCU power clipping 100% of the time. The uncore clock (1.59 GHz) and the controller rate per uncore GHz (347) sit on the capped line. The operating point is the capped one under a different OS policy. Cores now run at about 1.98 GHz under the read, against 1.68 GHz in October. Idle power and the clocks at rest are higher. The read is 3.3–4.4% below the three E6 constant launches. That is one launch, with a different iteration count, inside the roughly 5% day-to-day level, so it is not an effect. Per the plan, the campaign stops here for a decision (Checkpoint B).

## 3. E6 replica under the new OS policy and the same 350 W PL1

Campaign `flat-nocap_e6-20261209T121515Z` (job 6041873, `COMPLETED`; 24 launches, 0 wrong elements). The launch list is identical to `flat-streamgap_e6-20261019T212743Z`: same binary flags, element and iteration counts, bindings, membind and rotation. Both campaigns were reduced the same way by `analysis/nocap/e6_compare.py`: steady state excludes the first 2 s and the last 0.5 s, the values are medians of the 100 ms intervals, socket 0 controller bytes use HBM CAS × 32 B + DDR CAS × 64 B, and kernel GB/s is the median iteration. Cells show the median of 3 launches with the full launch range.

| Socket 0 read | Kernel GB/s, capped Oct | Kernel GB/s, Dec | Dec / Oct | Controller GB/s, Oct | Controller GB/s, Dec | Uncore GHz, Oct | Uncore GHz, Dec | Core Bzy MHz, Dec | Socket 1 (idle) uncore GHz, W, Dec |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| HBM random | 525.8 [525.6–527.4] | 519.1 [518.9–519.1] | 0.987 | 521.6 [520.4–521.6] | 515.4 [515.2–515.9] | 1.50 [1.50–1.51] | 1.50 [1.50–1.50] | 1900 | 2.39, 229 |
| HBM varied | 527.9 [524.4–565.2] | 521.0 [520.5–523.5] | 0.987 | 527.0 [523.3–544.9] | 519.4 [519.0–520.7] | 1.51 [1.51–1.55] | 1.51 [1.51–1.51] | 1910 | 2.40, 232 |
| HBM const | 572.0 [569.1–574.2] | 556.7 [556.4–557.9] | 0.973 | 573.6 [570.9–578.0] | 553.3 [552.3–554.0] | 1.63 [1.62–1.64] | 1.59 [1.59–1.59] | 1988 | 2.50, 239 |
| HBM zero | 587.5 [578.8–587.8] | 560.9 [560.9–561.4] | 0.955 | 582.9 [575.2–583.2] | 556.2 [556.1–557.1] | 1.65 [1.64–1.66] | 1.59 [1.59–1.59] | 1997 | 2.48, 237 |
| DDR random | 261.3 [261.3–261.5] | 260.5 [260.1–260.7] | 0.997 | 258.9 [258.8–259.1] | 257.9 [257.7–258.1] | 2.02 [2.00–2.02] | 2.04 [2.03–2.04] | 2165 | 2.29, 218 |
| DDR varied | 261.4 [261.3–261.6] | 261.3 [260.0–261.3] | 1.000 | 259.0 [258.9–259.1] | 258.8 [257.8–258.9] | 1.99 [1.98–2.05] | 2.05 [1.99–2.06] | 2186 | 2.18, 211 |
| DDR const | 261.3 [261.3–261.3] | 261.1 [260.9–261.4] | 0.999 | 259.0 [259.0–259.1] | 258.8 [258.8–258.9] | 1.99 [1.99–1.99] | 2.00 [2.00–2.07] | 2427 | 2.20, 211 |
| DDR zero | 261.2 [261.2–261.4] | 260.9 [260.8–260.9] | 0.999 | 259.0 [258.9–259.2] | 258.7 [258.6–258.7] | 1.99 [1.99–1.99] | 1.99 [1.98–2.02] | 2494 | 2.45, 235 |

In every launch of both campaigns, socket 0 drew 348–350 W with 100% PCU power clipping and zero PCU thermal-limit cycles. The highest package temperature in December was 60 °C, against a stop at 77 °C. The October launches have no turbostat core clock.

**What the data show.**
- **The ceiling did not move up.** All four HBM patterns are 1.3–4.5% *lower* in kernel bytes and 1.2–4.6% lower in controller bytes. Each launch range is disjoint from October's, but each change is below the roughly 5% day-to-day level set as the decision rule, so none is called an effect. The highest December HBM read is 561 GB/s, with zeros. That is 56% of 1 TB/s, 65% of the HMAT 869 GB/s and 34% of the 1638 GB/s interface calculation.
- **The power budget moved toward the cores.** With constants and zeros, the uncore ran at 1.59 GHz against 1.63–1.65 GHz, while the cores ran at 1.99–2.00 GHz. With random and varied data the uncore was unchanged at 1.50–1.51 GHz and the cores ran at 1.90–1.91 GHz. Controller GB/s per uncore GHz is 344–350, the same capped line as before. The direction matches H-power: the clock the 350 W leaves to the uncore sets HBM bandwidth. The cause of the redistribution is not isolated; candidates are the missing cpufreq driver, EPB 0, and C1-only idle.
- **The data-pattern gap persists under the cap but is narrower.** Constants over random fell from +8.8% to +7.2% in kernel bytes, and zeros over random from +11.7% to +8.1%. The October interpretation, that the pattern acts through the power-limited uncore clock, is consistent with this: random data still runs the slowest uncore. Discriminator 1 (does the gap close without the cap?) cannot be applied, because the cap is still there.
- **DDR is unchanged** (≤ 0.3%), as in October, where DDR was not sensitive to the uncore clock in this range.
- **Energy.** At the computing socket the cost per controller byte is about the same: HBM const 607 → 631 pJ/B, random 672 → 678, DDR about 1351 both times. At node scope (both packages + DRAM) it is worse, mainly because the idle second socket now draws 211–239 W against 157–186 W: HBM const 966 → 1133 pJ/B (+17%), random 1050 → 1201 (+14%), DDR const 2396 → 2523 (+5%).

**Unresolved.** The no-cap question itself cannot be answered on this node while PL1 is 350 W, enabled and locked. Answering it needs a firmware change to PL1, or confirmation from the site of what the reconfiguration was meant to remove. Blocks 3–7 (`ustreams`, `e7c`, `uloaded`, `sustained`, `dual`) were not run. Their scripts are committed and dry-run checked.
