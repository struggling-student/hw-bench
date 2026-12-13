# Two memory modes: Quadrant and SNC4 under one protocol

Status: **predictions frozen, no data.** This document gives the questions, the predictions written before any
two-mode launch ran, and (section 4) the blocks to run in order with their stop conditions. Section 5 evaluates the
predictions once the data exist. A "no" is a valid answer.

## 1. Setup

| | Quadrant node | SNC4 node |
| --- | --- | --- |
| Memory mode | Flat, Quadrant | Flat, SNC4 |
| NUMA nodes | 4: DDR 0/1 with CPUs, HBM 2/3 | 16: DDR 0–7 with CPUs (14 cores each), HBM 8–15 (16 GiB each) |
| A "domain" | the socket (56 cores, one HBM node, one DDR node) | one SNC4 cluster (14 cores, its own HBM node and DDR node) |
| Package limit | PL1 350 W, PL2 420 W, enabled and locked (`docs/NODE14_NOCAP.md`) | read back at the start of every job |
| OS frequency control | none since the December reconfiguration | recorded at the start of every job |

The same launch list runs on both nodes. It is written in **roles** (`src/hwbench/roles.py`): "local HBM of this
domain", "HBM of another tile", "HBM of the other socket", "all HBM nodes of the socket". The roles are resolved
from the topology discovered at the start of each job and never from node numbers: `--membind=2` is socket-0 HBM
under Quadrant but a DDR node under SNC4. Every job checks the mode first and aborts on a mismatch.

Under Quadrant, the per-domain cases run on the socket. The SNC4 domains are the four blocks of 14 consecutive CPUs
(0–13, 14–27, 28–41, 42–55 on socket 0), so the "spread" Quadrant layouts use the **same CPU ids** as the SNC4
domains. Only the memory mode differs. That the 14-CPU blocks are the same tiles on both nodes is an assumption from
the identical part and firmware numbering, recorded with every Quadrant record.

## 2. Questions

| Id | Question | SNC4 launches | Quadrant counterpart |
| --- | --- | --- | --- |
| Q1 | Per-domain and per-socket ceiling | read, Triad and Copy from local HBM and local DDR, 1, 2, 4, 7, 10 and 14 cores on one domain (HBM read and Triad also get 6, 8 and 12 from Q3), and 56 cores (4 × 14) on the socket | the same core counts on one socket (packed), and 56 cores |
| Q2 | Domains in a socket | 1, 2, 3 or 4 domains streaming at once, 14 cores each, each from its own HBM node | the same CPU sets reading the socket HBM node |
| Q3 | **Power operating point** | k = 4, 6, 8, 10, 12, 14 streaming cores per domain on 1–4 domains | the matching totals 16, 24, 32, 40, 48, 56 on one socket, spread and packed |
| Q4 | Locality | one domain's 14 cores reading (a) local HBM, (b) another tile's HBM, (c) the other socket's HBM, (d) the four HBM nodes of the socket page-interleaved, with and without THP; 56 cores interleaved over the four nodes against per-domain first touch | 14 cores and 56 cores reading the socket HBM node (hardware interleave); the closest equivalent of (b) does not exist and is not run |
| Q5 | Two sockets | all 8 domains at once; each socket alone | both sockets at once; each socket alone |
| Q6 | Latency | dependent-load latency to local, cross-tile and cross-socket HBM and DDR, idle and with 0, 4 or 13 streaming neighbours in the domain | local and remote HBM and DDR, with the same neighbour counts on the socket |
| Q7 | Data pattern | random by default; constants and zeros in a few control cells | the same cells |
| Q8 | Uncore box mapping | load one domain at a time; record the per-box HBM and DDR controller counts | not applicable (one domain per socket) |
| Q9 | *(optional)* Hybrid placement | HBM+DDR splits of one domain's 14 cores | the same splits of 14 packed cores |

Every Q3 point records useful GB/s (measured), package W (measured, RAPL), PCU power-clipping fraction (measured),
uncore GHz (measured), core busy MHz (measured, turbostat), controller GB/s (measured, CAS) and controller GB/s per
uncore GHz (derived), and pJ per useful byte (derived: package energy over useful bytes). Controller bytes never
replace useful bytes in a ranking.

