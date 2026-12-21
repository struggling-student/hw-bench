# SNC4 campaign log (node 13, Flat + SNC4)

Running record of the SNC4 side of the two-mode campaign (`docs/TWO_MODES.md`): every decision with its reason, job
and campaign ids, deviations from `TWO_MODES.md`, bugs found and fixed, reruns and why. Times are CET unless marked
UTC. Branch `feat/snc4-campaign` from `develop` 6c46d3c.

## Phase 0: orientation and plan (2026-12-13)

### State found

- SSH master up. `cresco8-hbm13` (the SNC4 node) idle, 112 CPUs, `ThreadsPerCore=1`, rebooted 2026-12-13 15:38 after
  the site patch that drained the HBM nodes on 12 Dec. Kernel string unchanged (5.14.0-427.13.1.el9_4).
- The gate job of the TinyLlama.c study on hbm13 (6085853) ran 15:40–16:03 today and has left the queue, so blocks are
  submitted with `HW_BENCH_SNC4_GATE_CLEARED=1` and no dependency.
- `HW_BENCH_QUADRANT_NODE` is set (hbm14) only because the submit script requires a different node; no Quadrant block
  is ever submitted in this campaign.
- No earlier hw-bench SNC4 data exist. `configs/two_modes.json` lists no campaign in either mode.
- Earlier node-13 facts (TinyLlama.c study, 9 Dec, outside this repository; to be re-read by the smoke block after
  today's reboot): Flat/SNC4, DDR nodes 0–7 with 14 CPUs each, HBM nodes 8–15 of exactly 16 GiB, SMT off, SLIT own
  DDR 10 / other tile 12 / other socket 21, own HBM 13 / other-tile HBM 14 / other-socket HBM 23; microcode
  0x2c0003e0, BIOS USE134F-7.10; **`acpi-cpufreq` + `schedutil`** (the Quadrant node has had no cpufreq driver since
  its December reconfiguration, and had `acpi-cpufreq` + `schedutil` in October); THP `always`; NUMA balancing off.
- hbm13 itself was a Quadrant node until its 4 Dec reboot, in Cache mode: it ran the counted hw-bench Cache campaigns of
  20 and 31 October. No Flat Quadrant data exist from it. Every Quadrant reference in this campaign is Flat and therefore
  comes from the Quadrant node hbm14 (October to 9 December). *Corrected on 2026-12-21: this entry said that no hw-bench
  data exist from hbm13's Quadrant period. What those campaigns show is in SNC4_FINDINGS §9.*

### Plan

| # | Block | Launches | Estimate (dry run) | Purpose |
| --- | --- | --- | --- | --- |
| 0 | `smoke` | 6 | 5.2 min | mode check, node state, one launch per mechanism; gate: all accepted, launch times within 25% of the estimate |
| 1 | `q3a` | 90 | 35.0 min | Q3 read: power operating point |
| 2 | `q3b` | 99 | 38.2 min | Q3 Triad, packed layouts, DDR controls |
| 3 | `q1` | 102 | 39.7 min | Q1 ceilings |
| 4 | `q2q5` | 15 | 8.3 min | Q2 domains in a socket, Q5 two sockets |
| 5 | `q4` | 21 | 10.4 min | Q4 locality, interleave, THP |
| 6 | `q6` | 57 | 25.8 min | Q6 latency idle and loaded |
| 7 | `q7q8` | 45 | 19.4 min | Q7 data pattern, Q8 box mapping |
| 8 | `q9` | 12 | 7.3 min | Q9 hybrid splits (run, not optional for this report) |
| 9+ | gap blocks | ≤ 45 min each | — | decided after block 8 (phase 4) |

Expected node time: about 3.2 h of estimated launches and set-up for blocks 0–8, plus up to 10 min idle wait per job
and the queue; gap blocks perhaps 2–3 h more. Blocks run strictly one at a time, each after the previous one is
fetched, scrubbed, QA'd and committed.

### Suspected problems before any data

1. **First real run of the group runner.** `hwbench.groups.run_group` and the shared-window / chase / `--init` /
   `--thp` paths of `hardware.cpp` have only run against fixtures and synthetic records. The smoke block is the test.
2. **Cross-tile means index + 1 only.** `roles.memory_nodes(..., "tile_*")` picks the next domain. The 9 Dec engine
   data on hbm13 gave cross-tile HBM from domain 0 at 0.77 / 0.64 / 0.60 of local for tiles 1 / 2 / 3 (derived),
   while SLIT says 14 for all three. Q4 and Q6 measure only the nearest one, so the cross-tile penalty may be
   understated. Gap-block candidate.
3. **pJ per byte scope.** `groups.summarize_group` computes `pj_per_useful_byte` from both packages' power, while
   prediction P3c is stated for socket package energy. The analysis must use the scope the prediction names.
4. **Node-state confound.** hbm13 ran `acpi-cpufreq`/`schedutil` on 9 Dec; hbm14 has had no cpufreq driver since
   its December reconfiguration (idle package 167–171 W against 134–136 W in October). Which state each Quadrant
   reference was measured in decides whether a mode difference can be separated from a node difference.
5. **Block names are hard-coded** in `submit_two_modes.sh`, `two_modes_campaign.sh`, `fetch_two_modes.sh` and
   `two_modes.BLOCK_ORDER`. Every gap block must be added in all four, with tests.
6. **Q9 splits cores, it does not saturate both tiers.** h cores on local HBM and 14 − h on local DDR, each core with
   the same working-set share. It cannot say whether HBM + DDR read together beats HBM alone when both are driven
   hard. Gap-block candidate.
7. **Decision rule override.** `TWO_MODES.md` §4 says the next block waits until Lucian has read a stop reason. For
   this campaign Lucian delegated that decision: a stop is analysed, decided and logged here, and the campaign
   continues (deviation D1).

### Deviations from `TWO_MODES.md`

| Id | Deviation | Reason |
| --- | --- | --- |
| D1 | Blocks run on SNC4 only; no same-week Quadrant block. Stop reasons are judged by the campaign lead, not by Lucian, before the next block. | Only node 13 is available to this campaign; the brief of 2026-12-13 delegates the block-by-block decisions. |
| D2 | Smoke launch wall-time model recalibrated (`6c5eced`) after smoke 1; smoke rerun. | Smoke 1 launches took 26% less than estimated (safe side but outside ±25%); the model assumed 7.4 s of fixed overhead per launch, the node shows about 1.7 s. |
| D3 | Four gap blocks (`gsmoke`, `gtile`, `gplace`, `ghybrid`) added after block 8, with questions Q1b, Q4b, Q6b, Q9b, Q10, Q11 and predictions G1–G15 frozen in a dated §3.1 before any of them ran. §3 untouched. | Q1, Q4, Q6, Q9 as frozen leave the SNC4-specific questions (other tiles, other socket's domains, who places pages, capacity spill, hybrid split per domain) unanswered. |
| D4 | The slide template is the Sapienza Beamer theme from the thesis slides folder (copied into the report folder), not a file under `~/University/templates`; the deck builds with `tectonic`. | `~/University/templates` holds only cheat-sheet and notes templates; `latexmk`/`pdflatex` are not installed, the course decks build with `tectonic`. |
| D5 | Diagnostic Q1c (4 cases) added to `ghybrid` (`65a670a`), with G16 and G17 frozen in a dated §3.2 before it ran. | `q1` showed the one-domain DDR read flat from k = 2 to 4 and then rising; the cases between q1's k values and a 4 KiB-page case test whether it is a real step and whether page size causes it. |
| D6 | Diagnostic block `gddr` (Q1d, 7 cases and the anchor) added on 2026-12-14 at Lucian's request, with G18–G21 frozen in a dated §3.3 before it ran. Two cases repeat earlier ones on purpose as same-day controls (`control_of`, a new case field; the no-repeat test now allows exactly these two). | The independent review found the Q1c step contradicted by q6 (56.1 GB/s on CPUs 1–4 next to a chaser against 39.8 on CPUs 0–3); placement and the chaser were confounded. The block separates them. |
| D7 | Sweep block `gsweep` (Q1e, 44 cases and the anchor, 135 launches) added on 2026-12-14 at Lucian's request, with G22–G25 frozen in a dated §3.4 before it ran. Strided CPU sets need a new `stride` field of a group. The Quadrant node (hbm14) is not available, so the sweep has no Quadrant side. | `gddr` showed the 4-reader DDR rate depends on the CPU set (1.43×); the sweep maps which sets are capped and whether other domains repeat the pattern. |
| D8 | `gfill` (Q12, 10 cases and the anchor, 33 launches) added on 2026-12-21 at Lucian's request and run over SSH on the drained node, not in a Slurm allocation; the launch method is recorded and the drain is checked before every launch. | Phase 11 |
| D9 | Three of the 33 launches of the first `gfill` run had disturbed windows of unknown cause (one rejected, not rerun), and the node had a newer kernel build than on 13–14 December. | Phase 11 |
| D10 | The whole `gfill` block was repeated once on 2026-12-21, after its first data were seen, with Lucian's approval; the pooling rule was committed before the repeat ran. The rejected launch was not rerun on its own. | One case had 2 accepted launches, 3 are needed to rate it. |

## Phase 1–2: preflight and smoke

- 2026-12-13 17:50 local preflight on `feat/snc4-campaign` (= develop 6c46d3c): `pytest -q` 497 passed; the dry
  run regenerates byte-identical to `docs/two_modes_dry_run.txt`; `submit_two_modes.sh --print snc4 smoke` pins
  hbm13, exclusive, `--time 00:31:00`, no dependency.
- 2026-12-13 17:54 submitted `smoke`: job **6097260**, campaign `snc4-twomodes_smoke-20261213T165447Z`. The
  block's start snapshot is the node-state readback (no separate probe allocation: the snapshot records topology,
  `numactl -H`, cpufreq, idle states and PL1/PL2 with the lock bit via the turbostat header, uncore limits, BMC,
  THP, toolchain and sudoers).

### Smoke 1 result (job 6097260, 17:55–17:57, `COMPLETED`)

Fetched with `fetch_two_modes.sh` (2 files scrubbed, check clean). QA: `scripts/two_modes_qa.py` (new; one report
per block, below in short).

**Node state read from hbm13 (measured, `system/node_state_start`, identical at the end):**

| Item | hbm13 2026-12-13 (SNC4) | Quadrant node, October | Quadrant node, 9 Dec |
| --- | --- | --- | --- |
| Topology | Flat SNC4, 16 nodes: DDR 0–7 × 14 CPUs, HBM 8–15 × 16 GiB, SLIT 10/12/21 DDR, 13/14/23 HBM | Flat Quadrant, 4 nodes | same as October |
| SMT | `smt/active` 0 (control `on`, one thread per core) | off | off |
| Microcode, BIOS, kernel | 0x2c0003e0, USE134F-7.10 (2024-11-12), 5.14.0-427.13.1.el9_4, `intel_pstate=disable mitigations=off` | identical | identical |
| PL1 / PL2 | 350 W 1 s / 420 W 11.7 ms, enabled, clamp, **locked** (`0x80878d2000158af0`) | 350 / 420 W | identical, locked |
| cpufreq | `acpi-cpufreq` + `schedutil`, boost on | `acpi-cpufreq` + `schedutil` | **none** |
| EPB | 6 (balanced) | not recorded | 0 (performance) |
| Idle states | POLL + C1 (ACPI HLT), C1E auto-promotion off, `cpu_dma_latency` 1 µs | `acpi_idle`, list not recorded | POLL + C1, 1 µs |
| Idle package power (turbostat 1 s, both packages) | **278 W (≈139 W each)**, RAM 44 W | 136 + 134 W | 171 + 167 W (smoke block), 223 + 224 W (1 s turbostat) |
| Uncore at rest / limits | **0.80 GHz** / 0.8–2.5 GHz; no `intel_uncore_frequency` sysfs (uncore clock from CHA ticks and turbostat only) | 0.80 GHz / 0.8–2.5 | 1.5–2.2 GHz / 0.8–2.5 |
| TjMax | 82 °C, stop at 77 °C | — | 82 °C |
| THP, NUMA balancing, zone reclaim | `always` (defrag `madvise`), 0, **`zone_reclaim_mode` 1** | `always` | `always` |
| BMC at rest | Sys 400 W, CPU 270 W, Mem 44 W; inlet water 36 °C | ≈ 400 W | 460 W |
| Tools | perf, turbostat, ipmitool allowed by sudoers | same | same |

**Reading.** hbm13 is in the expected mode. Its power state matches the Quadrant node of **October/November**
(cpufreq driver present, ≈135–139 W idle per package, uncore 0.8 GHz at rest), not the Quadrant node of December (no
driver, ≈170 W idle, uncore 1.5–2.2 GHz at rest). Under the same locked 350 W PL1, a lower idle floor leaves more
power for the uncore. So the October/November Quadrant campaigns are the like-for-like references, and any December
Quadrant reference carries a node-state confound (to be shown next to every result it affects). EPB differs from
December (6 vs 0) and was not recorded in October.

**Launches:** 6 of 6 accepted, every page on its allowed nodes, windows overlap 1.000, no flags.

| Launch | Useful | Controller / useful | Pkg W s0 / s1 | PCU clip s0 | Uncore s0 |
| --- | --- | --- | --- | --- | --- |
| anchor: 4 domains × 14 cores, local HBM | **704.9 GB/s** [701.5–707.4] | 0.993 | 363 / 166 | 100% | 1.69 GHz |
| 1 domain × 14 cores (CPUs 0–13), local HBM | 222.6 | 0.996 | 314 / 211 | 0% | 2.40 |
| idle chase, local HBM | 126.8 ns | — | 239 / 219 | 0% | 2.49 |
| 14 cores, cross-tile HBM (node 9) | 143.4 (0.64 × local) | 0.999 | 310 / 219 | 0% | 2.49 |
| 14 cores, page interleave over HBM 8–11 | 192.1 (0.86 × local) | 0.965 | 334 / 219 | 0% | 2.50 |
| 14 cores, local HBM, per-box counters | 224.8; 99.93% of HBM CAS on boxes 0–7 | 0.997 | 326 / 219 | 0% | 2.50 |

All values measured, single launches (smoke never enters a result table).

**Surprise, investigated before going on.** The 56-core anchor is 705 GB/s, outside P2a (545–615) and 23–37% above
the Quadrant 56-core read (571 with the thesis arithmetic pattern in November, `s0_split_h56`; 515–526 random in October/December). It is not a counting
artefact: controller CAS bytes agree with useful bytes within 0.7%, each domain's 2 GiB sits entirely on its own HBM
node (THP 2 MiB pages), and the package is clipped 100% at the power limit. What differs from Quadrant is the
operating point: uncore 1.69 GHz (Quadrant 1.50–1.54 at 56 cores) and **415 controller GB/s per uncore GHz**
(Quadrant 344–376). Literature context: Reguly et al. report about 1,446 GB/s for two-socket Triad in HBM-only SNC4,
about 720 per socket. To check in the measurement blocks: reproducibility (anchor in every block), the same at random
vs constant data, and whether the gain holds per domain or only for the socket.

Other observations (no action): socket 0 reads 363 W while clipped (above PL1 by 13 W; RAPL energy over 2 s
windows); the idle socket 1 draws 166 W while socket 0 is clipped but 211–219 W, uncore 2.4 GHz, while socket 0
runs one domain unclipped, so the idle socket's uncore clock follows the busy one. That makes both-package pJ/B
depend on the other socket's state; the analysis reports socket-0 and both-package energy separately.

FQDN host names (`cresco8-hbm13.<site domain>`) remain in `topology.json` and `two_modes_state.txt`, as in 4,343
committed raw files of earlier campaigns; the domain is public. Kept as the existing scrub policy has it.

### Smoke gate: launches pass, timing fails (safe side); model recalibrated, smoke rerun

Gate rule: every launch accepted (**pass**), measured launch times within 25% of the estimate (**fail**). Each
stream launch took 15.6 s against an estimate of 21 s (−26%); the chase and the launch after it took 18.1 and 18.4 s
against 24 and 21 s. Cause: the wall-time model in `two_modes.py` assumed 7.4 s of fixed overhead per launch (4.0 s
process and perf start/stop, 2.5 s for turbostat waiting for its 5 s chunk, 0.9 s gap). On hbm13 it is about 1.7 s.
Fix (commit below): the constants recalibrated on this campaign (overhead 0.8 + 0.9 s, chase +5 s, box session 0,
block set-up 60 s instead of 180 s), with a regression test that pins the measured launch times. Only the estimate
and the Slurm limit change; nothing that a launch executes. Blocks 0–8 now estimate 2.3 h of launches instead of 3.2 h,
and every `--time` is still 3 × estimate + 15 min. Following the gate rule, smoke runs again on the new code before
`q3a`.

### Smoke 2 (job 6098016, 18:03–18:05, `COMPLETED`): gate passed

6 of 6 accepted, no flags. Launch times: 1.4 min measured against 1.4 min estimated (ratio 1.01); every launch within
±25% (largest +14%, the launch after the chase). Anchor 703.5 GB/s, ratio 0.998 to smoke 1. One domain 224.0 GB/s,
idle local HBM chase 127.1 ns, cross-tile 142.7, interleave 192.0, per-box 223.5: all within 1% of smoke 1.
Decision 18:06: the code at `6c5eced` (the commit the two smoke runs staged; the log commits after it change no
code) is the smoke-gated code. Blocks `q3a`–`q9` are staged from this worktree with no code change in between;
new mechanisms (gap blocks) get their own smoke.

## Phase 3: measurement blocks

- 2026-12-13 18:06 submitted `q3a`: job **6098426**, campaign `snc4-twomodes_q3a-20261213T170631Z`, `--time 01:29:00`
  (estimate 24.5 min).

### q3a (job 6098426, 18:06–18:32, `COMPLETED`)

QA: 90 of 90 accepted, no flags; launch time 23.6 min measured against 23.2 estimated (ratio 1.01); anchors 706.0 /
696.5 / 697.0 GB/s (0.989–0.991 of the smoke anchors, within 5%); package ≤ 66 °C. Added to
`configs/two_modes.json`. First reading (medians of 3 launches, measured; useful GB/s): with all 4 domains reading,
k = 4/6/8/10/12/14 cores per domain gives 296/421/518/574/637/691 GB/s, monotonic, so no reduced k beats k = 14
(k = 12 is 8% below). Socket 0 sits at 363 W from about 28 streaming cores on; PCU clipping 0% → 51% (2 × 14 cores)
→ 96–100% (≥ 3 domains); uncore 2.5 → 1.74 GHz and busy core clock 2.6 → 1.43 GHz at 56 cores. Spread beats packed
at 16 cores (+14%) and 32 (+6%), equal from 40 on. One domain: 18.6 GB/s per core at 4 cores, 15.9 at 14.

Process decision 18:33: the remaining measurement blocks are staged from a detached worktree at the smoke-gated
commit `6c5eced` (`~/University/hw-bench-stage`), so code merged later into `feat/snc4-campaign` (the gap blocks)
cannot reach them.

- 18:33 submitted `q3b`: job **6101223**, campaign `snc4-twomodes_q3b-20261213T173312Z`.
- Quadrant reference table merged (`22d7872`, `analysis/two_modes/`): 153 SNC4 cases, 73 close counterparts, 80 none,
  0 exact (no Quadrant run used this protocol). Spot check from raw: the 56-core anchor's reference is
  `flat-bandwidth-search-20261101T112108Z` `s0_split_h56`, 571.2 [568.9–577.9] GB/s at 362–363 W, default data
  pattern, Slurm exclusive, before the December reconfiguration: the closest node state to hbm13 now.
- 18:35 gap-block code fast-forwarded onto `feat/snc4-campaign` (`91e21b2`…`4c43c70`, 538 tests pass): tile-offset
  roles `tile1/2/3_*` and `local_both`, policies `firsttouch_bind`, `local`, `preferred_spill`, the four gap blocks and
  their script, fetch and analysis support. Checked in review: `preferred_spill` accepts local HBM, the socket's
  other HBM nodes and local DDR, because the kernel falls back from a CPU-less HBM node to the other HBM nodes first
  (distance 14 against 13 + 1 for a node with CPUs); allowing local DDR only would reject a correct 20 or 28 GiB
  spill as misplaced. The analysis reports the split. `two20` (20 GiB bound to two HBM nodes) is the clean capacity
  control. None of this reaches the staged blocks (`hw-bench-stage` stays at `6c5eced`).
- `88b3ce1` test fix: the analysis test asserted an empty repository manifest, which the first fetched block (q3a)
  broke. It now checks that every listed campaign is fetched, is of its mode, is not a smoke block and loads.
- 18:38 a job named `hw-nocap-anchor` is running on hbm14 under the same account. It is not part of this campaign and
  not on node 13; left alone.

### q3b (job 6101223, 18:33–19:01, `COMPLETED`)

QA: 99 of 99 accepted, no flags; launch time 25.6 min measured against 25.6 estimated (ratio 1.00); anchors 706.8 /
698.6 / 691.9 GB/s (1.002 of q3a, 0.991–0.993 of the smokes); package ≤ 65 °C. Added to `configs/two_modes.json`.
First reading (single launches, measured, useful GB/s): Triad on 4 domains × k = 4…14 cores gives 331/456/530/624/691/724,
above the 56-core read (697); Triad packed 16/24/32/40/48 cores gives 259/391/495/588/670. DDR read on 4 domains
saturates at 8 cores per domain (271 at k = 8, 267 at k = 14). Packed 32 Triad clips 96–97%, spread 4 × 8 clips 98%.
Triad above read is the opposite of the Quadrant reference (Triad 554 < read 571); to be checked in the analysis,
since ctrl/useful is 0.994–0.996 for every Triad launch, so the controllers carry exactly the modelled bytes.

- 19:03 submitted `q1`: job **6101232**, campaign `snc4-twomodes_q1-20261213T180300Z`, `--time 01:39:00`, from
  `hw-bench-stage` (`6c5eced`).

### q1 (job 6101232, 19:03–19:33, `COMPLETED`)

QA: 102 of 102 accepted, no flags; launch time 26.8 min against 26.7 (ratio 1.00); two launches 4 s over the ±25%
band (`anchor_q1…_r2` 19.8 s, `q1_read_hbm_k02_d1_random_r3` 20.2 s against 16), isolated, no rule applies outside
smoke; anchors 705.1 / 698.3 / 693.0 GB/s (1.000 of q3b); package ≤ 64 °C. Added to `configs/two_modes.json`.

Surprise examined: the one-domain DDR read goes 19.4 / 37.4 / **39.8** / 68.2 / 67.7 / 67.3 GB/s at k = 1 / 2 / **4** /
7 / 10 / 14 (3 repeats each, spread under 1%). Four cores barely beat two, while Copy (24.2 → 45.6) and Triad
(30.5 → 52.0) scale from k = 2 to 4. Checked: all pages on node 0, CPUs 0–3, the four cores busy at 2.53 GHz the whole
window (cycles), ctrl/useful 1.01, so the controllers moved 40 GB/s; not a harness fault. q3b shows the same 39.7 GB/s
per domain at k = 4 on all four domains (158.9 / 4), so it is not one domain's DIMMs. Saturation matches Quadrant per
channel (SNC4 68 per domain against Quadrant 268 / 4 = 67). Little's law (derived, 34 lines in flight per core at
k ≤ 2) puts the effective DDR latency near 220 ns from k = 4 on, a step rather than a queueing curve. Mechanism not
identified (prefetch throttling or controller page policy are candidates). Accepted as measured. A small labelled
diagnostic over k = 3, 5, 6 is considered for the gap blocks, see below.

