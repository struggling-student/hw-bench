# Node 14: HBM bandwidth is held by the 350 W package limit — what the OS side could still change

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

* PCU counter `unc_p_freq_max_power_cycles` is at **100%** of cycles in every HBM run with 28 or more reading
  cores (161 of 161 lever-block launches; 98.8–100% in the replica blocks). Package power is held at 347–355 W, and PCU thermal-limit cycles are 0 (hottest package 64 °C).
* The clipped quantity is the uncore (mesh) clock. It falls from 2.5 GHz at idle to **1.5–1.65 GHz** with 56
  reading cores. Controller bandwidth follows it at about 350 GB/s per uncore GHz (370 for Copy-shaped traffic).
  One socket delivers 540 GB/s (read) to 652 GB/s (Copy, best case).
* From idle, the clip starts within the first 12–23 ms of a 56-core read. For the next 1.7 s the package runs at
  370–395 W (inside PL2). That headroom goes to the **cores** (2.6 GHz), not to the uncore (1.57 GHz). When PL1
  pulls the cores down to 2.0 GHz, read bandwidth *rises* by 7%.
* Other OS state: no cpufreq driver (`intel_pstate=disable`, no HWP), EPB 0, `acpi_idle` with POLL + C1 only.
  The tuned profile `hpc-compute` holds `/dev/cpu_dma_latency` at 1 µs. `intel_uncore_frequency` is loaded,
  with limits 0.8–2.5 GHz.

## 3. Requests, ranked by expected bandwidth gain (all reversible, no firmware change)

| # | Request | Expected effect on one socket's HBM bandwidth | Basis | Confidence |
| --- | --- | --- | --- | --- |
| 1 | **Raise the uncore minimum** for a 15-minute test: write `min_freq_khz` = 1800000, then 2000000, then 2200000 under `/sys/devices/system/cpu/intel_uncore_frequency/package_0{0,1}_die_00/`, then restore 800000. We run one read and one Copy at each setting. | **0 to +28%** (read 540 → up to about 690 GB/s at 2.0 GHz; Copy 650 → up to about 740), *if* the PCU honours the floor under PL1 by taking the power from the cores. If it clips below the floor anyway, 0. | measured κ ≈ 347 (read) and 371 (Copy) GB/s per GHz on the clipped line, up to 2.02 GHz | low: whether the floor survives RAPL clipping is the open question |
| 2 | **Load a cpufreq driver (`acpi-cpufreq`) and allow a core-clock cap** (`scaling_max_freq`, e.g. 1.2–1.6 GHz) for memory-bound jobs. | 0 to +10% | the PCU spends package headroom on the core clock (burst: +7% when the cores fell from 2.6 to 2.0 GHz). Steady state already runs the cores at 1.8–1.9 GHz, so the remaining margin is smaller. | low |
| 3 | **Read-only check of BMC / Node Manager power policy** (`ipmitool dcmi power reading`, `dcmi power get_limit`, any Node Manager policy). Not readable under our sudo rule. | 0 GB/s; it closes the question whether any platform cap sits below PL1 | the package sits exactly at PL1 = 350 W, which already explains the clip | high that it changes nothing; useful as confirmation |
| 4 | Release the `cpu_dma_latency` hold (tuned `hpc-compute` → a profile without `force_latency`) | ≈ 0 for full-socket jobs | ACPI exposes only C1, so there is no deeper state to enter. Idle neighbour cores in C1 already cost the readers less than spinning ones (−1% to −2%). | medium |
| 5 | Reserve 1 GiB hugepages | ≤ 1.5% | 4 KiB pages cost only 1.5% against 2 MiB THP. Array size has no effect from 1 GiB up. | high |

Not requested: an EPB change. It is already 0 (performance), and turbostat decodes `MSR_MISC_PWR_MGMT` as
`DISable-EPB`, so no effect is expected.

## 4. What only firmware (BIOS) can change

| Setting | Why firmware | Measured or estimated effect |
| --- | --- | --- |
| **PL1 / PL2 values and the lock bit** | `MSR_PKG_POWER_LIMIT` bit 63 is set | *Estimated*: with the uncore at its 2.5 GHz maximum, a 56-core read would reach **830–960 controller GB/s** per socket and Copy-shaped traffic 850–990. This is a linear extrapolation of the clipped line beyond its highest measured point (2.02 GHz), so the power it would need is unknown. Even with the package above PL1 (up to 395 W, inside PL2) the 56-core uncore never exceeded 2.02 GHz. |
| SNC4 sub-NUMA clustering | BIOS memory mode | *Measured* on node 13 (SNC4, same CPU, different OS power state): 691 GB/s read, 760 GB/s Copy per socket at the same 350 W clip. That is **+27%** over Quadrant here with the same traffic shape (useful bytes), from more bytes per uncore cycle (κ ≈ 395 read, 474 Copy, against 349 and 368 here). |
| HWP enable; deeper C-states (C6) in ACPI `_CST` | BIOS | none expected for full-socket bandwidth; partial-socket jobs only |

Intel's "up to 1 TB/s" HBM figure is not reachable on this node as configured. No OS-side setting we can test
moves the 350 W PL1. Requests 1 and 2 are the only software levers that could shift more of that fixed budget to
the uncore.
