# Proposed thesis changes after the SNC4 campaign

Proposals only. `FINAL_RESEARCH_SUMMARY.md`, `SCIENTIFIC_CLAIMS.md` and `THESIS_FIGURES_AND_TABLES.md` are not edited
here; Lucian decides what goes in. Each proposal names the passage, the change and the evidence. Labels: measured
(m), derived (d), estimated (e). SNC4 campaigns are `snc4-twomodes_<block>-20261213T…Z` on cresco8-hbm13, listed in
`configs/two_modes.json`; the evaluation is `docs/TWO_MODES.md` §5 and the findings are `docs/SNC4_FINDINGS.md`.

Every Quadrant number in the thesis comes from cresco8-hbm14 and every SNC4 number from cresco8-hbm13. A cross-mode
difference is never stated as a mode effect: it is "SNC4 on hbm13 higher (× r); mode and node not separable", with
the observations consistent with a mode effect listed separately and labelled estimated (`SNC4_FINDINGS.md` §9).

## 1. State the clustering mode in the scope (summary, claims row 1)

- **Passage.** Summary, first paragraph ("The measured hosts have two 56-core Sapphire Rapids sockets …"); claims
  matrix, first row ("Does the platform expose local tiers …").
- **Change.** Add that every Flat measurement uses Quadrant clustering (4 NUMA nodes) on hbm14, and that one node
  (hbm13) was later reconfigured to SNC4 (16 NUMA nodes) for a separate comparison. Today the clustering mode is
  implicit, and the Flat numbers read as properties of the processor rather than of Flat + Quadrant.
- **Evidence.** `analysis/two_modes/quadrant_node_states.csv` (every cited Flat campaign on hbm14, 4 NUMA nodes); the
  SNC4 topology records (16 nodes, SLIT 10/12/21 DDR, 13/14/23 HBM).

## 2. Socket bandwidth under SNC4 on hbm13, mode and node not separable (summary "Steady bandwidth", claims row 2)

- **Change.** After the HBM 56-core rate, add one sentence. Under SNC4, with one process per domain bound to its own
  HBM node, socket 0 reads 691–702 GB/s (m, block medians) at the same locked PL1 350 W and with the PCU clipping 100%, against 571
  GB/s (m) on Quadrant hbm14 (`flat-bandwidth-search-20261101T112108Z`).
- **How to state it.** 1.20–1.23× on socket 0 and 1.16–1.18× on socket 1, socket-matched (d), beyond Quadrant's
  9.7% campaign spread. It cannot be separated from the node (different machines). Consistent with a mode effect, none
  decisive (e):
  - the sockets of one node differ by ≤ 3.4% in clipped GB/s (this bounds chip variation within a node, not cooling or
    firmware differences between nodes);
  - both hbm13 sockets move 1.04–1.17× more controller bytes per uncore cycle than either hbm14 socket;
  - TinyLlama.c decode on hbm13 itself is 1.175× faster with SNC4 domain ranks;
  - hbm13 itself, in Quadrant and Cache mode in October, read 527–561 GB/s on socket 0, like hbm14 in Quadrant and Flat (534–555). Cache
    mode is a different memory mode, so this suggests that the nodes are alike and does not isolate the mode.

  Do not state a mode share. The per-GHz factor also varies by 5–11% between the two sockets of hbm13.
- **Unclipped.** One domain alone reads about like Quadrant's 14 cores: 222 against 225 GB/s (m). That compares one
  local stack with a hash over four, so it does not show the chips are alike.
- **Why it matters.** The thesis treats the HBM plateau as set by power. On hbm13 the same power limit gives a higher
  plateau under SNC4. A candidate (e), not a finding: the share of each line's path that crosses tiles under
  Quadrant's hash. It cannot be separated from the node here.

## 3. The "defensible mechanism" paragraph can name the mesh

