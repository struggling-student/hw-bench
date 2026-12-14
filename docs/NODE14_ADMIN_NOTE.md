# Node 14: HBM bandwidth is held by the 350 W package limit — what the OS side could still change

**Update 2026-12-14: request 1 was tested at 2.0 GHz, and we ask for it to be reverted.** Write `800000` back to
`min_freq_khz` of `package_00_die_00` and `package_01_die_00`. The PCU honours the 2.0 GHz minimum only when the
package is under its power limit: at idle it sits at 1.98 GHz, at about 30 W more per package. Under a memory-bound
load the uncore still runs at 1.50–1.62 GHz with 100% power clipping. The power goes to the cores instead, and HBM
bandwidth fell 3–5% (56-core reads) and 9–16% (two configurations). See §5.

*One page for the system administrators. Measurements of 2026-12-13 on node 14 (Xeon Max 9480 × 2, Flat +
Quadrant, BIOS USE134F-7.10, microcode 0x2c0003e0). All readbacks used only the permitted `turbostat`, `perf stat`
and `ipmitool sensor`; nothing was written to an MSR or to sysfs. Details: `docs/HBM_CEILING.md`.*

## 1. The limit is programmed, enabled and locked

`turbostat` decodes `MSR_PKG_POWER_LIMIT = 0x80878d2000158af0` on both packages:

| Field | Bits | Value |
| --- | --- | --- |
| PL1 | 0–14 = 0xaf0 × 0.125 W; bit 15 enable, bit 16 clamp; window 1 s | **350 W, enabled, clamped** |
| PL2 | 32–46 = 0xd20 × 0.125 W; bit 47 enable; window 11.7 ms | 420 W, enabled |
| Lock | bit 63 | **set**: software cannot change either limit until reset |

`MSR_PKG_POWER_INFO`: TDP 350 W, RAPL range 220–812 W.

**Why sysfs `enabled: 0` does not mean "uncapped".** `/sys/class/powercap/intel-rapl:{0,1}/enabled` reads 0.
In the upstream Linux 5.14 RAPL driver (`drivers/powercap/intel_rapl_common.c`, `get_domain_enable()`), a domain
whose limit is BIOS-locked is reported as *not enabled*, because software cannot toggle it. The flag therefore
reflects the lock, not the state of the limit. (Checked against upstream 5.14; the distribution kernel's source
was not inspected.) The MSR and the counters below are the authoritative readback.

## 2. The PCU clips for power on every bandwidth-bound run

* PCU counter `unc_p_freq_max_power_cycles` is at **99–100%** of cycles in 173 of the 174 HBM launches with 28 or
  more reading cores in the lever blocks (one at 91%), and 98.8–100% in the replica blocks. Package power is held
  at 348–350 W (time-weighted over the steady window); PCU thermal-limit cycles are 0 (hottest package 64 °C).
* The clipped quantity is the uncore (mesh) clock: it falls from 2.5 GHz at idle to **1.5–1.7 GHz** with 56
  reading cores. At 56 cores controller bandwidth follows it at about 347 GB/s per uncore GHz for a read (370 for
  Copy-shaped traffic), within ±5%. One socket delivers 535–543 GB/s (read, random data) to 652 GB/s (Copy,
  constants).
* The clip starts in the first full 10 ms sampling interval. For the next ~1.7 s the package runs at 370–395 W
  (inside PL2). Where that headroom goes varies: after 6 s idle it goes to the **cores** (2.6 GHz) while the uncore
  stays at 1.5–1.6 GHz, and when PL1 later pulls the cores to 2.0 GHz the read rate rises 7% (constants; +2% with
  random data). In back-to-back launches the uncore rises instead in about half the configurations (23 of 48,
  +0.06 to +0.25 GHz).
* Other OS state: no cpufreq driver (`intel_pstate=disable`, no HWP), EPB 0, `acpi_idle` with POLL + C1 only.
  The tuned profile `hpc-compute` holds `/dev/cpu_dma_latency` at 1 µs. `intel_uncore_frequency` is loaded,
  with limits 0.8–2.5 GHz.

## 3. Requests, ranked by expected bandwidth gain (all reversible, no firmware change)

