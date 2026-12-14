# Verdict: what holds one socket's HBM bandwidth at ~540 GB/s on node 14, and what 1 TB/s would take

*Campaign of 2026-12-13 on node 14 (Xeon Max 9480 × 2, Flat + Quadrant): 14 blocks, 14 Slurm jobs, all COMPLETED,
no launch rerun. Phase 3 on 2026-12-14: one block under the 2.0 GHz uncore minimum set by the administrators. Data, frozen predictions and per-block evaluation: [HBM_CEILING.md](HBM_CEILING.md). Decisions:
[HBM_CEILING_LOG.md](HBM_CEILING_LOG.md). Independent review and its resolution:
[HBM_CEILING_REVIEW.md](HBM_CEILING_REVIEW.md). Figures: notebook 09.*

*Labels: measured, derived, estimated. "1 TB/s" comparisons use controller bytes of one socket; for the 56-core read
and Copy configurations, useful and controller bytes agree within 3%.*

**Verdict.**
- **Nothing in our hands moves one socket's HBM bandwidth by more than 5% for a given workload.** The socket runs at
  its 350 W package limit (PL1), which is enabled and locked in firmware. The PCU meets that limit with a clipped
  uncore (mesh) clock of 1.5–1.7 GHz, and at 56 cores bandwidth follows that clock (measured).
- **Removing the clip would most likely still leave Quadrant mode below 1 TB/s per socket** (estimated 766–921
  GB/s at the 2.5 GHz uncore maximum, across model forms and traffic shapes).
- **In every model form, 1 TB/s per socket needs three things together:** SNC4 clustering, Copy-shaped traffic,
  and an uncore clock of 2.1–2.4 GHz, which only a higher power limit can buy. Both the clustering mode and the power
  limit are firmware settings.
- **The administrators' 2.0 GHz uncore minimum (14 Dec) does not get past PL1** (measured). The idle uncore sits at
  2.0 GHz, but under load the PCU overrides the floor: the uncore runs at 1.50–1.62 GHz, clipping stays at 100%,
  and no configuration gains. The 56-core reads lose 2.9–4.6% and two configurations lose 9–16%, while idle
  packages draw about 30 W more.

## Best numbers (measured)

| Scope | Read, random data | Read, constants | Best traffic shape (Copy, 1 read : 1 NT write) |
| --- | ---: | ---: | ---: |
| One socket, 56 cores, 6 s and 120 s | 535–543 useful (529–538 ctrl) | 573–584 useful | **610.7** random / **652.3** constants useful (599.5 / 639.8 ctrl) |
| Node, both sockets | **1,092.0** useful (1,082.3 ctrl) | — | **1,237.4** useful (1,214.3 ctrl), random |

- **Drift:** the closing anchor is within 1.3% of the opening one.
- **December against October:** −2% to +2.7% on the same configurations and the same reduction.
- **Power and clipping:** every 56-core HBM configuration ran at 348–350 W (time-weighted) with 100% PCU power
  clipping and no thermal limiting.

## Does anything move it by more than 5%?

Only a change of *workload*. Copy-shaped traffic moves 12.4% more useful bytes than a pure read at the same 350 W.
In controller bytes, 6% of that is more bytes per uncore cycle (κ 368 against 348) and 5% is a faster uncore (1.63
against 1.55 GHz). Triad-shaped traffic (2 reads : 1 NT write) passes narrowly, at +5.3%.

None of the levers available for a fixed workload passes the 5% rule:

| Lever | Change in useful GB/s |
| --- | ---: |
| Core count and placement | −3% to −30% with fewer cores |
| Request concurrency (4 or 8 streams, software prefetch, 256-bit loads) | −4% to +1% |
| Idle-core state (`pause`, `tpause`, FMA neighbours) | −1% to −7% |
| Page and array size | ≤ 1.7% |
| HBM + DDR splits | −2.4% to 0% |
| 120 s sustained run, over time | ± 0.2% |

![Levers](../figures/09_hbm_ceiling/levers.png)

## The limit, and why

1. **The limit is programmed and locked.** `MSR_PKG_POWER_LIMIT = 0x80878d2000158af0`: PL1 350 W / 1 s and PL2
   420 W, both enabled, lock bit set. It reads the same at the start and the end of the day. A sysfs `enabled: 0` is
   how the RAPL driver reports a BIOS-locked domain; it does not mean the limit is absent.
2. **At 56 cores the PCU meets PL1 with a clipped uncore clock**, and the clip starts in the first full 10 ms
   sampling interval. How it spends the headroom above PL1 (the first ~1.7 s at 370–395 W) depends on the launch's
   history:
   - After 6 s idle (the burst block), the headroom goes to a 2.6 GHz core clock while the uncore stays at
     1.5–1.6 GHz.
   - In back-to-back launches, the uncore rises in 23 of 48 configurations, by 0.06–0.25 GHz, and bandwidth rises
     3–9%.
3. **Bandwidth follows the clipped uncore clock, nearly in proportion** (measured at 56 cores only). Controller GB/s
   per uncore GHz (κ) is 347 for a read and 370 for Copy-shaped traffic in the 350 W launches. All 59 launches and
   90–96% of the 10,600 burst intervals between 1.38 and 2.02 GHz lie within ±5% of their family's κ.
   κ is not one constant, though:
   - It is 4–5% lower in the burst intervals.
   - At the same uncore clock it rises 2–5% when the cores slow down.
   - Over the burst's wider range, the line is flatter than proportional.
4. **Request concurrency gives a second, lower estimate for reads.** With fewer cores the uncore runs faster
   (2.0 GHz at 28 cores), but each core delivers at most 13.5 GB/s. If 56 cores kept that per-core rate (same lines
   in flight, same loaded latency), they would carry 756 GB/s (derived). That is the bottom of the clock model's
   range, and it is also below 1 TB/s.