- **Passage.** Summary, "Defensible mechanism" ("… They leave the relative roles of mesh links, controller queues
  and component-level power unresolved").
- **Change.** Keep the power-limit statement and add the SNC4 control, worded as consistent with, not proof of. At
  similar package power (361–363 W, Slurm campaigns on both nodes), the SNC4 read on hbm13 moves 1.04–1.17× (per
  socket) more controller bytes per uncore cycle than the Quadrant read on hbm14 (d). (The Triad's 1.27× rests on a
  one-launch SSH reference and is not used.) That is consistent with mesh distance being part
  of the cost per byte under clipping, but the two nodes' chips differ (hbm13's own sockets differ by 5–11% per
  cycle, and the quantity moves about 3.5% with die temperature within one case), so the mesh role is suggested, not
  isolated.
- **Evidence.** `data/processed/two_modes/decomposition.csv`.

## 4. Reguly's SNC4 figure is now matched on this machine (summary, literature paragraph)

- **Passage.** "Reguly reported 1,446 GB/s … The comparison helps establish configuration sensitivity. It mixes
  benchmark, memory mode, clustering and thread policy."
- **Change.** Add: on hbm13, Flat + SNC4 with one process per domain reaches 1,461 GB/s (m) for the two-socket Triad
  (8 domains × 14 cores, random data, useful bytes, `snc4-twomodes_q2q5-20261213T183458Z`), 1.0% above Reguly's
  1,446 GB/s. The three Quadrant thesis campaigns on hbm14 give 1,130–1,173 GB/s (m, `flat-thesis-20261011T180753Z`,
  `…182357Z`, `…183750Z`). Clustering is one of the configuration differences the current text lists; it cannot be
  separated here from the node, and benchmark (BabelStream against the native kernel) and memory mode (HBM-only
  against Flat) still differ. State it as "consistent with", not "explains".

## 5. Latency under SNC4 (claims row "Does HBM lower dependent-load latency?")

- **Change.** Add the SNC4 idle latencies (m):
  - local HBM 127 ns and local DDR 104 ns, about 12 ns below Quadrant's 139.5 and 116.1 on hbm14 (single-launch
    references; mode and node not separable; a shorter mesh path is a candidate, e);
  - cross-tile HBM 139 ns and DDR 114 ns, equal to Quadrant's averages;
  - cross-socket HBM 248 ns and DDR 221 ns.
- **What does not change.** The thesis claim that HBM is slower than DDR at idle and faster under load holds in both
  modes. Under SNC4 with 13 streaming neighbours: HBM 161 ns, DDR 410 ns (m). With 55, the Quadrant protocol: HBM 180 ns
  (5 launches) and DDR 407 ns, against 209 and 373 on hbm14 (m, `gfill`).

## 6. Remote and locality (claims rows "independent sockets" and "remote HBM penalty")

- **Change.** Add as SNC4 controls:
  - cross-socket HBM read with one domain's 14 cores: 40.4 GB/s (m) against Quadrant's 112 GB/s on the same CPUs. This
    is one remote HBM node: 16 cores over the four domains read 123 GB/s (m, `gfill`);
  - cross-socket read with all 56 cores: HBM 116 GB/s and DDR 123 (m), against Quadrant's 46.5 (50–60 in the November
    search) and 123. The Quadrant drop beyond 28 threads does not appear on hbm13;
  - cross-tile: 0.53–0.65× local (m), in classes that SLIT (14 for every pair) does not show: row neighbour
    140–143 GB/s, column neighbour 126, diagonal 121 (two classes under the 5% rule; idle DDR latency separates
    three); with all four domains crossing at once 0.38–0.47×;
  - page interleave over the socket's 4 HBM nodes: 0.55–0.62× local at 56 cores (m), with THP off 13% faster than
    THP on; over both sockets' 8 nodes with 112 threads 226 GB/s (THP off 254), against 254 in Quadrant.
- **Label.** The cross-socket gap stays "cannot separate mode from node" (no counters on both sides). One remote HBM
  stack against a hashed remote socket is the candidate mechanism (e).
