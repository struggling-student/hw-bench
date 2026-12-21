# SNC4 findings (cresco8-hbm13, 2026-12-13, the gddr and gsweep blocks of 2026-12-14, and the gfill block of 2026-12-21)

What the SNC4 campaign found, ordered from most to least certain. Labels: measured (m), derived (d), estimated (e).
The data are 14 result blocks and 3 smoke blocks:
- 818 of 819 launches accepted (753 of 753 on 13–14 December, 65 of 66 in the two runs of `gfill`);
- 16 exclusive jobs and two SSH blocks on the drained node, 4.38 node-hours;
- every block opens with the drift anchor (56-core HBM read on socket 0), which stayed at 694–705 GB/s (block medians) on
  all three days, within ±1.1% of its median (`gddr` 700.1, `gsweep` 700.2, `gfill` 693.9);
- `gfill` ran under a newer build of the same kernel, and 3 of the 33 launches of its first run had disturbed windows of unknown cause
  (`SNC4_CAMPAIGN_LOG.md`, D9). Its medians are used; its ranges are wider than the other blocks'.

Campaign ids are in `configs/two_modes.json`. The run is in `SNC4_CAMPAIGN_LOG.md`, the prediction ratings in
`TWO_MODES.md` §5, and the tables in `data/processed/two_modes/` (notebook 08).

Two kinds of statement appear below:
- **Within SNC4** (sections 1–8): same node, same day, same harness. The only uncertainty is the measurement itself:
  3 launches per case, spread typically under 1%.
- **SNC4 against Quadrant** (section 9): every Quadrant reference is from cresco8-hbm14, a different machine, measured
  in October–November. A difference counts only above 5% and only if no confound explains it. The node is a confound
  the data cannot bound, so these statements are weaker.

## 1. Where the pages are decides the rate (within SNC4)

| 14 cores of domain 0 reading … | GB/s (m) | × own HBM (d) | idle latency, ns (m) |
| --- | --- | --- | --- |
| own HBM node | 222 | 1.00 | 127 |
| row neighbour's HBM (domains 0↔1, 2↔3) | 140–143 | 0.62–0.65 | 139 |
| column neighbour's HBM (0↔2, 1↔3) | 126 | 0.55–0.57 | 144 |
| diagonal tile's HBM (0↔3, 1↔2) | 121 | 0.53–0.55 | 155 |
| other socket's HBM | 40 | 0.18 | 248 |
| page interleave over the socket's 4 HBM nodes | 191 (THP on) / 219 (THP off) | 0.86 / 0.99 | — |
| own DDR node | 67 | 0.30 | 104 |

- SLIT gives every cross-tile pair distance 14, but the pairs differ. Under the 5% rule the bandwidth shows two
  classes: the row neighbour (140–143 GB/s) above column and diagonal (126 and 121, 3.5–4.4% apart). Idle DDR latency
  separates all three (114 / 121 / 132 ns); HBM latency separates the diagonal only (139 / 144 / 155 ns). The order is
  that of a 2 × 2 tile grid (rows, columns, diagonals). `numactl -H` cannot tell a scheduler which neighbour is cheap.
- With all four domains crossing tiles at once, the socket reads 268 GB/s (offset 1) or 326 GB/s (offset 2), that is
  0.38–0.47 × local. Crossing costs more under load than one domain alone suggests (G4 failed: predicted 0.55–0.80).
- **The 40 GB/s from the other socket is the rate of one remote HBM node, not of the path between the sockets** (`gfill`,
  m). 16 cores, 4 per domain, reach all four remote HBM nodes and read 123 GB/s; all 56 cores read 116 from the other
  socket's HBM and 123 from its DDR (0.17–0.18 × the local HBM anchor).

## 2. The SNC4 placement recipe works, and its alternatives are named and measured (within SNC4)

| one socket, 56 cores | GB/s (m) | × anchor (d) |
| --- | --- | --- |
| 4 processes, each bound to its domain's HBM node (the anchor) | 694–705 | 1.00 |
| 1 process, first touch over the 4 HBM nodes (`--membind 8-11`) | 692 | 1.00 |
| … the same with 48 GiB (12 GiB per node) | 692 | 1.00 |
| 1 process bound to one HBM node | 123 | 0.18 |
| 1 process, page interleave over the 4 HBM nodes | 381 (THP on) / 432 (THP off) | 0.55 / 0.62 |
| 1 process on DDR, no policy | 267 | 0.38 |
| one process over both sockets' 8 HBM nodes, first touch | 1,368 | 1.98 × one socket |
| … the same, page interleave over the 8 nodes | 226 (THP on) / 254 (THP off) | 0.17 / 0.19 × first touch |