## 3. Predictions (frozen before any two-mode data)

Labels: **measured** values are from earlier campaigns of this repository; **derived** values come from the TinyLlama.c
engine's decode speed, not from raw bandwidth; every predicted range is **estimated**. The effect threshold is the
roughly 5% day-to-day level: a difference smaller than that is called "no difference".

Priors used:
- Quadrant, one socket (measured, November search and E7c, 350 W, 100% clipping): HBM read 571 GB/s at 56 cores, 555
  at 52, 524 at 48, 503 at 42, 395 at 28, 225 at 14 (cpus 0–13). Triad 641 and Copy 657 (constants). Triad at
  52/48/42/36/28 cores 638/618/597/525/452 GB/s with the uncore at 1.76/1.83/1.91/2.02/2.17 GHz, all still clipped at
  350 W. DDR read 262 at 56 cores, 268 at 28. Two sockets 1,163.
- Since December the node idles at 167–171 W per package (C1-only idle, no cpufreq driver), against 134–136 W in
  October. Cores that do not stream still use power. A 14-core HBM read (cpus 0–13) already holds the package at 350 W,
  with 8.7% clipping and the uncore at 2.44 GHz (measured, `docs/NODE14_NOCAP.md`).
- SNC4 (derived, engine): local HBM 172–178 GB/s per domain alone, cross-tile 105–134, cross-socket 34–40, all 8 domains
  133–141 per domain, DDR about 65 per domain.

