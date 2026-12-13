# Verdict: what holds one socket's HBM bandwidth at ~540 GB/s on node 14, and what 1 TB/s would take

*Campaign of 2026-12-13 on node 14 (Xeon Max 9480 × 2, Flat + Quadrant). There were 14 blocks and 14 Slurm jobs, all
COMPLETED, with no launch rerun. The data, predictions and per-block evaluation are in [HBM_CEILING.md](HBM_CEILING.md).
Decisions are in [HBM_CEILING_LOG.md](HBM_CEILING_LOG.md), figures in notebook 09. Labels: measured, derived,
estimated. "1 TB/s" comparisons use controller bytes of one socket, which here equal useful bytes within 1–2%.*

**Verdict.** Nothing in our hands moves one socket's HBM bandwidth by more than 5% for a given workload. The
socket is held by its 350 W package limit (PL1), which is enabled and locked in firmware. The PCU meets that limit
by clipping the uncore (mesh) clock to 1.5–1.65 GHz, and bandwidth is proportional to that clock. Even with the
clip removed, Quadrant mode would most likely stay below 1 TB/s per socket (estimated 830–990 GB/s; only
Copy-shaped traffic on the least-squares line reaches the upper end). 1 TB/s needs SNC4
clustering *and* a higher power limit, and both are firmware settings.

## Best numbers (measured)

| Scope | Read, random data | Read, constants | Best traffic shape (Copy, 1 read : 1 NT write) |
| --- | ---: | ---: | ---: |
| One socket, 56 cores, 6 s and 120 s | 527–543 useful (521–543 ctrl) | 573–584 | **610.7** random / **652.3** constants useful (602.2 / 641.5 ctrl) |
| Node, both sockets | **1,092.0** useful (1,106.8 ctrl) | — | **1,237.4** useful (1,225.2 ctrl), random |

The day held steady. The closing anchor is within +1.3% of the opening one, and December is within −2% to +2.5% of
October (same configurations, same reduction). Every 56-core HBM configuration ran at 347–356 W with 100% PCU power clipping and no thermal limiting.

## Does anything move it by more than 5%?

Only a change of *workload*. Copy-shaped traffic (one non-temporal or ordinary write per read) moves 12% more
useful bytes than a pure read at the same 350 W: in controller bytes, about 6% comes from more bytes per uncore cycle (κ 369 against 349) and 5% from a faster
uncore (1.64 against 1.56 GHz).
None of these, nor any lever that can be applied to a fixed workload, passes the 5% rule:
- core count or placement (fewer cores: −3% to −30%)
- request concurrency: 4 or 8 streams, software prefetch, 256-bit loads (−4% to +1%)
- idle-core state: `pause`, `tpause`, FMA neighbours (−1% to −7%)
- page and array size (≤ 1.7%)
- HBM + DDR splits (−2.4% to 0%)
- the 120 s sustained run (± 0.2% over time)

![Levers](../figures/09_hbm_ceiling/levers.png)

## The limit, and why

1. **The limit is programmed and locked.** `MSR_PKG_POWER_LIMIT = 0x80878d2000158af0`: PL1 350 W / 1 s and PL2
   420 W, both enabled, lock bit set. sysfs `enabled: 0` is the RAPL driver's way of reporting a BIOS-locked domain,
   not an absence of the limit. See [NODE14_ADMIN_NOTE.md](NODE14_ADMIN_NOTE.md).
2. **The PCU spends the budget on the cores and clips the uncore.** Measured at 10 ms resolution from an idle start,
   the clip begins in the first full sampling interval (≤ 23 ms). For the first 1.7 s the package runs above PL1 (370–395 W), and the
   headroom goes to a 2.6 GHz core clock while the uncore sits at 1.57 GHz. When PL1 pulls the cores to 2.0 GHz, read
   bandwidth *rises* 7%.
3. **Bandwidth is proportional to the clipped uncore clock.** Controller GB/s = κ × uncore GHz. κ is 348 for a read
   and 371 for Copy-shaped traffic. All 53 clipped read launches and about 10,600 burst intervals between 1.38 and
   2.02 GHz lie within about ±5% of this line (5–95% of κ; measured points, κ derived).
4. **Concurrency is not the limit at 56 cores.** With fewer cores the uncore runs faster (2.0 GHz at 28 cores) but
   each core is capped at about 13.5 GB/s by its own outstanding misses. That cap is about 42–44 lines in flight per
   core, derived with Little's law from the measured 200–210 ns loaded latency. At 56 cores, the same per-core
   concurrency would carry about 756 GB/s if the uncore were fast enough.

![Bandwidth against uncore clock](../figures/09_hbm_ceiling/bandwidth_vs_uncore.png)

## What 1 TB/s would require (one socket)

| Configuration | κ (GB/s per GHz) | at the 2.5 GHz uncore maximum (estimated) | uncore needed for 1,000 GB/s |
| --- | ---: | ---: | ---: |
| Quadrant read (node 14) | 349 | 872 [841–895] | 2.87 GHz, not reachable |
| Quadrant Copy (node 14) | 368 | 920 [888–945] | 2.72 GHz, not reachable |
| SNC4 read (node 13, measured 687 ctrl at 1.74 GHz) | 395 | 988 [954–1,015] | 2.53 GHz, at the maximum |
| SNC4 Copy (node 13, measured 756 ctrl at 1.60 GHz) | 474 | 1,184 [1,142–1,215] | **2.11 GHz** |

The SNC4 κ values come from one measured configuration each, on node 13; their bands carry node 14's fit spread,
not a fit of their own. The gap from the measured 532 GB/s (ctrl, read) to 1,000 GB/s decomposes into three steps:
- **traffic shape:** × 1.13, measured
- **clustering mode:** × 1.26, measured on node 13, which runs a different OS power state
- **uncore clock:** × 1.57 to reach 2.5 GHz, estimated

Removing the power clip is the largest step, but it is not enough on its own in Quadrant. The firmware's own HMAT
entry, 869 GB/s, equals the Quadrant read at 2.5 GHz on this line. The main uncertainty is the extrapolation above
2.02 GHz: no 56-core point exists there, and a mesh or HBM-device limit would lower every value in the third column.
The HBM2e interface allows 1,638 GB/s, so the devices themselves are not the bound below about 1.2 TB/s.

![Gap bridge](../figures/09_hbm_ceiling/gap_waterfall.png)

## What the administrators could still try

All the options below are OS-side and reversible. Details and expected gains are in the admin note.
1. Raise the uncore **minimum** clock for a 15-minute test: 0 to +28%. The gain depends on whether the floor
   survives RAPL clipping, which is unknown.
2. A cpufreq driver with a core-clock cap for memory-bound jobs: 0 to +10%.
3. A read-only Node Manager check: 0, but it confirms that no platform cap sits below PL1.
4. Releasing `cpu_dma_latency`: about 0.
5. 1 GiB pages: ≤ 1.5%.

Raising PL1 is a firmware change, and so is SNC4. On node 13, SNC4 measured +27% per socket in useful bytes, same traffic shape, at the same 350 W.