- **Per-domain locality makes the socket.** Each thread first-touches its own array, so a single process with
  `--membind` over the 4 HBM nodes is as good as 4 bound processes. Binding the whole socket to one node, or page
  interleave, gives most of the gain away.
- **THP off speeds page interleave by 13–15%.** With 2 MiB pages the 56 streams pile onto fewer nodes at a time
  (P4d failed: predicted no difference).
- **Capacity spill costs nothing at 14 cores, up to 28 GiB.** `--preferred` to the 16 GiB local HBM node spills to the
  row neighbour's HBM (node 9), never to DDR, because the kernel's fallback list for a CPU-less node puts the other HBM
  nodes first.
  - Residency from the records: 20 GiB went 15.97 + 4.03 GiB, and 28 GiB 15.97 + 12.03 GiB.
  - The domain reads 1.04–1.05 × its 2 GiB rate (G7, G8 failed: predicted a DDR spill and 0.65–0.95 ×).

## 3. The socket is power-bound from about 20–24 streaming cores (within SNC4)

- Socket 0 sits at 357–365 W (m) from about 20–24 streaming cores on, with PCU power clipping at 96–100% from 3 domains
  on. The uncore falls from 2.5 GHz to 1.52–1.74 GHz and the busy core clock from 2.6 to 1.4 GHz at 56 cores.
  - The package reads about 12 W above PL1 = 350 W in every clipped one-socket launch (360.5–364.8 W). On hbm14 the
    Slurm bandwidth search reads the same (361.7–362.7 W), but the SSH stream-gap campaign (e7c) reads 349.7–352.2 W
    while clipping, so the offset depends on the campaign, not only the node.
- **No reduced core count beats 14 per domain.** 4 domains × k = 4…14 read 296 / 421 / 518 / 574 / 637 / 691 GB/s.
  Spread layouts beat packed at 16 (+14%), 24 (+10%) and 32 cores (+6%) and equal them from 40.
- **The lowest energy per byte is at the highest rate:** 526 pJ per useful byte (d, socket-0 package) at 56 cores. A
  pinned package power turns pJ/B into the inverse of GB/s.
- **Adding domains slows each one:** 222 → 216 → 195 → 173 GB/s per domain for 1–4 domains (0.78 × at 4).
- **Triad:** 725 GB/s at 56 cores, above the read (691 in the same block), with ctrl/useful 0.994. The same kernel and byte model show
  Triad ≥ read in the Quadrant campaigns that ran both (0.996–1.033).

## 4. Two sockets add up (within SNC4)

- Both sockets together read 1,381 GB/s = 1.0075 × the two sockets alone (d); Triad 1,461 GB/s (m).
- That Triad is 1.0% above Reguly's two-socket SNC4 BabelStream Triad, 1,446 GB/s. Benchmark and memory mode still
  differ, so read it as consistency, not identity.
- Socket 1's four domains read 220–227 GB/s, like socket 0's 220–228 (block medians; G1 held).

## 5. DDR per domain is 2 channels; with few readers the rate depends on how they fall into 4 CPU groups (within SNC4)

- One domain's DDR saturates at 67–68 GB/s (m) from 7 cores, about a quarter of Quadrant's 8-channel socket DDR (262–268 GB/s at saturation). Four domains give
  267 GB/s, the socket's DDR.