| Id | Prediction | Range (estimated) | Basis | Confidence |
| --- | --- | --- | --- | --- |
| P1a | One SNC4 domain, 14 cores, local HBM read is **at least** the Quadrant read with the same CPUs 0–13 | SNC4 215–265 GB/s against Quadrant 225 | shorter mesh paths lower the latency, and at a fixed number of outstanding lines the rate rises (Little's law); one HBM stack is not the limit at 14 cores | medium |
| P1b | The engine-derived 172–178 GB/s per domain is below the raw read rate | raw read ≥ 1.15 × the derived value | decode does not stream at the read kernel's rate all the time | medium |
| P1c | One SNC4 domain, local DDR read, 14 cores | 55–75 GB/s; Quadrant socket DDR 14 cores 212 | one DDR domain has 2 of 8 channels | medium |
| P2a | Per-socket HBM read with 4 domains × 14 cores on local HBM ≈ Quadrant 56 cores (no difference at 5%) | SNC4 545–615 GB/s against Quadrant 571 | the same 350 W limit, so the same clipped uncore clock, binds both modes | medium |
| P2b | Per-domain rate falls as domains are added (power-shared clock) | 4 domains at once: 0.55–0.75 × one domain alone | E7c: power clipping at ≥ 28 cores; the engine's 133–141 vs 172–178 | medium |
| P3a | **Quadrant: no reduced core count beats the plateau.** No point with 16–48 streaming cores gives more GB/s than 56 cores by ≥ 5%, spread or packed | best of 16–48 ≤ 1.0 × the 56-core rate; 48–52 within 5% | E7c: fewer cores raise the uncore clock but lower concurrency more; still clipped at 28 cores | high |
| P3b | **SNC4: no reduced k beats k = 14 on 4 domains** by ≥ 5% | k = 12 within 5% of k = 14; k ≤ 8 lower by > 15% | same reasoning per domain | medium |
| P3c | While the package is clipped, the lowest pJ per byte coincides with the highest GB/s, because the package power is pinned near 350 W | minimum pJ/B at the GB/s maximum; HBM read at 56 cores, random data, 600–700 pJ per useful byte (socket package energy) | pJ/B = W / (GB/s) at constant W; December 56-core read 631 (constants) and 678 (random) pJ per controller byte | high |
| P3d | The package sits at about 350 W at every tested core count, but clipping is partial at the low end: the operating point moves from "power-limited with the uncore near its 2.5 GHz maximum" (16 cores) to "power-limited with the uncore pulled down" (≥ 32 cores) | clipping ≤ 30% and uncore ≥ 2.3 GHz at 16 cores; clipping ≥ 90% from 32 cores | December 14-core HBM read: 350 W, 8.7% clipping, uncore 2.44 GHz; idle package 167–171 W | medium |
| P3e | Controller GB/s per uncore GHz falls as cores are removed, in both modes | Quadrant 350–375 at 52–56 cores, ≤ 260 at 28–32 | E7c | high |
| P3f | At equal streaming cores per socket and full clipping, SNC4's uncore clock is at least Quadrant's | SNC4 − Quadrant uncore clock 0 to +0.15 GHz | local traffic crosses less of the mesh, so less uncore power per byte | low |
| P4a | Cross-tile HBM read, one domain's 14 cores | 0.60–0.85 × local | SLIT 14 vs 13; engine 105–134 vs 172–178 | medium |
| P4b | Cross-socket HBM read, one domain's 14 cores | 0.15–0.35 × local | UPI; engine 34–40 | medium |
| P4c | One domain reading the 4 HBM nodes of its socket page-interleaved | between cross-tile and local: 0.70–0.95 × local | three quarters of the pages are cross-tile | medium |
| P4d | THP on vs off for page-interleaved reads | no difference (< 5%) | sequential streaming hides TLB misses | medium |
| P4e | 56 cores per-domain first touch ≥ 56 cores OS interleave over the 4 HBM nodes | first touch 1.05–1.25 × interleave | 75% cross-tile traffic under interleave | medium |
| P4f | SNC4 OS page interleave (56 cores) is **below** Quadrant's hardware interleave (56 cores) | 0.80–0.97 × Quadrant | page-granular interleave loses locality without the hardware's fine-grained spread | medium |
| P5 | Two sockets = 2 × one socket within 5%, in both modes | SNC4 8 domains 1,080–1,230 GB/s; Quadrant 1,100–1,200 | measured: Quadrant 1,163 vs 2 × 571 | high |
| P6a | Idle dependent-load latency, SNC4 local HBM below Quadrant local HBM | SNC4 5–20 ns lower | shorter mesh path | medium |
| P6b | Latency order local < cross-tile < cross-socket, HBM and DDR | cross-tile +5–25 ns over local; cross-socket +60–120 ns | SLIT | high |
| P6c | 13 streaming neighbours raise local HBM latency by 1.3–2.0 × idle in both modes | | Quadrant measured 139 → 209 ns at 56 loaded cores | low |
| P7 | Random data delivers less than constants, in both modes | 3–12% lower | E6: the pattern changes power and therefore the uncore clock | medium |
| P8 | Each SNC4 domain's HBM traffic lands on its own group of 8 of the socket's 32 HBM boxes, and its DDR traffic on 2 of the 8 IMCs | ≥ 90% of the domain's controller bytes in its group | one HBM stack and two DDR channels per domain | medium |

**The main question, in one sentence.** The prediction is **no**: under the locked 350 W limit, no reduced number of
streaming cores, per domain or per socket, in either mode, beats the full-core plateau by more than the 5% threshold
in GB/s or in pJ per byte. The useful answer is where the plateau starts (predicted 48–52 cores per socket, k = 12
per domain): the cores above that can do other work without costing bandwidth.

### 3.1 SNC4 gap blocks: questions and predictions (2026-12-13, frozen before any gap block runs)

Written after the two SNC4 smoke blocks of 2026-12-13 (`snc4-twomodes_smoke-20261213T165447Z`, `…T170256Z`) and
before any other block's data. The gap blocks run on the SNC4 node only (`docs/SNC4_CAMPAIGN_LOG.md` says why each
exists). Priors from the smoke blocks (measured, single launches): 56-core anchor 704–705 GB/s, one domain local
HBM 223–224, cross-tile (index + 1) 143, page interleave over the socket's 4 HBM nodes 192, idle local HBM chase
127 ns. Every range is **estimated**; the 5% threshold applies.