- 19:35 submitted `q2q5`: job **6101239**, campaign `snc4-twomodes_q2q5-20261213T183458Z`.

### q2q5 (job 6101239, 19:35–19:40, `COMPLETED`)

QA: 15 of 15 accepted, no flags; timing ratio 1.01; anchors 703.0 / 701.7 / 700.7 GB/s (1.005 of q1); package ≤ 63 °C.
Added to `configs/two_modes.json`. First reading (measured): both sockets, 8 domains × 14 cores, read 1381 GB/s
(1.98 × one socket; Quadrant two-socket reference 1163) and Triad 1460; socket 1 alone 679 GB/s (0.97 × socket 0) and
Triad 735. Socket 1 runs clipped at 363 W while socket 0, idle, draws 167–185 W. (The QA table's clip and uncore
columns are socket 0's, so the socket-1-only rows read 0%.)

Process decision 19:45: Q1c diagnostic (`65a670a`) added to `ghybrid` with predictions G16 and G17 frozen in
`TWO_MODES.md` §3.2 before it runs. `hw-bench-gstage` moved to `65a670a` before `gsmoke` (which has not run), so every
gap block runs from one smoke-gated commit.

- 19:40 submitted `q4`: job **6101240**, campaign `snc4-twomodes_q4-20261213T184032Z`.

### q4 (job 6101240, 19:40–19:51, `COMPLETED`)

QA: 21 of 21 accepted, no flags; timing ratio 1.05; anchors 702.6 / 695.7 / 693.5 GB/s (0.99–1.00 of every earlier
block); package ≤ 63 °C. Added to `configs/two_modes.json`. First reading (measured, 3 launches): cross-tile read
(14 cores of s0d0 on another tile's HBM) 143 GB/s, 0.64 × local; cross-socket 40.4 GB/s, 0.18 ×; page interleave over
the socket's 4 HBM nodes, one domain 191 (THP on) / 218 (THP off), 56 cores 381 (THP on) / 433 (THP off), that is
0.54–0.62 × the local anchor (block medians, final: 219 and 432, 0.55–0.62 ×). With 4 KiB pages the interleave is 13% faster at 56 cores; ctrl/useful is 1.003 in
both, so it is not hidden traffic.

Timing observation: q1 and q4 have five launches in all that took about 4 s more than estimated (19.8–20.4 s
against 16), one at a time, with the next launch on time; their measurement windows are complete and overlap as
required. Recorded as a harness gap between launches, not a data issue.

- 19:52 submitted `q6`: job **6101246**, campaign `snc4-twomodes_q6-20261213T185207Z`.

### q6 (job 6101246, 19:52–20:13, `COMPLETED`)

QA: 57 of 57 accepted, no flags; timing ratio 1.01; anchors 705.0 / 701.3 / 698.1 GB/s (0.995–1.008 of every earlier
block); package ≤ 63 °C. Added to `configs/two_modes.json`. First reading (measured, ns per dependent load, idle /
4 / 13 streaming neighbours): local HBM 127 / 138 / 161, local DDR 104 / 214 / 410, cross-tile HBM 139 / 150 / 178,
cross-tile DDR 114 / 222 / 437, cross-socket HBM 248 / 342 / 594, cross-socket DDR 221 / 243 / 388. Idle local is
about 12 ns below the Quadrant references (HBM 139.5, DDR 116.1) and idle cross-tile matches them, as expected when
Quadrant hashes each line to any tile. DDR latency doubles with 4 neighbours, consistent with the Q1 DDR step.

- 20:15 submitted `q7q8`: job **6101253**, campaign `snc4-twomodes_q7q8-20261213T191544Z`.

### q7q8 (job 6101253, 20:15–20:28, `COMPLETED`)

QA: 45 of 45 accepted, no flags; timing ratio 1.00; anchors 704.1 / 694.7 / 696.6 GB/s (0.99–1.00 of every earlier
block); package ≤ 68 °C. Added to `configs/two_modes.json`. First reading (measured): Q7, constant or zero data
against random at 56 cores 732–740 against 697 GB/s (+5%, uncore 1.80 against 1.70 GHz), at 4 × 8 cores 531–533
against 518 (+3%), on one unclipped domain 222–225 against 222 (no difference). Same direction as Quadrant's E6, which
moved 531 → 580 (+9%). Q8, one domain at a time: DDR 67.2 GB/s on each of the 4 domains; HBM 218–228 GB/s (s0d1
lowest, s0d2/s0d3 highest), a 4% spread. Per-box shares go to the analysis.

- 20:29 submitted `q9`: job **6101255**, campaign `snc4-twomodes_q9-20261213T192922Z`.

### q9 (job 6101255, 20:29–20:33, `COMPLETED`)

QA: 12 of 12 accepted, no flags; timing ratio 1.00; anchors 699.2 / 696.6 / 695.8 GB/s; package cool. Added to
`configs/two_modes.json`. This ends the staged measurement blocks: all 8 accepted, 351 of 351 launches.

Surprise examined: one domain split h HBM + (14 − h) DDR cores gives 97.8 / 174.0 / 210.7 GB/s for h = 4 / 7 / 10,
below the HBM-only 222. Per member (measured, 3 launches agree): h = 4, the 4 HBM cores read 30.7 GB/s (7.7 per core;
alone 74.3, 18.6 per core) while the 10 DDR cores saturate at 67.1; h = 7, HBM 106.5 (alone 125.3, 0.85 ×); h = 10, HBM
171.4 (alone 170.4, 1.01 ×: not slowed) and the 4 DDR cores 38.9 (the Q1c step). [Corrected 21:10 in analysis
review 2: the first version of this entry compared h = 10 with the 10-core Copy, 192.6 GB/s, instead of the read.] Pages on the right nodes, package 290–322 W with
0% clipping and uncore 2.45–2.50 GHz, so neither placement nor power. Reading: DDR readers that saturate their
domain's 2 channels (h = 4, 7: DDR at 67 GB/s) slow the HBM readers of the same domain; below saturation (h = 10)
they do not; a candidate mechanism is long-latency DDR requests
holding shared per-domain queue entries (CHA), which this campaign has no counter for. Mechanism labelled estimated.

- 20:37 submitted `gsmoke` from `hw-bench-gstage` (`65a670a`): job **6101257**, campaign
  `snc4-twomodes_gsmoke-20261213T193708Z`. Gate for the gap blocks: every launch accepted, timing within ±25%.

### Analysis review 2 (21:12): merged up to `a9d7c7a`

The slide author's data checks and mine led to these fixes:
- the PL1 limitation range had included two-socket launches;
- the energy scope is now explicit for cross-socket cases (both packages, because the memory is on socket 1);
- decomposition shares are given only when both sides clip at least 90% and the bytes factor is within 0.98–1.02; the
  one-domain interleave and the E7c Triad rows had nonsensical shares before;
- a column of estimated mechanisms, with verdicts unchanged;
- G16/G17 and a Q1c table;
- Q9 per member.

The analyst caught one error of mine (the q9 h = 10 baseline, corrected above). Re-rating with all eight q-blocks:
P1a–P8 give 7 held, 7 partly held, 4 failed (P2a, P4d, P6c, P7) and 5 inconclusive (Quadrant halves or the node
confound). Ratings checked against the frozen wording:
- P7 names every Q7 cell, and random data matches constants on one domain (0.4%) and at 4 × 8 cores (2.6%), so it
  fails, although the clipped 56-core cell (5.6%) lies inside its range;
- P6c fails on its SNC4 half (1.27 × against 1.3–2.0), and a both-modes statement fails when either half fails;
- P5 stays inconclusive because its SNC4 half is only partly held and its Quadrant half has no new data.

### Analysis review 3 (21:55): the per-GHz attribution is withdrawn

Final run merged (`75a2b75`): 40 predictions rated, 16 held, 9 partly held, 10 failed, 5 inconclusive.

**G16 call.** All frozen k ranges hold and the per-core rate drops between k = 2 and 4. The "about 10 GB/s per added
core" is 12.2–12.6 (the analysis's band, 8–12, was committed at 20:53, before ghybrid). Rated **partly held**: the
statement's claim is the drop, and the step size is a number like a range, missed by about 24%. The analyst's first
rating was "failed". Logged as the lead's call.

**Rule withdrawn.** Review 1 attributed the per-GHz factor to the mode because "a different chip of the same SKU shifts
the clock, not the bytes per cycle". The two-socket data contradict that. Per-socket telemetry, ctrl GB/s per uncore GHz,
all clipped (measured):
- hbm14 Quadrant: socket 0 353, socket 1 354 (`flat-bandwidth-search-20261101T112108Z`), agreeing within 0.4%;
- hbm13 SNC4: socket 0 414, socket 1 373 when each runs alone (`q5_read_hbm_k14_s1`, uncore s1 1.81 GHz against s0
  1.68); 407 against 383 when both run.

The sockets of one node, in one mode, differ by 5–11% in bytes per uncore cycle, so the per-GHz factor carries chip
variation too. Socket-matched, SNC4 ÷ Quadrant per GHz is about 1.17 on socket 0 and about 1.05 on socket 1. The gain in
useful GB/s is 1.16–1.21 on each socket, and it becomes "SNC4 higher, can't separate mode from node" with the
mode-consistent evidence stated separately (estimated):
- unclipped domains agree across nodes within 1–3%;
- clipped useful GB/s differs between the sockets of one node by ≤ 3%;
- both hbm13 sockets beat both hbm14 sockets per uncore cycle;
- same-node TinyLlama.c decode gives 1.175.

The mode/node shares are removed. The thesis proposals are corrected to match.

## Phase 4: gap blocks

### gsmoke (job 6101257, 20:37–20:41, `COMPLETED`): gate passed

QA: 6 of 6 accepted, timing within ±25%, anchor 705.2 GB/s, no flags. Each new mechanism checked against its record:
`tile2_hbm` 125.5 GB/s (tile 1 in q4: 143); `firsttouch_bind` 56 threads over HBM nodes 8–11 put exactly 2.0 GiB on
each and read 699.3 (the anchor); `local` (no policy) 56 cores on DDR 266.8; membind to {DDR 0, HBM 8} put all 2.0 GiB
on DDR node 0 and read 67.2 (the DDR rate); `preferred_spill` at 20 GiB put 15.98 GiB on local HBM node 8 and 4.02 GiB
on tile 1's HBM node 9, none on DDR, as the kernel's fallback order predicts, and read 232.9 GB/s, 5% above the
2 GiB HBM-only domain (two stacks serve the 14 cores). Not a result block: smoke campaigns stay out of the manifest.

- 20:42 submitted `gtile`: job **6101259**, campaign `snc4-twomodes_gtile-20261213T194154Z`.

### gtile (job 6101259, 20:42–21:02, `COMPLETED`)

QA: 66 of 66 accepted, no flags; timing ratio 1.00; anchors 701.4 / 694.0 / 696.8 GB/s; package ≤ 63 °C. Added to
`configs/two_modes.json`. First reading (measured, r1, 14 cores of one domain on another tile's HBM). SLIT gives every
cross-tile pair distance 14, but the rates fall into three classes:
- domains 0↔1 and 2↔3: 140–143 GB/s;
- domains 0↔2 and 1↔3: 125–127 GB/s;
- domains 0↔3 and 1↔2: 120–122 GB/s.

That is a 2 × 2 tile grid of rows, columns and diagonals, and idle HBM latency from domain 0 orders the same way
(139 / 144 / 155 ns; DDR 114 / 122 / 132). Socket 1's four domains read 220–227 GB/s, like socket 0's 218–228. All four
domains crossing tiles at once read 268 GB/s (offset 1, a mix of row and diagonal pairs) and 326 GB/s (offset 2, all
column pairs), 0.38–0.47 × the local anchor.

- 21:04 submitted `gplace`: job **6101264**, campaign `snc4-twomodes_gplace-20261213T200437Z`.

### gplace (job 6101264, 21:04–21:15, `COMPLETED`)

QA: 36 of 36 accepted, no flags; timing ratio 1.04 (three isolated launches 4–5 s long, as in q1/q4); anchors
704.2 / 694.4 / 690.9 GB/s; package ≤ 66 °C. Added to `configs/two_modes.json`. First reading (measured, page
residency from the records):
- **membind {local DDR, local HBM}:** all pages on DDR, 67.2 GB/s.
- **Page interleave over local DDR + local HBM:** 1.0 + 1.0 GiB, 135 GB/s.
- **One 56-thread process, first touch bound to HBM nodes 8–11:** 2 GiB per node, 692 GB/s; with 48 GiB (12 per node)
  691. That is the anchor in both cases.
- **The same 56 threads bound to one HBM node:** 123 GB/s.
- **No policy on DDR:** 266.5.
- **One 112-thread process over all 8 HBM nodes:** 1367 GB/s.
- **Preferred local HBM with spill:**
  - 12 GiB stays on node 8 (223 GB/s);
  - 20 GiB puts 15.97 on node 8 and 4.03 on node 9 (233);
  - 28 GiB puts 15.97 + 12.04 on node 9 (231).

  The kernel spills to the row neighbour's HBM (tile 1, the fastest cross-tile pair in gtile), never to DDR, and the
  14 cores gain 4–5% from a second stack. `two20` (bound to nodes 8 + 9) reads the same 233.

- 21:17 submitted `ghybrid`: job **6101267**, campaign `snc4-twomodes_ghybrid-20261213T201714Z`.

### ghybrid (job 6101267, 21:17–21:29, `COMPLETED`): end of the measurements

QA: 33 of 33 accepted, no flags; timing ratio 1.01; anchors 705.4 / 691.9 / 696.4 GB/s; package ≤ 64 °C. Added to
`configs/two_modes.json`. First reading (measured):
- **Q1c, one-domain DDR read:** k = 3 reads 39.8 and k = 4 with THP off 39.6 (q1's k = 4: 39.8), k = 5 52.5 and k = 6
  64.6 GB/s. The step is a plateau at about 40 for k = 2–4, then about +12.5 GB/s per core to saturation near 68, and
  page size does not change it.
- **Q9b, one domain:** h = 12 HBM + 2 DDR cores read 237.0 GB/s and h = 13 231.6, above the HBM-only 222. At h = 12 the
  rates add up: 198.5 + 38.5 (block medians; the first draft had 199.6 + 37.4).
- **Q9b, whole socket:** h = 13 695 (the anchor), h = 12 669, h = 10 532, h = 7 522, so no split beats HBM-only under
  the package clip.

All 14 jobs ran on cresco8-hbm13 in exclusive allocations; elapsed 11,679 s = 3.24 node-hours (`sacct`). No job
failed, aborted or hit a thermal stop; no launch was rejected; no block was rerun except smoke (timing gate, D2).

### Analysis review 1 (19:20): notebook 08 merged (`c7a0416`…`b5c1765`)

Rejected in the first draft and fixed:
- **Self-contradictory verdicts.** P2b, P3b and P3c read "held" with values outside their frozen ranges. Verdicts now
  have four levels: held, partly held (statement holds, frozen range missed, with the size of the miss), failed and
  inconclusive.
- **Missing node confound.** Every Quadrant reference is from hbm14 and every SNC4 record from hbm13. The 9.7%
  cross-campaign bound is hbm14's own spread and cannot bound chip-to-chip variation, so "SNC4 1.22× higher" was not
  defensible as stated. Clipped cases now split the useful-GB/s ratio into three factors: uncore clock (can't separate
  mode from node), controller GB/s per uncore GHz (attributed to the mode, because the same SKU, microcode, BIOS and
  power limit leave the bytes per uncore cycle to the mesh path) and useful/controller bytes (kernel accounting). The
  product matches every measured ratio within 0.11%.
- Same-node supporting evidence, cited and derived: TinyLlama.c 8B decode on hbm13 itself, 1.175× with SNC4 domain
  ranks.
- **Triad/read.** The Quadrant reference pair (Triad 554 < read 571) mixes two campaigns. Quadrant campaigns that ran
  both kernels give Triad/read 0.996–1.033, and SNC4 gives 1.04. Both use the same `stream_triad` byte model (24 B,
  no write-allocate, ctrl/useful about 0.99 in both modes).

Spot check from raw: the q3a anchor r1 has uncore s0 1.682 GHz and ctrl/useful 0.993, consistent with the factor
table. Accepted rating choices: P3d is rated on SNC4 alone (its statement names no mode); P3f compares reads only
(its Triad references are a different kernel).

## Phase 6: lead's sceptical review (22:10)

Physics cross-checks of results not checked block by block (derived):
- 363 W / 690 GB/s = 526 pJ/B, package per useful byte (the thesis's 679 is package + DRAM per controller byte; in
  that scope SNC4 is 560–563; corrected after the independent review).
- A one-domain page interleave over local DDR and local HBM reads 135 GB/s: half the pages are on DDR, which caps at
  67, so the alternating stream is DDR-bound (2 × 67 = 134).
- ~~Cross-socket read at 40 GB/s with 248 ns idle latency means about 11 lines in flight per core, against about 34
  locally, which points to a concurrency limit on remote requests.~~ Wrong, caught by the independent review: it used
  the idle latency at a loaded rate. With the measured loaded remote latency (594 ns, 13 readers at 40.5 GB/s) it is
  about 29 lines per core against about 40 locally (d): mostly latency-bound, at most a moderate request limit.
- The anchor is about 175 GB/s per HBM stack, 43% of a stack's 409.6 GB/s peak, plausible under power clipping.
- Triad moves more controller bytes per uncore cycle than read (473 against 414 on socket 0); writes are posted, so a
  Triad byte needs fewer request round trips.

Nothing contradicts physics. The open items are mechanisms, not numbers: the DDR step, the hybrid interference, the
cross-socket gap and the 3.5% of one-domain interleave bytes that bypass the controllers.

Analysis review 3 (`a057c9f`…`31627f5`, merged `f133aa7`) also moved P4f from partly held to inconclusive, because its
rating rested on the withdrawn attribution. Totals at that point: 16 held, 8 partly held, 10 failed, 6 inconclusive;
superseded by Phase 8.

## Phase 8: independent review (first pass, report at about 22:30) and resolution

A fresh reviewer, given only the repository, checked numbers against the raw records, the verdict logic against the
freeze history, the physics and the commit metadata. It traced over 25 numbers to raw and confirmed:
- 594/594 records, 0 rejected, no rerun;
- §3 unchanged since 2026-12-12;
- predictions.csv reproducible;
- no AI-tool names in any commit.

18 points; resolution:

| # | Point | Resolution |
| --- | --- | --- |
| 1 | G16 rating rule loosened after the ghybrid data (`e533bbe`, 21:46) | Accepted. Reverted to the 20:53 rule (`dbf4442`): G16 failed. The lead's 21:45 call was post-hoc. |
| 2 | The DDR step is contradicted by q6 (4 readers on CPUs 1–4 next to a chaser read 56.1 GB/s) | Accepted, checked in the records (same 2 GiB, policy and kernel). "Hardware, not harness" removed; `q1c_context.csv` added (`50f168d`); a discriminating run listed as needed. |
| 3 | Energy compared across scopes (526 package per useful byte against 679 package + DRAM per controller byte) | Accepted, recomputed from raw: 560–563 in the thesis's scope; 526 against the Quadrant anchor's 634 in package per useful byte. |
| 4 | Verbatim test broken by the §5 table | Accepted (`eac1888`). |
| 5 | Quadrant launch minimum not applied | Accepted (`b602fe1`): 46 comparisons now "reference has 1 launch". |
| 6 | P6b uses 1-launch Quadrant latencies | Accepted (`2d1af3c`): inconclusive. |
| 7 | Remote concurrency inferred from idle latency | Accepted: with the loaded 594 ns it is about 29 lines per core against about 40 locally; the claim is struck through in Phase 6. |
| 8 | Cross-node differences still read as mode effects | Accepted: "SNC4 on hbm13 higher; mode and node not separable" everywhere; supporting observations labelled (e), none decisive, each with its caveat. Proposal 4 gives the Quadrant Triad as 1,130–1,173 (three campaigns); `QUADRANT_REFERENCE.md` mislabels 1,129.9 as supersede, which is left as found (reference file, not this campaign's) and noted here. |
| 9 | Per-GHz factor within thermal and clock-source error | Accepted (`578865d`): ±4% resolution, factors inside it flagged. |
| 10 | P1a held on a cross-node "no difference" while P6a is inconclusive | Accepted (`b34424e`): one cross-node rule, P1a, P4f and P6a inconclusive; dead branch removed. |
| 11 | P4e should be failed (3× miss) | Declined: the four-level rule (statement holds, range missed, miss stated) gives partly held; changing it for one case would repeat point 1. |
| 12 | "Equal package power" for the Triad | Accepted: "similar, 357–363 W". |
| 13 | Little's law on Quadrant's 116 ns; DDR ratio on the wrong divisor | Accepted (`aba7fa5`): measured 104 ns; "about a quarter of Quadrant's socket DDR (262–268)". |
| 14 | P7 against another block's anchor; P3e mixes clipping and core count | Accepted (`2b674ba`): same-block anchor (const +4.9%), P3e caveat. |
| 15 | Freeze timeline wording | Accepted: exact commit times in `TWO_MODES.md` §5.6, status line updated. The §3.2 heading's "19:45" is left as frozen; §5.6 gives 19:38. |
| 16 | Numbers not matching raw medians | Accepted: all corrected in FINDINGS, proposals and log. |
| 17 | campaign.json lacks the code commit; mixed time zones | Accepted as a harness gap for the next campaign, not fixed here (the fetched records are not edited). |
| 18 | Site details in older raw campaigns (September–October) | Outside this branch; proposed to Lucian as a separate task (extend `scrub_raw.py`, re-scrub; history rewrite is his call). |

Final totals: 40 predictions, 15 held, 6 partly held, 11 failed, 8 inconclusive.

### Second pass (deck and resolution check), report at about 23:40

The reviewer confirmed:
- the deck and `numbers.tex` regenerate byte-identically and predictions.csv regenerates from raw;
- all 40 verdicts are in the right columns on slides 1 and 18;
- points 1–7, 9, 10 and 12–18 of the first pass are fixed or accepted, and the P4e decline is accepted on condition
  that the size of the miss is given.

12 new points, all accepted:

| # | Point | Resolution |
| --- | --- | --- |
| 1 | P2a code and reason still credit the mode; P2a/P1a rating asymmetric | Fixed (`79c187b`): P2a rated on the SNC4 range only, P1a's SNC4 half from the range check; no mode phrasing left in code, data, docs or deck (grep). |
| 2 | Slide 19 title causal; proposal 2's title and "why it matters" state the mode or a mechanism | Fixed: slide 19 "is 1.175× the earlier Quadrant run; engine and date differ, so not separable"; proposal 2 retitled, the mechanism labelled (e) candidate. |
| 3 | Three cross-tile bandwidth classes not supported under the 5% rule | Fixed: two bandwidth classes (row; column and diagonal, 3.5–4.4% apart); idle DDR latency separates three, HBM latency only the diagonal. FINDINGS, proposals, slides 1, 11 and 13. |
| 4 | Recipe extrapolates (spill with neighbour busy, two-domain pairing) | Fixed: spill "when the neighbour domain is idle (measured)"; pairing labelled (d), "no two-domain job was run". |
| 5 | Triad 1.31× and other one-launch ratios shown as rated | Fixed: Triad row dropped from the slide 16 chart and marked not rated; one-launch notes on slides 6, 13; proposal 3 uses the read only. |
| 6 | PL1 readback "in both modes" not true of e7c | Fixed: SNC4 360.5–364.8 W; Quadrant 361.7–362.7 W (Slurm) and 349.7–352.2 W (SSH e7c). |
| 7 | P4e miss size missing | Fixed (`41bd253`): every partly held states its miss (P4e 0.350 and 0.563 above; G2 per pair). |
| 8 | Remaining number mismatches | Fixed: anchor 694–705, interleave 381–432 and 0.55–0.62×, Q7 "below constants / below zeros", Q11 1.04–1.05×, Q8 ≥ 99.88%, 1.0075, matched 41 lines locally, the 51.8 case described correctly; §5.5 "no constants cell". |
| 9 | Little's law at k ≤ 2 holds by construction | Fixed (`7d21627`): stated as such, the constant-concurrency assumption given, q6 shown not to fit; no "jump" wording. |
| 10 | G16 band "set before the data" | Fixed: "set after q1 and before the ghybrid data". |
| 11 | Runs-needed counts | Fixed (`95bff4a`): 124 distinct, 25 cross-tile, 45 gap-block cases not in the reference CSV, 46 one-launch; `needed_counts.csv`. |
| 12 | Timeline and labels | Fixed: review time, TWO_MODES status paragraph, consistent SNC4-half text (`80a052a`), TinyLlama values tagged measured (external). |

Totals unchanged: 15 held, 6 partly held, 11 failed, 8 inconclusive.

## Phase 9: the gddr diagnostic (2026-12-14)

- 18:20 Lucian asked for the DDR diagnostic block on hbm13. SSH master down at the time, so the block was written,
  tested and frozen first.
- Before the design, the records already in hand were checked for the obvious explanations. Uncore clock: 2.48–2.50 GHz
  in every 4-reader DDR launch, the q6 cases included, and `pcu_clip` 0. Controller bytes: the q6 lift is at the
  controller too (56.3 GB/s). Neither uncore frequency scaling nor a reporting artefact explains it.
- Design (D6): placement alone (1–4 and 10–13, no chase), the chase alone moved (0–3 with a chase on CPU 4), the
  chase's memory (HBM instead of DDR), and the chase's domain (CPU 14 on s0d1's own DDR). Two controls: q1's case and
  q6's case, repeated in the same job.
- 18:40 G18–G21 frozen in TWO_MODES.md §3.3.
- 18:41 submitted `gddr` from `hw-bench-gstage` at `9ffc917` (node idle, no job of anyone on it): job **6113713**,
  campaign `snc4-twomodes_gddr-20261214T174117Z`, limit 40 min.
- 18:45 rating code for the block (`q1d_table`, G18–G21) committed (`4a86afd`) while the job ran, before any of its
  data were seen.

### gddr (job 6113713, 18:41–18:49, `COMPLETED`)

- 24/24 launches accepted, none rejected, nothing rerun. Fetched at 18:54 with `fetch_two_modes.sh` (2 files
  scrubbed). A hand check of the raw tree found only the node's FQDN and the partition name, as in the earlier
  blocks; no account, user or path.
- Node state: Flat SNC4, uncore `min_freq_khz` 800000 on both packages (the 2.0 GHz floor of hbm14 is not on hbm13).
  Anchor 700.1 GB/s, 1.005 × the q3a anchor, inside the earlier range (694–702).
- Controls: q1's 0–3 case 39.6 against 39.8 (0.996 ×), q6's 1–4 + chase case 56.3 against 56.1 (1.003 ×).
- Result (`q1d.csv`): CPUs 1–4 alone 56.6 GB/s, CPUs 0–3 39.6, CPUs 10–13 39.7. A chase on CPU 4 beside 0–3: 39.8.
  An HBM chase beside 1–4: 56.7. A DDR chase on CPU 14 (s0d1) beside 0–3: 39.8. The CPU set, not the chaser, decides.
  G18 failed, G19 failed, G20 held, G21 held. Totals now 44: 17 held, 6 partly held, 13 failed, 8 inconclusive.
- Lead's check of the reading: uncore clock 2.49–2.50 GHz and package 253–260 W in every case, controller rate equal
  to useful rate, so neither the clock nor the accounting separates the sets. HBM readers do not show it (74.3 on
  0–3, 74.6 on 1–4), so the 0–3 cores are not slow readers in general. The cause is not measured; the records hold no
  mesh positions. Not claimed: any mechanism. Follow-up listed in SNC4_FINDINGS: a per-core and core-pair DDR sweep
  over one domain, and the same sets on Quadrant.

## Phase 10: the gsweep CPU-set sweep (2026-12-14)

- 19:10 Lucian asked for the per-core / core-pair DDR sweep; hbm14 (Quadrant) cannot be used for now.
- Design: pairs dropped. CPUs 0–1 read 37.4 GB/s, twice one CPU, so a cap shows only from 3 readers. Instead: every
  CPU alone, every 3 and 4 consecutive CPUs of s0d0, three strided 4-CPU sets, and the first and shifted four of s0d1
  and s1d0. 135 launches, about 36 min.
- 19:21 G22–G25 frozen in TWO_MODES.md §3.4; rating code (`q1e_table`, G22–G25) written and tested before submission.
- 19:23 committed and pushed (`925c34a` block, `511150a` freeze, `faf26de` rating code); submitted `gsweep` from
  `hw-bench-gstage` at `faf26de` (node idle, no job on it): job **6113718**, campaign
  `snc4-twomodes_gsweep-20261214T182341Z`, limit 2 h 07 min.

### gsweep (job 6113718, 19:24–20:04, `COMPLETED`)

- 135/135 launches accepted, none rejected, nothing rerun. Fetched with `fetch_two_modes.sh` (2 files scrubbed); a hand
  check found only the node's FQDN and the partition name. Uncore `min_freq_khz` 800000. Anchor 700.2 GB/s (1.005 ×).
- Controls: CPU 0 alone 19.0 against q1's 19.4 (0.98 ×); 0–2 39.7 against 39.8; 0–3 39.7 against 39.8; 1–4 56.6 against
  56.6; 10–13 39.7 against 39.7.
- Result (`q1e.csv`): one reader 19.0–19.8 GB/s on every CPU (G22 held). Three consecutive readers 39.7 or 53.3–53.7
  (G25 held). Four consecutive readers 39.7 (0–3, 10–13), 53.4–56.6 or 64.0–64.2, nothing between 42 and 52 (G23
  held). s0d1 and s1d0 repeat the shift, 1.42–1.43 × (G24 held). Totals now 48: 21 held, 6 partly held, 13 failed,
  8 inconclusive.
- Lead's reading, made after the data and labelled derived: exactly one split of s0d0's CPUs into consecutive runs
  explains the 12 three-reader windows: {0–3}, {4–6}, {7–9}, {10–13} (an exhaustive search over the 8,192 splits,
  now `sweep_groups`, `eaaa392`). Checked against what was not used to find it: all 11 four-reader windows, the 3
  strided sets and the other two domains fit "the most readers in one group sets the rate" (4: 39.7; 3: 53.4–56.6;
  ≤ 2: 64.0–64.2). It also accounts for q1's k = 3–7, q6's 56.1 and q9's 39.1. Not claimed: what the groups share.

## Phase 11: the missing reference cells, `gfill` (2026-12-21)

- Lucian asked for the SNC4 cells the thesis table still lacks (loaded latency beside 55 cores, 56 cores on the other
  socket, the two-socket interleave, the 42 + 14 split). hbm13 is drained in Slurm but free to use over SSH; hbm14
  (Quadrant) is in use, so nothing runs there.
- Block `gfill`: 10 cases and the anchor, 3 launches each, about 10 min. The striped split uses the CPUs of the Quadrant
  search's `s0_striped_h42`; the contiguous one changes the layout alone.
- **Deviation D8:** launched over SSH (`submit_two_modes.sh --ssh`, `launch_method: ssh_drained`, no job id) instead of an
  exclusive Slurm allocation. The wrapper refuses a node that Slurm does not report as drained, and the driver checks the
  drain and the job list before every launch. All other checks are those of the earlier blocks.
- G26–G34 frozen in TWO_MODES.md §3.5, with their rating code (`q12_table`), before the block was started.

### gfill (over SSH, 22:18:46–22:29:14, `COMPLETED`)

- 33/33 launches run, 32 accepted. Rejected and not rerun: `gfill_latency_local_hbm_n55_r1`, window 1 overlap 0.714 (three
  of the four processes started that window 570 ms late). That case has 2 launches here, 179.5 and 180.4 ns, so G26 was not
  rated on this run.
- **Deviation D9, disturbed windows:** 3 of the 33 launches have a window more than 10% off their median, against 0 of the 753
  launches of 13–14 December: launches 2 and 3 (22:19:24–22:20:23, also slow to set up) and launch 21 (22:25). All processes
  of a launch slow down together. The cause is not known: no other user or Slurm job was on the node, and the system
  journal is not readable. The accepted medians agree with the clean launches of the same case within 3% (DDR chase
  411.8 against 407.6 and 406.0 ns), except the remote DDR read of launch 2 (114.5 against 123.9 and 123.3 GB/s).
- **Node state:** hbm13 was rebooted on 2026-12-21 09:19 into another build of the same kernel version
  (`5.14.0-427.13.1.cresco`, built 2026-12-17; on 13–14 December: `.el9_4`). Memory policy, THP, frequency settings, PL1 and the
  800 MHz uncore minimum are as on 2026-12-14. Anchor 695.2 GB/s (705.1, 695.2, 690.3), 0.993 × gsweep's. The DDR chase
  repeats q6's 13-reader value (0.994 ×), and the contiguous split (0.77 × the anchor) agrees with ghybrid's 40 + 16 (0.76 ×).
- The fetch check stopped on the node's `tuned` profile name, which equals the login alias; the fetch script now writes
  `<site-profile>` on the two lines that name it.
- Ratings on this run alone, 57 predictions: 25 held, 9 partly held, 14 failed, 9 inconclusive (superseded by the pooled ones below).

### gfill repeat (approved by Lucian on 2026-12-21, rule written before it ran)

- Reason: G26's case has 2 accepted launches. Section 4 of TWO_MODES.md forbids rerunning a rejected launch, so **the whole
  block is repeated once**, unchanged (33 launches, same source of cases, order and checks), over SSH as before.
- **Rule, fixed before the data:** both campaigns are listed in `configs/two_modes.json` and pooled. Every accepted launch of
  either counts, a case's value is the median over all of them, and G26–G34 are rated on the pooled values with the frozen
  ranges and code. No launch is dropped for its value, and the block is not run a third time, whatever the outcome.
- **Run** (rule committed at 23:00:22, `6a638f11`): over SSH, 23:00:36–23:10:40, `COMPLETED`, 33/33 launches accepted, same
  kernel as the first run. One window of launch 23 (interleave, THP off) is 11% off its median; no late start.
- **Agreement:** the medians of the two runs differ by less than 1% in every case. The HBM chase beside 55 readers gives
  180.0, 179.7 and 179.4 ns (first run 180.4, 179.5); the anchor 692.7 GB/s (first run 695.2).
- **Pooled results** (`q12.csv`; SNC4_FINDINGS §§1, 2, 4, 6): G26 is now rated and held (180 ns, 5 launches). No other verdict
  changed. Totals for 57 predictions: 26 held, 9 partly held, 14 failed, 8 inconclusive.

## Jobs

All on cresco8-hbm13, exclusive, times from `sacct` (2026-12-13, local time). Staged from `hw-bench-stage` at `6c5eced`
(q-blocks) and `hw-bench-gstage` at `65a670a` (gap blocks) and `9ffc917` (`gddr`) and `faf26de` (`gsweep`) on 2026-12-14. `gfill`
ran over SSH at `ea6c033a` and again at `6a638f11` on 2026-12-21, without a job.

| Job | Block | Campaign | Start–end | Elapsed s | Launches accepted | Note |
| --- | --- | --- | --- | --- | --- | --- |
| 6097260 | smoke | `snc4-twomodes_smoke-20261213T165447Z` | 17:55–17:57 | 129 | 6/6 | timing gate failed (−26%), model recalibrated (D2) |
| 6098016 | smoke rerun | `snc4-twomodes_smoke-20261213T170256Z` | 18:03–18:05 | 130 | 6/6 | gate passed |
| 6098426 | q3a | `snc4-twomodes_q3a-20261213T170631Z` | 18:06–18:32 | 1539 | 90/90 | |
| 6101223 | q3b | `snc4-twomodes_q3b-20261213T173312Z` | 18:33–19:02 | 1738 | 99/99 | |
| 6101232 | q1 | `snc4-twomodes_q1-20261213T180300Z` | 19:03–19:33 | 1805 | 102/102 | |
| 6101239 | q2q5 | `snc4-twomodes_q2q5-20261213T183458Z` | 19:35–19:40 | 307 | 15/15 | |
| 6101240 | q4 | `snc4-twomodes_q4-20261213T184032Z` | 19:40–19:51 | 629 | 21/21 | |
| 6101246 | q6 | `snc4-twomodes_q6-20261213T185207Z` | 19:52–20:14 | 1343 | 57/57 | |
| 6101253 | q7q8 | `snc4-twomodes_q7q8-20261213T191544Z` | 20:15–20:28 | 779 | 45/45 | |
| 6101255 | q9 | `snc4-twomodes_q9-20261213T192922Z` | 20:29–20:35 | 383 | 12/12 | |
| 6101257 | gsmoke | `snc4-twomodes_gsmoke-20261213T193708Z` | 20:37–20:41 | 249 | 6/6 | gap gate passed |
| 6101259 | gtile | `snc4-twomodes_gtile-20261213T194154Z` | 20:42–21:03 | 1272 | 66/66 | |
| 6101264 | gplace | `snc4-twomodes_gplace-20261213T200437Z` | 21:04–21:16 | 681 | 36/36 | |
| 6101267 | ghybrid | `snc4-twomodes_ghybrid-20261213T201714Z` | 21:17–21:29 | 695 | 33/33 | |
| 6113713 | gddr | `snc4-twomodes_gddr-20261214T174117Z` | 2026-12-14 18:41–18:49 | 487 | 24/24 | diagnostic (D6), staged at `9ffc917` |
| 6113718 | gsweep | `snc4-twomodes_gsweep-20261214T182341Z` | 2026-12-14 19:24–20:04 | 2376 | 135/135 | sweep (D7), staged at `faf26de` |
| — (SSH) | gfill | `snc4-twomodes_gfill-20261221T211831Z` | 2026-12-21 22:18–22:29 | 628 | 32/33 | missing reference cells (D8, D9), staged at `ea6c033a` |
| — (SSH) | gfill repeat | `snc4-twomodes_gfill-20261221T220022Z` | 2026-12-21 23:00–23:10 | 604 | 33/33 | approved repeat (D10), staged at `6a638f11` |
| | **total** | 16 jobs and 2 SSH blocks | | **15,774 (4.38 node-h)** | **818/819** | |