- **The read rises in a step.** k = 1 / 2 / 3 / 4 / 5 / 6 / 7 cores read 19.4 / 37.4 / 39.8 / 39.8 / 52.4 / 64.6 /
  68.2 GB/s, 3 launches each, spread under 1%.
  - Four cores barely beat two. From k = 4 each added core gives about 12.4 GB/s.
  - Page size changes nothing (THP off 39.6).
  - Pages, CPUs, busy cycles and controller bytes are as expected in every q1 and Q1c record.
  - **But the campaign contradicts it.** In q6, 4 DDR readers on CPUs 1–4 of the same domain, next to a pointer
    chaser on CPU 0, read 56.1 GB/s (same 2 GiB per member, same policy and kernel); 4 readers on CPUs 1–4 reading the
    neighbour tile's DDR, with the chaser, read 51.8. 4 readers on CPUs 0–3 (q1), on CPUs 10–13 (q9 h = 10) and per domain in q3b read
    39.1–39.8. So the step is not a function of the reader count alone.
  - **The diagnostic `gddr` (2026-12-14, G18–G21 frozen in TWO_MODES §3.3) settles what it is: the CPU set, not the
    chaser** (`q1d.csv`, m, 3 launches each, all accepted).
    - 4 readers alone on CPUs 1–4 read 56.6 GB/s: 1.43 × CPUs 0–3 (39.6) and CPUs 10–13 (39.7).
    - A chase beside the readers changes nothing. On CPU 4 beside 0–3 the readers stay at 39.8; a chase on HBM, or
      on the next domain's DDR, moves them by under 0.5%. G18 and G19 failed; G20 and G21 held.
    - Both controls repeated the earlier values within 0.4% (q1's 0–3 at 39.6 against 39.8; q6's set at 56.3
      against 56.1), so the day-to-day repeatability is not in question.
    - Uncore clock (2.49–2.50 GHz), package power (253–260 W, unclipped) and controller bytes (equal to useful
      bytes) do not separate the sets.
    - The effect is on DDR only. 4 HBM readers read 74.3 GB/s on CPUs 0–3 (q3) and 74.6 on CPUs 1–4 (q6, beside a
      chase; that the chase changes nothing is measured for DDR readers and assumed here). So CPUs 0–3 are not slow
      readers in general; their DDR reads stop near 40 GB/s.
    - **Consequence.** The per-domain DDR rate at partial core counts holds for the CPU ids it names, not for "k
      cores". The Q1c curve (k = 1 … 7 on CPUs 0 … k − 1) is one such set. The Quadrant spread layouts use the same
      ids, so the cross-mode references are like for like.
  - **The sweep `gsweep` (2026-12-14, G22–G25 frozen in TWO_MODES §3.4, all held) maps the sets** (`q1e.csv`, m,
    3 launches each, 135/135 accepted).
    - One reader reads 19.0–19.8 GB/s on every CPU of s0d0 (G22).
    - Three consecutive readers read either 39.7 GB/s (CPUs starting at 0, 1, 4, 7, 10, 11) or 53.3–53.7, nothing
      between.
    - **Four groups.** Exactly one split of the 14 CPUs into runs of consecutive CPUs makes "capped" mean "all three
      in one run": {0–3}, {4–6}, {7–9}, {10–13} (d, every split tried, `sweep_groups`). The grouping is derived
      after the data.
    - **Out-of-sample check.** The 4-reader and strided sets were not used to find the groups, and every one fits
      them. Ordered by the most readers any one group holds:
      - 4 in one group: 39.7 (0–3, 10–13);
      - 3 + 1: 53.4–56.6 (six windows);
      - at most 2 per group: 64.0–64.2 (2–5, 5–8, 8–11; CPUs 0, 2, 4, 6; 1, 3, 5, 7; 0, 4, 8, 12).
    - The other domains repeat it: s0d1 and s1d0 read 39.5–39.7 on their first four CPUs and 56.2–56.6 on the
      shifted four (1.42–1.43 ×, G24).
    - It accounts for every one-domain DDR number before it:
      - q1's k = 3 and 4 fill the first group (39.7);
      - k = 5, 6, 7 add cores to the second group (52.4, 64.6, 68.2, the last at the 2-channel saturation);
      - q6's 1–4 is 3 + 1 (56.1);
      - q9's 10–13 is one full group (39.1).
    - **Consequence.** For DDR reads with 3–8 cores on a domain, placing the readers over the groups is worth up to
      1.62 × (4 readers: 64.2 against 39.7). With many readers per domain it stops mattering (14 cores 67.3, the
      2-channel ceiling). HBM readers do not show it.
    - **Why is not measured.** The records do not hold the CPUs' positions on the mesh. That each group shares one
      resource that limits DDR reads to about 40 GB/s (13.2 GB/s a core with 3 readers) is a hypothesis (e); so is
      any link to the mesh layout.
  - Little's law (e), assuming constant lines in flight per core and calibrated on the measured 104 ns idle latency
    at k ≤ 2 (so k ≤ 2 gives about 104 by construction), puts the effective latency at 184–203 ns from k = 4 on. The
    q6 neighbours (4 readers at 56.1 GB/s, chaser latency 214 ns) do not fit that assumption, so this is a reading,
    not a mechanism.
  - **Mechanism not identified.** Prefetch throttling and controller page policy were candidates (e); a cause that
    depends on which CPUs read, with the same memory and the same count, makes a controller-side policy less likely.
  - G16 failed: the drop holds, but the per-core increment is 12.4 against "about 10" (8–12, set after q1 and before the ghybrid data).
    A post-hoc reading that rated it "partly held" was reverted after the independent review. The k = 3/5/6 ranges
    were frozen after q1 had measured k = 2, 4 and 7, so their holding is weak support.