| Id | Question | Launches (block) |
| --- | --- | --- |
| Q1b | Does the per-domain ceiling hold on the other socket? | 14 cores of each socket-1 domain on its local HBM (`gtile`) |
| Q4b | Does the cross-tile penalty depend on which tile? | 14 cores of each socket-0 domain reading each other tile's HBM; 4 domains reading tile + 1 and tile + 2 at once (`gtile`) |
| Q6b | Does cross-tile latency depend on which tile? | idle chase from domain 0 to the HBM and DDR of tiles + 2 and + 3 (`gtile`) |
| Q10 | What does each software placement give, for one domain and for one process on the whole socket? | membind over local DDR + HBM, page interleave over local HBM + DDR; one 56-thread process with first touch over the 4 HBM nodes, bound to one HBM node, or left to the OS default; one 112-thread process over both sockets (`gplace`) |
| Q11 | What happens beyond 16 GiB of HBM per domain? | 14 cores, `--preferred` local HBM with spill at 12, 20, 28 GiB; membind over local + next-tile HBM at 20 GiB; 56-thread first touch at 48 GiB (`gplace`) |
| Q9b | Does concurrent HBM + DDR reading beat HBM only, per domain and per socket? | h of 14 cores per domain on local HBM, 14 − h on local DDR: h = 12, 13 on one domain; h = 7, 10, 12, 13 on all four domains (`ghybrid`) |

| Id | Prediction | Range (estimated) | Basis | Confidence |
| --- | --- | --- | --- | --- |
| G1 | Socket-1 domains read like socket-0 domains | each within 5% of s0d0 (223 GB/s) | identical tiles | high |
| G2 | The cross-tile read rate depends on the pair of tiles: max / min over the 12 ordered pairs ≥ 1.10 | 0.55–0.75 × local for each pair | SLIT is flat (14), but tiles sit at different mesh distances; the engine data of 9 Dec ranked the three tiles 0.77 / 0.64 / 0.60 (derived) | low |
| G3 | Cross-tile idle latency (tiles + 2, + 3) | +5–25 ns over local HBM for every tile, the tiles within 10 ns of each other | as P6b | medium |
| G4 | 4 domains × 14 cores all reading a cross tile at once | 0.55–0.80 × the all-local anchor (≈ 390–565 GB/s) | every byte crosses the mesh: more uncore power per byte under the 350 W limit | medium |
| G5 | membind over the domain's own DDR + HBM nodes puts the pages on DDR | ≥ 95% of pages on the DDR node; rate within 5% of the local DDR read | MPOL_BIND allocates from the nearest allowed node, the CPUs' own DDR node | high |
| G6 | Page interleave over the domain's HBM + DDR | 0.45–0.65 × local HBM | half the pages behind 2 DDR channels | medium |
| G7 | Capacity spill, one domain: 12 GiB fits; 20 and 28 GiB spill to DDR | 12 GiB within 5% of local; 20 GiB 0.80–0.95 ×; 28 GiB 0.65–0.85 × | the threads whose arrays spill read DDR | medium |
| G8 | membind over local + next-tile HBM, 20 GiB | 0.85–0.97 × local | local node first, about 4 GiB on the next tile | medium |
| G9 | One 56-thread process, first touch over the socket's 4 HBM nodes | within 5% of the 4-process anchor; pages within 5% of a quarter per node | each thread first-touches its own array on its own tile's HBM | high |
| G10 | One 56-thread process bound to one HBM node | 250–400 GB/s | one stack serves the socket; three quarters of the cores read across tiles | low |
| G11 | One 56-thread process with the OS default (no memory policy): the pages land on DDR | 0.30–0.40 × the anchor | default local allocation goes to the CPUs' own (DDR) nodes | high |
| G12 | One 112-thread process, first touch over all 8 HBM nodes | 1.90–2.05 × the 56-thread one (G9) | independent sockets (P5) | medium |
| G13 | 56-thread first touch at 48 GiB (12 GiB per HBM node) | within 5% of the 8 GiB case | capacity, not rate, changes | medium |
| G14 | Hybrid, one domain, h = 12 and 13 | 0.90–1.00 × the HBM-only domain | 14 cores are concurrency-limited; a DDR core moves fewer bytes than an HBM core | medium |
| G15 | **Hybrid on the whole socket**: no split beats the HBM-only anchor by ≥ 5% | best of h = 7, 10, 12, 13: 0.90–1.05 × anchor; h = 7 below 0.85 × | the socket is clipped at 350 W with 56 HBM cores; DDR traffic also costs package power | low |

### 3.2 Diagnostic Q1c: the one-domain DDR read step (2026-12-13 19:45, frozen before `ghybrid` runs)

