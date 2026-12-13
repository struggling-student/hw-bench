# SNC4 findings (cresco8-hbm13, 2026-12-13)

What the SNC4 campaign found, ordered from most to least certain. Labels: measured (m), derived (d), estimated (e).
The data are 11 result blocks and 3 smoke blocks:
- 594 of 594 launches accepted;
- 14 exclusive jobs, 3.24 node-hours;
- every block opens with the drift anchor (56-core HBM read on socket 0), which stayed at 691–705 GB/s all day,
  within ±1.1% of its median.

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
| page interleave over the socket's 4 HBM nodes | 191 (THP on) / 218 (THP off) | 0.86 / 0.98 | — |
| own DDR node | 67 | 0.30 | 104 |

- SLIT gives every cross-tile pair distance 14. The bandwidth and latency show three classes, as on a 2 × 2 tile grid
  (rows, columns, diagonals). `numactl -H` cannot tell a scheduler which neighbour is cheap.
- With all four domains crossing tiles at once, the socket reads 268 GB/s (offset 1) or 326 GB/s (offset 2), that is
  0.38–0.47 × local. Crossing costs more under load than one domain alone suggests (G4 failed: predicted 0.55–0.80).

## 2. The SNC4 placement recipe works, and its alternatives are named and measured (within SNC4)

| one socket, 56 cores | GB/s (m) | × anchor (d) |
| --- | --- | --- |
| 4 processes, each bound to its domain's HBM node (the anchor) | 691–705 | 1.00 |
| 1 process, first touch over the 4 HBM nodes (`--membind 8-11`) | 692 | 1.00 |
| … the same with 48 GiB (12 GiB per node) | 691 | 1.00 |
| 1 process bound to one HBM node | 123 | 0.18 |
| 1 process, page interleave over the 4 HBM nodes | 381 (THP on) / 433 (THP off) | 0.55 / 0.62 |
| 1 process on DDR, no policy | 267 | 0.38 |
| one process over both sockets' 8 HBM nodes, first touch | 1,368 | 1.98 × one socket |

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

## 3. The socket is power-bound from about 28 streaming cores (within SNC4)

- Socket 0 sits at 360–365 W (m) from about 28 streaming cores on, with PCU power clipping at 96–100% from 3 domains
  on. The uncore falls from 2.5 GHz to 1.53–1.74 GHz and the busy core clock from 2.6 to 1.4 GHz at 56 cores.
  - The package reads about 12 W above PL1 = 350 W in every clipped launch; the Quadrant node reads the same, so it is
    a property of the measurement.
- **No reduced core count beats 14 per domain.** 4 domains × k = 4…14 read 296 / 421 / 518 / 574 / 637 / 691 GB/s.
  Spread layouts beat packed at 16 (+14%) and 32 cores (+6%) and equal them from 40.
- **The lowest energy per byte is at the highest rate:** 526 pJ per useful byte (d, socket-0 package) at 56 cores. A
  pinned package power turns pJ/B into the inverse of GB/s.
- **Adding domains slows each one:** 222 → 216 → 195 → 173 GB/s per domain for 1–4 domains (0.78 × at 4).
- **Triad:** 724 GB/s at 56 cores, above the read (697), with ctrl/useful 0.995. The same kernel and byte model show
  Triad ≥ read in the Quadrant campaigns that ran both (0.996–1.033).

## 4. Two sockets add up (within SNC4)

- Both sockets together read 1,381 GB/s = 1.007 × the two sockets alone (d); Triad 1,460 GB/s (m).
- That Triad is within 1% of Reguly's two-socket SNC4 BabelStream Triad, 1,446 GB/s. Benchmark and memory mode still
  differ, so read it as consistency, not identity.
- Socket 1's four domains read 220–227 GB/s, like socket 0's 218–228 (G1 held).

## 5. DDR per domain is 2 channels, with a step at 2–4 cores (within SNC4)

- One domain's DDR saturates at 67–68 GB/s (m) from 7 cores, 0.32 × Quadrant's 8-channel socket. Four domains give
  267 GB/s, the socket's DDR.
- **The read rises in a step.** k = 1 / 2 / 3 / 4 / 5 / 6 / 7 cores read 19.4 / 37.4 / 39.8 / 39.8 / 52.4 / 64.6 /
  68.2 GB/s, 3 launches each, spread under 1%.
  - Four cores barely beat two. From k = 4 each added core gives about 12.4 GB/s.
  - Page size changes nothing (THP off 39.6).
  - Pages, CPUs, busy cycles and controller bytes are all as expected, so it is the hardware, not the harness.
  - Little's law (e) puts the effective latency near 115 ns up to k = 2 and near 220 ns from k = 4 on: a jump, not a
    queueing curve.
  - **Mechanism not identified.** Prefetch throttling and controller page policy are candidates (e).
  - G16 partly held: the predicted step and ranges hold, but the per-core increment is 12.4 against "about 10".