- **DDR latency quadruples under load.** Idle 104 ns, 214 ns with 4 streaming neighbours, 410 ns with 13. HBM goes
  127 → 138 → 161 ns.
- **Beside 55 readers, the whole socket, a chase waits 180 ns on HBM and 407 ns on DDR** (`gfill`, m; 5 and 6 launches). HBM
  rises from 161 ns beside 13 as the package clips; DDR does not rise from 410, because 13 readers already fill the domain's
  two channels. Quadrant on hbm14 has 209 and 373 ns under the same load (mode and node not separable).

## 6. DDR readers that saturate their domain slow its HBM readers (within SNC4)

| one domain, h HBM + (14 − h) DDR cores | HBM cores mixed / alone, GB/s (m) | HBM slowdown (d) | DDR cores mixed / alone (m) |
| --- | --- | --- | --- |
| h = 4 | 30.7 / 74.3 | 2.42 × | 67.1 / 67.7 |
| h = 7 | 106.5 / 125.3 | 1.18 × | 67.4 / 68.2 |
| h = 10 | 171.5 / 170.4 | none | 39.1 / 39.8 |
| h = 12 | 198.5 / 198.4 | none | 38.5 / 37.4 |

- **Saturated DDR slows HBM readers.** When the domain's DDR side is saturated (h = 4, 7), the HBM readers of the
  same domain lose up to 59% of their rate. Below DDR saturation (h ≥ 10) there is no interference.
  - Neither placement (pages as bound) nor power explains it: 290–330 W, 0% clipping, uncore 2.45–2.50 GHz.
  - A candidate (e) is long-latency DDR requests occupying the domain's shared request queues; this campaign has no
    counter for them.
- **Hybrid helps unclipped and gives nothing under the clip.** On one unclipped domain a small DDR share adds rate:
  h = 12 reads 237 GB/s, 1.07 × HBM-only (G14 failed: predicted ≤ 1.00 ×). On the whole socket, under the package
  clip, no split beats HBM-only by 5%: h = 13 0.997 ×, h = 12 0.96 ×, h = 10 0.76 ×, h = 7 0.75 × (G15 held).
- **Those losses depend on which CPUs read DDR** (`gfill`, 2026-12-21, m). All the splits above put the DDR readers on
  each domain's last CPUs. For 42 HBM + 14 DDR readers per socket, both under the clip at 363 W:

  | DDR readers | total, GB/s | HBM + DDR | × anchor (d) | uncore GHz |
  | --- | --- | --- | --- | --- |
  | every fourth CPU (3, 7, … 55) | 721 | 540 + 181 | 1.04 | 1.59 |
  | the last 3 or 4 CPUs of each domain | 538 | 414 + 123 | 0.77 | 2.17 |

  Striped reads 1.34 × contiguous, repeated within 0.5% in 6 launches each, and on both sockets 1,453 GB/s (2.02 × one).
  Striping spreads the DDR readers over the CPU groups of section 5, and the HBM readers gain too. The gain over HBM-only
  (4%) is below the 5% threshold, so "no split beats HBM-only" stands; "a split loses a quarter" does not. The h = 7,
  10, 12, 13 splits have not been run striped.

## 7. Data pattern: about 5%, and only where the package clips (within SNC4)

- Random against constant data, each against its own block's random case (m): at 4 × 14 cores random reads 4.9% below
  constants and 5.6% below zeros (constants 5.2% and zeros 5.9% above random; uncore 1.80–1.82 against 1.71 GHz); at
  4 × 8 cores 2.6% below; on one unclipped domain 0.4%.