**Q1c.** Block `q1` measured the one-domain DDR read at 19.4 / 37.4 / 39.8 / 68.2 GB/s for k = 1 / 2 / 4 / 7 cores
(measured, 3 launches each, spread < 1%). Four cores barely beat two. Copy and Triad scale from k = 2 to 4. Where is
the step, and does it depend on the physical page layout? This is a labelled diagnostic added to `ghybrid` after the
data: k = 3, 5, 6 on one domain's local DDR, and k = 4 with THP off. No new mechanism.

| Id | Prediction | Range (estimated) | Basis | Confidence |
| --- | --- | --- | --- | --- |
| G16 | The per-core rate drops between k = 2 and k = 4, and from k = 4 each core adds about 10 GB/s until the domain's 2 channels saturate | k = 3: 37–45 GB/s; k = 5: 45–56; k = 6: 54–66 | Little's law with about 34 lines in flight per core: 18.7 GB/s per core at k ≤ 2 (about 116 ns), 9.7–10 GB/s per core at k = 4 and 7 (about 220 ns); saturation near 68 GB/s | low |
| G17 | The step does not depend on the page size | k = 4 with THP off within 5% of q1's 39.8 GB/s | channel interleave is finer than a 4 KiB page, so 2 MiB pages change no channel's share | low |

## 4. Blocks, in order, with stop conditions

Each block is one exclusive Slurm job per node (`scripts/submit_two_modes.sh MODE BLOCK`), and Lucian approves blocks one
at a time. The same block runs on both nodes before the next block starts, so each question has same-week data in
both modes. Every launch is listed with its CPUs, nodes, policy, pattern and estimate in
[`two_modes_dry_run.txt`](two_modes_dry_run.txt), which `scripts/two_modes_dry_run.sh` regenerates. The estimates are
**estimated**: the smoke block gives the first measured timings. Each job's limit is about 3 × its estimate plus 15 min.

| # | Block | Questions | Launches SNC4 / Quadrant | Estimate, min (SNC4 / Quadrant) | Gate to the next block |
| --- | --- | --- | --- | --- | --- |
| 0 | `smoke` | mode check, tools, one launch per mechanism (anchor, 1-domain read, idle chase, cross-tile, interleave residency, per-box counters) | 6 / 5 | 5.2 / 4.8 | every launch accepted on both nodes; the measured launch times are within 25% of the estimate |
| 1 | `q3a` | Q3 read: the power operating point | 90 / 90 | 35.0 / 35.0 | no stop |
| 2 | `q3b` | Q3 Triad, packed layouts, DDR controls | 99 / 99 | 38.2 / 38.2 | no stop |
| 3 | `q1` | Q1 ceilings: read, Triad and Copy on HBM and DDR | 102 / 102 | 39.7 / 39.7 | no stop |
| 4 | `q2q5` | Q2 domains in a socket, Q5 two sockets | 15 / 15 | 8.3 / 8.3 | no stop |
| 5 | `q4` | Q4 locality, interleave and THP | 21 / 18 | 10.4 / 9.4 | no stop |
| 6 | `q6` | Q6 latency, idle and loaded | 57 / 39 | 25.8 / 18.6 | no stop |
| 7 | `q7q8` | Q7 data-pattern controls, Q8 uncore box mapping | 45 / 45 | 19.4 / 19.4 | no stop |
| 8 | `q9` | *(optional)* hybrid HBM+DDR splits | 12 / 12 | 7.3 / 7.3 | — |

Blocks 0–7 total about 182 min on SNC4 and 173 min on Quadrant, excluding queue time and the idle wait of up to 10 min
per job. A configuration that repeats one already run in an earlier block is not launched again: it refers to that
launch (`same_as`). The one deliberate repeat is the **drift anchor**, the 56-core HBM read on socket 0, which opens every
block, so drift between blocks and days is measured against the 5% threshold (notebook 08, section 9b).
SNC4 jobs wait for the TinyLlama.c gate job (`--dependency=afterany`), or start after it has left the queue.

**Stop conditions, in every block.** The block stops, records why (`STOPPED`, `ABORT_THERMAL` or `FAILED`, with the node
state at the end), and the next block is not submitted until Lucian has read the reason:
- package temperature at or above min(77 °C, TjMax − 5 °C), from the per-second watchdog, or PCU thermal-limit cycles in a
  steady window;