- **Two sockets.** Under SNC4 the two-socket read is 1.98–2.0× one socket (m), as in Quadrant (0.984–1.017× the sum).

## 7. Energy per byte (claims row "Does higher local bandwidth reduce energy per streamed byte?")

- **Change.** Add, in the thesis's own scope (RAPL package + DRAM, per controller byte, computing socket): the SNC4
  56-core read on hbm13 costs 560–563 pJ/B (d) against the thesis's 679 for Quadrant. In package per useful byte it is
  526 against 634 for the Quadrant anchor on hbm14 (362 W / 571 GB/s). The package power is the same in both, so the
  energy follows the bandwidth.
- **Label.** Node caveat as in proposal 2; never mix the two scopes.

## 8. Data pattern (summary "Steady bandwidth", E6 sentence)

- **Change.** Add that the E6 pattern effect also appears under SNC4, but smaller. Constants or zeros raise the
  clipped 56-core read by about 5% (m; uncore +0.1 GHz) against E6's 9%. There is no effect on an unclipped domain.

## 9. New observations with no thesis counterpart (proposed as a short SNC4 section or an appendix)

- **One-domain DDR read with few readers depends on 4 CPU groups:** reportable as a measured observation, with no
  mechanism. On SNC4 (hbm13, three domains checked) a domain's 14 CPUs fall into groups {0–3}, {4–6}, {7–9},
  {10–13} (derived from `gsweep`, then checked on sets not used to find them). Three or four DDR readers in one group
  read 39.7 GB/s; spread over the groups, four read 64.0–64.2 (1.62×). One reader reads 19.0–19.8 on every CPU, and
  HBM readers do not show it. So the 1–7-core DDR curve (19.4 / 37.4 / 39.8 / 39.8 / 52.4 / 64.6 / 68.2 GB/s on CPUs
  0 … k − 1) is the curve of one placement. Proposed wording: "on SNC4, DDR reads with 3–8 cores per domain depend on
  which cores read: 4 cores read 39.7 GB/s packed in one CPU group and 64 GB/s spread over four; the shared resource
  was not identified". The Quadrant side is not measured (hbm14 unavailable).
- **Hybrid interference:** DDR readers that saturate their domain's 2 channels slow the HBM readers of the same
  domain to 0.41–0.85× (m). Neither power nor placement explains it; the mechanism is estimated.
- **Hybrid split:** on one unclipped domain 12 HBM + 2 DDR cores read 1.07× HBM-only (m); under the socket clip no
  split beats HBM-only by 5% (h = 13 0.997×). The 42 + 14 split on the thesis's own striped CPUs reads 721 GB/s against 694
  (1.04×; Quadrant 587 against 571, 1.03×), and 1,453 on both sockets (Quadrant 1,187); with the DDR readers on each
  domain's last CPUs it falls to 538 (m, `gfill`). This refines the thesis's hybrid result to "helps only when not power-bound".
- **Who places pages (Q10):** one process with `--membind` over the 4 HBM nodes and per-thread first touch equals 4
  bound processes (692 against 691 GB/s, m); one HBM node gives 123, page interleave 381–432, DDR without policy 267.
- **Capacity spill (Q11):** `--preferred` to a 16 GiB HBM node spills to the next tile's HBM, not DDR (page counts in
  the records), at no cost up to 28 GiB for 14 cores (1.04–1.05× local).
- Full list in `docs/SNC4_FINDINGS.md`.

## 10. Figures and tables

- **F1:** add the SNC4 one-domain and 4-domain points as a second marker set, labelled hbm13.
- **F4:** add a third panel with the SNC4 locality matrix (own, cross-tile, cross-socket, interleave).
- **New figure (optional):** the socket-matched split of the clipped ratios into clock × bytes per uncore cycle ×
  accounting, as a description with no attribution (`figures/08_two_modes/node_confound_factors.svg`).
- **T1:** add an SNC4 column for the idle and loaded latencies and the 56-core read and Triad.