- The 56-core cell sits on the 5% threshold, above or below it depending on the base. The P7 statement's own form
  ("random 3–12% below constants") gives 4.9%. P7 failed in either form: the one-domain cell does not move.
- Same direction as Quadrant's E6 (+9%), smaller.

## 8. Uncore boxes follow the domain (within SNC4)

- One domain's HBM traffic lands 99.9% on its own tile's 8 HBM boxes (smoke, q7q8).
- Domains read 220–228 GB/s HBM (block medians) and 67.2 GB/s DDR each (Q8: a 4% spread over the four HBM domains, none over DDR).
- One-domain page interleave shows ctrl/useful 0.964–0.971: about 3.5% of the useful bytes never reach a controller.
  - Every domain's local read is at 0.998–0.999, so no counter box is missing.
  - Candidate (e): LLC hits in the slices of the three idle tiles, where those lines are homed.

## 9. SNC4 against Quadrant (different nodes: hbm13 against hbm14)

Every statement here compares two machines. Mode and node are not separable in any of them.

- **Unclipped, about equal.** One domain's 14 cores read 222 GB/s against Quadrant's 225 on 14 cores (0.99 ×; P1a
  inconclusive, SNC4 half held). This is a local SNC4 stack against Quadrant's hash over 4 stacks, so it does not show
  that the two chips are alike.
- **Clipped, SNC4 on hbm13 is higher.**
  - Per socket, socket-matched (d): 1.20–1.23 × on socket 0 (691–702 against 571–578 GB/s) and 1.16–1.18 × on
    socket 1 (679–688 against 585–587).
  - Two sockets 1.19 × (1,381 against 1,163).
  - These read ratios are all beyond Quadrant's 9.7% cross-campaign spread. P2a failed: SNC4 691 against its frozen
    545–615.
  - Triad 725 against 553 at 56 cores (1.31 ×) rests on a one-launch SSH reference at ≤ 357 W: not rated.
- **Observations consistent with a mode effect, none decisive (e):**
  - (b) clipped useful GB/s differs between the two sockets of either node by ≤ 3.4%, well below the 16–23% gap; this
    bounds chip-to-chip variation within a node, not node-level differences (cooling, firmware settings);
  - (c) both hbm13 sockets move 1.04–1.17 × more controller bytes per uncore cycle than either hbm14 socket; within
    one case on hbm13 this quantity moves about 3.5% with die temperature, and the two uncore clock sources differ by
    up to 4%;
  - (d) TinyLlama.c decode on hbm13 itself is 1.175 × faster with SNC4 domain ranks than with Quadrant (outside this
    repository; it also changes the software decomposition, so it is not a pure memory-mode test);
  - (e) in October hbm13 itself, in Quadrant and Cache mode, read about what hbm14 read in Quadrant and Flat. The 56-core
    8 GiB read on socket 0 gave 527–561 GB/s useful on hbm13 (campaign medians, 15 campaigns of 20 and 31 October;
    349–360 W, uncore 1.55–1.69 GHz) and 534–555 on hbm14 (October campaigns). So the two nodes were alike before the change to SNC4. All
    controller traffic of the counted hbm13 runs, with fills and DDR reads, was 605–642 GB/s, below the 687–698 of SNC4
    and Flat. It is not a clean test: Cache mode adds tag checks and fills (hit fraction 0.90–0.93), and the runs are six
    to eight weeks older. Added on 2026-12-21, after the independent review, from `measurements.csv` (m).
- **Withdrawn during the analysis.** An earlier split that attributed the per-cycle factor to the mode did not hold: the
  two sockets of hbm13, in one mode, differ by 5–11% per uncore cycle. No mode share is claimed.
- **Latency.** Idle local latency on hbm13 is about 12 ns lower than Quadrant's on hbm14 (HBM 127 against 139.5, DDR 104
  against 116), and cross-tile is close to Quadrant's averages. The Quadrant values are single launches. A shorter mesh
  path is a candidate (e), not a finding (P6a inconclusive).
