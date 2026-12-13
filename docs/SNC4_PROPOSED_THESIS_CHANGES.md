# Proposed thesis changes after the SNC4 campaign

Proposals only. `FINAL_RESEARCH_SUMMARY.md`, `SCIENTIFIC_CLAIMS.md` and `THESIS_FIGURES_AND_TABLES.md` are not edited
here; Lucian decides what goes in. Each proposal names the passage, the change and the evidence. Labels: measured
(m), derived (d), estimated (e). SNC4 campaigns are `snc4-twomodes_<block>-20261213T…Z` on cresco8-hbm13, listed in
`configs/two_modes.json`; the evaluation is `docs/TWO_MODES.md` §5 and the findings are `docs/SNC4_FINDINGS.md`.

Every Quadrant number in the thesis comes from cresco8-hbm14 and every SNC4 number from cresco8-hbm13. A cross-mode
difference is never stated as a mode effect: it is "SNC4 higher (× r), can't separate mode from node", with the
evidence that points to the mode given separately (`TWO_MODES.md` §5.1, `SNC4_FINDINGS.md` §9).

## 1. State the clustering mode in the scope (summary, claims row 1)

- **Passage.** Summary, first paragraph ("The measured hosts have two 56-core Sapphire Rapids sockets …"); claims
  matrix, first row ("Does the platform expose local tiers …").
- **Change.** Add that every Flat measurement uses Quadrant clustering (4 NUMA nodes) on hbm14, and that one node
  (hbm13) was later reconfigured to SNC4 (16 NUMA nodes) for a separate comparison. Today the clustering mode is
  implicit, and the Flat numbers read as properties of the processor rather than of Flat + Quadrant.
- **Evidence.** `analysis/two_modes/quadrant_node_states.csv` (every cited Flat campaign on hbm14, 4 NUMA nodes); the
  SNC4 topology records (16 nodes, SLIT 10/12/21 DDR, 13/14/23 HBM).

## 2. Socket bandwidth depends on the clustering mode (summary "Steady bandwidth", claims row 2)

- **Change.** After the HBM 56-core rate, add one sentence. Under SNC4, with one process per domain bound to its own
  HBM node, socket 0 reads 691–705 GB/s (m) at the same locked PL1 350 W and with the PCU clipping 100%, against 571
  GB/s (m) on Quadrant hbm14 (`flat-bandwidth-search-20261101T112108Z`).
- **How to state it.** 1.21× on socket 0 and 1.16× on socket 1, socket-matched (d), beyond Quadrant's 9.7%
  campaign spread. Formally it cannot be separated from the node (different chips). The evidence points to the mode (e):
  - unclipped domains read alike on both nodes (within 1–3%);
  - the sockets of one node differ by ≤ 3% in clipped GB/s;
  - both hbm13 sockets move 1.04–1.17× more controller bytes per uncore cycle than either hbm14 socket;
  - TinyLlama.c decode on hbm13 itself is 1.175× faster with SNC4 domain ranks.

  Do not state a mode share. The per-GHz factor also varies by 6–11% between the two sockets of hbm13.
- **Unclipped.** One domain alone reads like Quadrant's 14 cores: 222 against 225 GB/s (m), with a per-GHz factor of
  1.01 (d).
- **Why it matters.** It narrows "the HBM plateau is set by power" to "the plateau is set by power **and** by how far
  each line travels on the mesh". Quadrant's hash sends most lines to another tile.

## 3. The "defensible mechanism" paragraph can name the mesh

- **Passage.** Summary, "Defensible mechanism" ("… They leave the relative roles of mesh links, controller queues
  and component-level power unresolved").
- **Change.** Keep the power-limit statement and add the SNC4 control, worded as consistent with, not proof of. At
  equal package power (363 W), SNC4 on hbm13 moves 1.04–1.17× (read, per socket) and about 1.27× (Triad, socket 0)
  more controller bytes per uncore cycle than Quadrant on hbm14 (d). That is consistent with mesh distance being part
  of the cost per byte under clipping, but the two nodes' chips differ (hbm13's own sockets differ by 6–11% per
  cycle), so the mesh role is suggested, not isolated.
- **Evidence.** `data/processed/two_modes/decomposition.csv`.

## 4. Reguly's SNC4 figure is now reproduced (summary, literature paragraph)

- **Passage.** "Reguly reported 1,446 GB/s … The comparison helps establish configuration sensitivity. It mixes
  benchmark, memory mode, clustering and thread policy."