![Bandwidth against uncore clock](../figures/09_hbm_ceiling/bandwidth_vs_uncore.png)

## What 1 TB/s would require (one socket, estimated)

The value at 2.5 GHz is a *model range*: the lowest and highest of the forms the data allow. These are κ from the
launches, κ from the burst intervals, and burst least squares. The range is a spread between models, not a
confidence interval.

| Configuration | κ (GB/s per GHz) | at the 2.5 GHz uncore maximum | uncore needed for 1,000 GB/s |
| --- | ---: | ---: | ---: |
| Quadrant read (node 14) | 347 | 766–869 | 2.88–3.27 GHz, not reachable |
| Quadrant Copy (node 14) | 368 | 857–921 | 2.71–2.92 GHz, not reachable |
| SNC4 read (node 13, measured 687 ctrl at 1.74 GHz) | 395 | 827–988 | 2.53–3.02 GHz, not reachable |
| SNC4 Copy (node 13, measured 756 ctrl at 1.60 GHz) | 474 | 1,047–1,184 | **2.11–2.39 GHz** |

How to read the SNC4 rows:
- They come from one measured configuration each, on the other node of this study.
- They are **confounded**: node 13 runs its packages at 363 W, its cores at 1.4–1.6 GHz, with a different cpufreq
  driver and EPB 6. The low end allows for up to 5% of κ coming from the slower cores.
- The bridge in the figure below is one ordering of three interacting steps, from the measured 538 GB/s
  (ctrl, read). The factors depend on the order:

  | Step | Factor |
  | --- | ---: |
  | Traffic shape | × 1.06–1.20 |
  | Clustering mode | × 1.14–1.29 |
  | Uncore clock | × 1.39–1.62 |

The largest uncertainty is the extrapolation above the highest measured 56-core point, 2.02 GHz for Copy and 1.89 GHz
for a read. A mesh or HBM-device limit there would lower every value in the third column.

![Gap bridge](../figures/09_hbm_ceiling/gap_waterfall.png)

## Phase 3: the 2.0 GHz uncore minimum (14 Dec, measured)

The administrators applied request 1 at its middle setting (`min_freq_khz` = 2000000 on both packages; PL1
unchanged). One block reran the 13 Dec reference launches unchanged (job 6110707, 43 of 44 launches accepted;
[HBM_CEILING.md](HBM_CEILING.md) §2.13).

| | 13 Dec (800 MHz minimum) | 14 Dec (2.0 GHz minimum) |
| --- | ---: | ---: |
| 56-core read, random: useful GB/s | 535–543 | 520–521 |
| uncore GHz / busy core MHz | 1.53–1.55 / 1,767–1,849 | 1.50–1.51 / 1,901–1,904 |
| Copy NT: random / constants, useful GB/s | 610.7 / 652.3 | 610.7 / 591.0 |
| 42-core read, random: useful GB/s (uncore GHz) | 486.5 (1.75) | 410.8 (1.55) |
| both sockets, read / Copy, node useful GB/s | 1,092.0 / 1,237.4 | 1,052.0 / 1,207.5 |
| package W, PCU power clipping | 348–350, 100% | 348–350, 100% |
| idle package W (start snapshot) | ≈ 175 / 171 | 205 / 198 |

- **The floor holds only where power allows.** At idle, and in the two configurations that already ran at ≥ 2.0 GHz
  at 350 W (28 cores; write-only), the uncore reads 1.98–2.08 GHz. Every launch with 42 or more reading cores ran at
  1.50–1.62 GHz (perf CHA clock; turbostat agrees).
- **The power went to the cores instead.** Busy cores are 50–140 MHz faster in the 56-core reads, and at their
  2.6 GHz maximum in the two configurations that lost most. The κ line itself holds (κ within 2% of 13 Dec at 56
  cores): bandwidth moved *along* it, to a slightly lower clock.
- **The 2.0–2.5 GHz extrapolation is still untested.** The uncore never reached 2.0 GHz under load, so this block
  could not test the model above its measured range.
- **Recommendation:** restore `min_freq_khz` to 800000 on both packages. The floor costs every job on the node
  about 30 W per idle package and buys no bandwidth. Settings of 1.8 and 2.2 GHz are not worth a test: the PCU
  overrides 2.0 GHz under the same limit.

![Floor launches over the 13 Dec model](../figures/09_hbm_ceiling/bandwidth_vs_uncore_floor.png)

## What the administrators could still try

All of these are OS-side and reversible. Details are in [NODE14_ADMIN_NOTE.md](NODE14_ADMIN_NOTE.md).

| Rank | Request | Expected gain |
| ---: | --- | --- |
| — | ~~Raise the uncore minimum~~: **tested 14 Dec at 2.0 GHz, overridden under PL1** | none; −3% to −16%, +30 W idle per package. Restore 800 MHz |
| 1 | A cpufreq driver with a core-clock cap | Unmeasured; the in-hand hint is +2% to +7% when the PCU itself lowered the cores from 2.6 to 2.0 GHz. The floor block adds the converse: where the cores rose to 2.6 GHz, the uncore lost 0.16–0.20 GHz and bandwidth fell 9–16% |
| 2 | A read-only Node Manager check | None, but confirms that no platform cap sits below PL1 |
| 3 | Releasing `cpu_dma_latency` | About 0 |
| 4 | 1 GiB pages | ≤ 1.5% |

What only firmware can change:
- **PL1.**
- **SNC4.** On node 13, SNC4 measured +27% per socket in useful bytes with the same traffic shape. That node runs at
  363 W with slower cores, so not all of the +27% is the clustering mode.