- **DDR latency quadruples under load.** Idle 104 ns, 214 ns with 4 streaming neighbours, 410 ns with 13. HBM goes
  127 → 138 → 161 ns.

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
  clip, no split beats HBM-only: h = 13 0.997 ×, h = 12 0.96 ×, h = 10 0.76 ×, h = 7 0.75 × (G15 held).

## 7. Data pattern matters only when the package clips (within SNC4)

- Constant or zero data against random: +5–6% at 56 cores (uncore 1.80 against 1.70 GHz), +3% at 4 × 8 cores, none
  on one unclipped domain (m).
- Same direction as Quadrant's E6 (+9%), smaller. P7 failed: its statement covered every Q7 cell, and only the
  clipped one moved.

## 8. Uncore boxes follow the domain (within SNC4)

- One domain's HBM traffic lands 99.9% on its own tile's 8 HBM boxes (smoke, q7q8).
- Domains read 218–228 GB/s HBM and 67.2 GB/s DDR each (Q8: a 4% spread over the four HBM domains, none over DDR).
- One-domain page interleave shows ctrl/useful 0.964–0.971: about 3.5% of the useful bytes never reach a controller.
  - Every domain's local read is at 0.997–1.000, so no counter box is missing.
  - Candidate (e): LLC hits in the slices of the three idle tiles, where those lines are homed.

## 9. SNC4 against Quadrant (different nodes: hbm13 against hbm14)

- **Unclipped, they match.** One domain's 14 cores read 222 GB/s against Quadrant's 225 on 14 cores (0.99 ×; P1a
  held). Socket 1's domains, 220–227. The chips behave alike when power does not bind.
- **Clipped, SNC4 is higher.**
  - Per socket, socket-matched: 1.21 × on socket 0 (697 against 571 GB/s) and 1.16 × on socket 1 (679 against 587).
  - Two sockets 1.19 × (1,381 against 1,163); Triad 1.31 × at 56 cores (725 against 553).
  - All beyond Quadrant's 9.7% cross-campaign spread. P2a failed: SNC4 691 against its frozen 545–615.
- **The cause cannot be separated from the node.** Evidence that it is the mode (e):
  - (a) the unclipped match above;
  - (b) clipped GB/s differs between the two sockets of either node by ≤ 3%, far below a 16–21% gain;
  - (c) both hbm13 sockets move 1.04–1.17 × more controller bytes per uncore cycle than either hbm14 socket;
  - (d) TinyLlama.c decode on hbm13 itself is 1.175 × faster with SNC4 domain ranks than with Quadrant.
- **Withdrawn during the analysis.** An earlier split that attributed the per-cycle factor to the mode did not hold: the
  two sockets of hbm13, in one mode, differ by 6–11% per uncore cycle. No mode share is claimed.
- **Latency.** Idle local latency is about 12 ns lower than Quadrant's (HBM 127 against 139.5, DDR 104 against 116),
  and cross-tile equals Quadrant's averages. This fits the mesh path: Quadrant hashes most lines to another tile.
  Node confound as above (P6a inconclusive).
- **Cross-socket HBM.** One domain's 14 cores read the other socket at 40 GB/s against Quadrant's 112 (0.36 ×), and the
  engine study's 34–40 GB/s agrees. Candidate (e): one remote stack against a hashed remote socket, or UPI routing per
  SNC domain.

## Most and least certain

Most certain:
1. **Locality decides the rate, with three cross-tile classes that SLIT hides** (sections 1, 2). It is within one
   node, repeated, with residency checked in every record, and bandwidth and latency agree on the order.
2. **Per-domain first touch reaches the full socket, and a single node or page interleave does not; a capacity spill
   goes to the neighbour's HBM, not DDR** (section 2). The page placement is read from the records, not assumed.
3. **The socket is power-bound, and no reduced core count or hybrid split beats 14 HBM cores per domain under the clip**
   (sections 3, 6). Two independent blocks (q3a/q3b and ghybrid) agree.

Least certain:
1. **That SNC4 itself raises the clipped socket read by 16–21%** (section 9). It is formally not separable from the
   node. The evidence is consistent but indirect, and the per-cycle argument had to be withdrawn.
2. **The mechanism of the hybrid interference** (section 6). The effect is measured and repeated; the queue-occupancy
   reading has no counter behind it.
3. **The mechanism of the DDR step at 2–4 cores** (section 5). The effect is measured; its cause is open.

## Quadrant runs needed

124 SNC4 cases have no same-protocol Quadrant counterpart (`comparison.csv`, verdict "no reference"; the run each one
needs is in `analysis/two_modes/quadrant_reference.csv`, column `needed_quadrant_run`). Eight of them, the cross-tile
roles, have none possible. By value, most valuable first:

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