| # | Request | Expected effect on one socket's HBM bandwidth | Basis | Confidence |
| --- | --- | --- | --- | --- |
| 1 (**tested 14 Dec at 2.0 GHz: no gain, revert**, §5) | **Raise the uncore minimum** for a 15-minute test: write `min_freq_khz` = 1800000, then 2000000, then 2200000 under `/sys/devices/system/cpu/intel_uncore_frequency/package_0{0,1}_die_00/`, then restore 800000. We run one read and one Copy at each setting. | **0** if the PCU does not honour the floor under RAPL clipping. If it does (read, controller GB/s, model range of `docs/HBM_CEILING.md` §3.2, from 538 at 1.55 GHz): 1.8 GHz +7% to +16%; 2.0 GHz +17% to +29%; 2.2 GHz +27% to +42%, where the upper values exceed the 756 GB/s concurrency estimate. Copy-shaped traffic from 600 at 1.63 GHz: 2.0 GHz +16% to +23%. | bandwidth follows the uncore clock at 56 cores (measured 1.38–2.02 GHz); the power for a higher floor would come from the cores, which slow down; slower cores raised κ by 2–5% in the burst block, so κ is not expected to fall | low: whether the floor holds under clipping is unknown |
| 2 | **Load a cpufreq driver (`acpi-cpufreq`) and allow a core-clock cap** (`scaling_max_freq`, e.g. 1.6–2.0 GHz) for memory-bound jobs. | unmeasured; indication +2% to +7% | the only in-hand evidence: when the PCU itself lowered the cores from 2.6 to 2.0 GHz at the same uncore clock, the read rate rose 7% with constant data and 2% with random data. Steady-state cores already run at 1.6–2.1 GHz; a cap below 1.6 GHz is outside anything measured. | low |
| 3 | **Read-only check of BMC / Node Manager power policy** (`ipmitool dcmi power reading`, `dcmi power get_limit`, any Node Manager policy). Not readable under our sudo rule. | 0 GB/s; it closes the question whether any platform cap sits below PL1 | the package sits exactly at PL1 = 350 W, which already explains the clip | high |
| 4 | Release the `cpu_dma_latency` hold (tuned `hpc-compute` → a profile without `force_latency`) | ≈ 0 for full-socket jobs | ACPI exposes only C1, so there is no deeper state to enter. Idle neighbour cores in C1 already cost the readers less than spinning ones (−1% to −2%). | medium |
| 5 | Reserve 1 GiB hugepages | ≤ 1.5% | 4 KiB pages cost only 1.5% against 2 MiB THP. Array size has no effect from 1 GiB up. | high |

Not requested: an EPB change. It is already 0 (performance), and turbostat decodes `MSR_MISC_PWR_MGMT` as
`DISable-EPB`, so no effect is expected.

## 4. What only firmware (BIOS) can change

| Setting | Why firmware | Measured or estimated effect |
| --- | --- | --- |
| **PL1 / PL2 values and the lock bit** | `MSR_PKG_POWER_LIMIT` bit 63 is set | *Estimated*: with the uncore at its 2.5 GHz maximum, a 56-core read would reach **766–869 controller GB/s** per socket and Copy-shaped traffic 857–921 (model range: the spread between model forms, `docs/HBM_CEILING.md` §3.2). The 56-core line is measured only up to 2.02 GHz, so these are extrapolations, and the power they would need is unknown. Even with the package above PL1 (up to 395 W, inside PL2) the 56-core uncore never exceeded 2.02 GHz. |
| SNC4 sub-NUMA clustering | BIOS memory mode | *Measured* on node 13 (SNC4, same CPU): 691 GB/s read, 760 GB/s Copy per socket, **+27%** over Quadrant here with the same traffic shape (useful bytes). Node 13 also differs in OS power state (acpi-cpufreq, EPB 6), runs its packages at 363 W rather than 349 W and its cores at 1.4–1.6 GHz, so not all of the +27% is the clustering mode. For the read, about half of it is a faster uncore (1.74 against 1.55 GHz) and half more bytes per uncore cycle (κ 395 against 347). |
| HWP enable; deeper C-states (C6) in ACPI `_CST` | BIOS | none expected for full-socket bandwidth; partial-socket jobs only |

Intel's "up to 1 TB/s" HBM figure is not reachable on this node as configured. No OS-side setting we can test
moves the 350 W PL1. Requests 1 and 2 were the only software levers that could shift more of that fixed budget to
the uncore; request 1 did not (§5). By our estimate, 1,000 GB/s per socket would need SNC4, Copy-shaped traffic and an uncore at 2.1–2.4 GHz
together, which means a firmware change to the power limit.

## 5. Result of request 1 (2026-12-14, measured)

Setting as applied: `min_freq_khz` = 2000000 on both packages, read back by our job at its start and end. PL1 was
unchanged. One 11-minute job reran the 13 Dec reference launches (job 6110707; `docs/HBM_CEILING.md` §2.13).

| | 13 Dec (minimum 800 MHz) | 14 Dec (minimum 2.0 GHz) |
| --- | ---: | ---: |
| Uncore at idle (both packages) | 1.38–1.77 GHz | 1.98 GHz |
| Package power at idle | ≈ 175 / 171 W | 205 / 198 W |
| Uncore under a 56-core HBM read | 1.53–1.55 GHz | 1.50–1.51 GHz |
| PCU power-limit cycles | 100% | 100% |
| HBM read, one socket (useful GB/s) | 535–543 | 520–521 |
| 42-core read; Copy with constant data | 486.5; 652.3 | 410.8; 591.0 |

The PCU ranks PL1 above the uncore minimum: under the power limit, the minimum is not a floor. With it set, the
uncore no longer rises with demand inside the 350 W budget, and the cores take the power instead (up to their
2.6 GHz maximum). The intermediate settings in request 1 (1.8 and 2.2 GHz) are not worth testing for the same
reason. Request 2 (a core-clock cap) is now the only software-side candidate. This run is consistent with it:
wherever the cores ran faster, the uncore ran slower and bandwidth fell.