- **Change.** Add: on this machine, Flat + SNC4 with one process per domain reaches 1,460 GB/s (m) for the two-socket
  Triad (8 domains × 14 cores, random data, useful bytes, `snc4-twomodes_q2q5-20261213T183458Z`), within 1% of
  Reguly's 1,446 GB/s. The closest Quadrant counterpart is 1,130 GB/s (m, `flat-thesis-20261011T183750Z`, two-socket Triad). Clustering mode accounts for most of the
  difference that the current text attributes to a mix of causes. Benchmark (BabelStream against the native kernel)
  and memory mode (HBM-only against Flat) still differ, so state it as "consistent with", not "explains".

## 5. Latency: SNC4 removes the average mesh hop (claims row "Does HBM lower dependent-load latency?")

- **Change.** Add the SNC4 idle latencies (m):
  - local HBM 127 ns and local DDR 104 ns, about 12 ns below Quadrant's 139.5 and 116.1;
  - cross-tile HBM 139 ns and DDR 114 ns, equal to Quadrant's averages;
  - cross-socket HBM 248 ns and DDR 221 ns.
- **What does not change.** The thesis claim that HBM is slower than DDR at idle and faster under load holds in both
  modes. Under SNC4 with 13 streaming neighbours: HBM 161 ns, DDR 410 ns (m).

## 6. Remote and locality (claims rows "independent sockets" and "remote HBM penalty")

- **Change.** Add as SNC4 controls:
  - cross-socket HBM read with one domain's 14 cores: 40.4 GB/s (m) against Quadrant's 112 GB/s on the same CPUs;
  - cross-tile: 0.53–0.65× local (m), in three classes that SLIT (14 for every pair) does not show: row neighbour
    140–143 GB/s, column neighbour 126, diagonal 121; with all four domains crossing at once 0.38–0.47×;
  - page interleave over the socket's 4 HBM nodes: 0.54–0.62× local at 56 cores (m), with THP off 13% faster than
    THP on.
- **Label.** The cross-socket gap stays "cannot separate mode from node" (no counters on both sides). One remote HBM
  stack against a hashed remote socket is the candidate mechanism (e).
- **Two sockets.** Under SNC4 the two-socket read is 1.98–2.0× one socket (m), as in Quadrant (0.984–1.017× the sum).

## 7. Energy per byte (claims row "Does higher local bandwidth reduce energy per streamed byte?")

- **Change.** Add: at 56 cores the SNC4 read costs 526 pJ per useful byte (d, socket-0 package), against the
  thesis's 679 for Quadrant. The package power is the same, so the energy follows the bandwidth.
- **Label.** Node caveat as in proposal 2.

## 8. Data pattern (summary "Steady bandwidth", E6 sentence)

- **Change.** Add that the E6 pattern effect also appears under SNC4, but smaller. Constants or zeros raise the
  clipped 56-core read by about 5% (m; uncore +0.1 GHz) against E6's 9%. There is no effect on an unclipped domain.

## 9. New observations with no thesis counterpart (proposed as a short SNC4 section or an appendix)

- **One-domain DDR read step:** 19.4 / 37.4 / 39.8 / 39.8 / 52.4 / 64.6 / 68.2 GB/s for 1–7 cores (m), the same with
  4 KiB pages. Four cores barely beat two; the mechanism is not identified.
- **Hybrid interference:** DDR readers that saturate their domain's 2 channels slow the HBM readers of the same
  domain to 0.41–0.85× (m). Neither power nor placement explains it; the mechanism is estimated.
- **Hybrid split:** on one unclipped domain 12 HBM + 2 DDR cores read 1.07× HBM-only (m); under the socket clip no
  split beats HBM-only (h = 13 0.997×). This refines the thesis's hybrid result to "helps only when not power-bound".
- **Who places pages (Q10):** one process with `--membind` over the 4 HBM nodes and per-thread first touch equals 4
  bound processes (692 against 691 GB/s, m); one HBM node gives 123, page interleave 381–433, DDR without policy 267.
- **Capacity spill (Q11):** `--preferred` to a 16 GiB HBM node spills to the next tile's HBM, not DDR (page counts in
  the records), at no cost up to 28 GiB for 14 cores (1.04–1.05× local).
- Full list in `docs/SNC4_FINDINGS.md`.

## 10. Figures and tables

- **F1:** add the SNC4 one-domain and 4-domain points as a second marker set, labelled hbm13.
- **F4:** add a third panel with the SNC4 locality matrix (own, cross-tile, cross-socket, interleave).
- **New figure (optional):** the socket-matched split of the clipped ratios into clock × bytes per uncore cycle ×
  accounting, as a description with no attribution (`figures/08_two_modes/node_confound_factors.svg`).
- **T1:** add an SNC4 column for the idle and loaded latencies and the 56-core read and Triad.