- **Cross-socket HBM.** One domain's 14 cores read the other socket at 40 GB/s against Quadrant's 112 (0.36 ×, a
  one-launch reference; hbm13 itself read 106–112 in Quadrant and Cache mode, in five October smoke checks); the engine study's 34–40 GB/s agrees with the SNC4 value. Loaded remote latency is 594 ns,
  which at 40.5 GB/s over 13 readers means about 29 lines in flight per core (d), against about 41 locally (the q6
  neighbours, 212.4 GB/s over 13 cores at 161 ns); the remote read is mostly latency-bound, with at most a moderate request limit. Candidate (e): one remote stack against a hashed remote socket, or UPI routing per SNC domain.

## Most and least certain

Most certain:
1. **Locality decides the rate, and the cross-tile pairs that SLIT shows as equal are not** (sections 1, 2). It is
   within one node, repeated, with residency checked in every record, and bandwidth and latency agree on the order.
2. **Per-domain first touch reaches the full socket, and a single node or page interleave does not; a capacity spill
   goes to the neighbour's HBM, not DDR** (section 2). The page placement is read from the records, not assumed.
3. **The socket is power-bound, and no reduced core count or hybrid split beats 14 HBM cores per domain under the clip**
   by 5% (sections 3, 6). Three blocks (q3a/q3b, ghybrid, gfill) agree; the striped 42 + 14 split comes closest (1.04 ×).

Least certain:
1. **That SNC4 itself raises the clipped socket read by 16–23%** (section 9). It is not separable from the node; the
   observations are consistent with a mode effect but none decides it, and the per-cycle argument had to be withdrawn.
2. **The mechanism of the hybrid interference** (section 6). The effect is measured and repeated; the queue-occupancy
   reading has no counter behind it.
3. **What the four DDR CPU groups of a domain share** (section 5). The groups and their effect are measured and
   repeat in three domains (`gddr`, `gsweep`). The cause is not measured: the records do not hold the CPUs' mesh
   positions.

## Quadrant runs needed

188 distinct SNC4 cases have no same-protocol Quadrant counterpart, and 46 more have only a one-launch reference
(`comparison.csv`). 53 of the 188 are the `gddr` and `gsweep` blocks of 2026-12-14 (8 and 45 cases, anchors
included) and 11 the `gfill` block, whose Quadrant counterparts are in `q12.csv` instead; 25 are cross-tile roles, which have no Quadrant analogue. For 79 the run needed is in
`analysis/two_modes/quadrant_reference.csv` (column `needed_quadrant_run`); the 45 gap-block cases and the 53 `gddr` and `gsweep` cases
are not listed there. By value, most valuable first:

1. **hbm13 back in Quadrant, anchor + Q3 at 56 cores + Q5 + Q6 idle.** This is the only run that removes the node
   confound behind every cross-mode GB/s and latency difference (section 9). It needs the node reconfigured (BIOS),
   so it is Lucian's call. About 1 h.
2. **Q3 core-count ladder on Quadrant** (39 cases): the same CPU sets as SNC4's k = 4…12 × 1–4 domains and the packed
   16/24/40 layouts, on the socket's HBM node. This rates P3a and the "no reduced k beats 14" claim in both modes.
3. **Counters on both sides for Q4 cross-socket and the Q5 Triad.** The Quadrant cross-socket read (112 GB/s) and
   two-socket Triad (`flat-thesis-20261011T183750Z`) have no uncore counters, so their gaps (0.36 × and 1.29 ×) cannot
   be decomposed.
4. **Q6 loaded latency and Q7 data pattern with the SNC4 neighbour sets** (14 cases), for P6c and P7 in both modes.
5. **Q9/Q9b hybrid and Q10 placement analogues** (15 cases): an HBM + DDR split per socket and the one-process
   policies on Quadrant's single HBM node per socket. They would show whether the hybrid interference (section 6) is
   an SNC4 effect or a property of the shared request path.
6. **Q11 spill** has no direct analogue (Quadrant's HBM node is 64 GiB). A 70 GiB `--preferred` on one socket would
   show where Quadrant spills.

The SNC4 DDR diagnostic and sweep listed here before have run (`gddr`, job 6113713; `gsweep`, job 6113718;
2026-12-14). When the Quadrant node is available again: the same 4-reader sets (0–3, 1–4, 2–5, CPUs 0, 4, 8, 12) on
its DDR node, about 5 min, would show whether the CPU groups depend on the mode. On SNC4, counters per CHA or mesh
stop, if they can be read, would test what the groups share.