- the mode check fails (the node is not Flat with the expected NUMA mode, 56 cores per socket, SMT off);
- a Slurm job other than this one appears on the node;
- the node is not idle (load ≥ 0.5) after 10 minutes;
- in `smoke`, one rejected or failed launch (a residency or window failure there is a design error);
- in any other block, the third rejected or failed launch. Rejected launches are kept with their reason and are never
  rerun to improve a result.

A missing tool (for example perf on the SNC4 node) does not stop a block: the launch runs, `tools_missing` records it,
and the quantities that need that tool are reported as unavailable for that mode.

### 4.1 First submissions (after Lucian approves `smoke`)

From the repository, with the private environment file sourced (it sets `HW_BENCH_LOGIN_ALIAS`,
`HW_BENCH_REMOTE_ROOT`, `HW_BENCH_RESULTS_ROOT`, `HW_BENCH_SLURM_ACCOUNT`, `HW_BENCH_QUADRANT_NODE` and
`HW_BENCH_SNC4_NODE`) and the SSH master up. `ssh -O check` is the first thing the script runs.

```bash
bash scripts/submit_two_modes.sh --print quadrant smoke   # shows the exact commands, runs nothing
bash scripts/submit_two_modes.sh quadrant smoke
HW_BENCH_SNC4_AFTER_JOB=<gate job id> bash scripts/submit_two_modes.sh --print snc4 smoke
HW_BENCH_SNC4_AFTER_JOB=<gate job id> bash scripts/submit_two_modes.sh snc4 smoke
```

Once the gate job has left the queue, `HW_BENCH_SNC4_GATE_CLEARED=1` replaces `HW_BENCH_SNC4_AFTER_JOB`. When a block
has ended, `bash scripts/fetch_two_modes.sh <campaign id>` copies it into `data/raw/two_modes/`, replaces the cluster
path prefixes, scrubs it and checks the result. The campaign id then goes into `configs/two_modes.json` under its mode.

### 4.2 SNC4 gap blocks

Four more blocks follow block 8 on the SNC4 node only. Under Quadrant every one of their cases is n/a and the scripts
refuse them for that node. Each opens with the drift anchor. `gsmoke` has the smoke block's stop rule: one rejected or
failed launch stops it. Their launches are the second part of [`two_modes_dry_run.txt`](two_modes_dry_run.txt). Their
questions are not part of the frozen predictions in section 3.

| # | Block | Questions | Launches | Estimate, min | Gate to the next block |
| --- | --- | --- | --- | --- | --- |
| 9 | `gsmoke` | one launch per new mechanism: the `tile2_hbm` role, `firsttouch_bind`, `local`, membind over `local_both`, `preferred_spill` | 6 | 2.6 | every launch accepted |
| 10 | `gtile` | Q4b cross-tile read from each socket-0 domain to the tiles 1, 2 and 3 further on, and the whole socket crossing tiles; Q6b idle latency to tiles 2 and 3; Q1b the four domains of socket 1 | 66 | 19.1 | no stop |
| 11 | `gplace` | Q10 software placement: membind and page interleave over a domain's DDR and HBM; one 56-thread process first-touched over the 4 HBM nodes, bound to one HBM node, or with no policy; one 112-thread process over all 8 HBM nodes. Q11 capacity: preferred local HBM at 12, 20 and 28 GiB, 20 GiB bound to two HBM nodes, 48 GiB first-touched | 36 | 10.5 | no stop |
| 12 | `ghybrid` | Q9b concurrent HBM and DDR readers: h = 12, 13 HBM cores of 14 on one domain, h = 7, 10, 12, 13 on all four | 21 | 6.5 | — |

New placement policies (`src/hwbench/groups.py`): `firsttouch_bind` is one multi-domain process with `--membind` to
several nodes, and its pages must be spread over them. `local` passes no memory flag (the OS default), so the pages
must lie on the nodes of the process's CPUs. `preferred_spill` is `--preferred` to the first of its nodes, and any
split over the listed nodes is accepted. Its spill set is the local HBM node, the socket's other HBM nodes and the
local DDR node, because the kernel falls back from a CPU-less HBM node to the other HBM nodes (distance 14) before the
local DDR node (13, plus one for a node with CPUs and one for a lower-numbered node).

## 5. Evaluation

After the data.
