# Two memory modes: Quadrant and SNC4 under one protocol

Status: **SNC4 data in, evaluated in section 5** (2026-12-13); predictions in sections 3, 3.1 and 3.2 unchanged
since they were frozen. Section 3.3 (diagnostic `gddr`, 2026-12-14) frozen before its block ran; evaluated in section 5 too. Section 3.4
(sweep `gsweep`, 2026-12-14) frozen before its block ran; evaluated in section 5 too. Section 3.5 (block `gfill`, 2026-12-21) frozen before its block ran; evaluated in section 5 too. This document gives the questions, the predictions written before the data they
rate (section 3 before any two-mode launch; 3.1 after the smoke data and 3.2 after the q1 data, see 5.6), and (section 4) the blocks to run in order with their stop conditions. Section 5 evaluates the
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

### 3.3 Diagnostic Q1d: what lifts four DDR readers (2026-12-14 18:40, frozen before `gddr` runs)

**Q1d.** Four cores reading one domain's local DDR give 39.6–39.8 GB/s on CPUs 0–3 (q1, q3b, ghybrid with THP off;
measured, 3 launches each). The same four readers on CPUs 1–4 next to a dependent-load chase on CPU 0 read 56.1 GB/s
(q6, measured; 56.3 at the controller), more than five readers on CPUs 0–4 (52.4, ghybrid). Readers on CPUs 1–4 and a
chase on the tile neighbour's DDR read 51.8 GB/s (q6). Four DDR readers on CPUs 10–13 next to ten HBM readers on
CPUs 0–9 read 39.1 GB/s (q9). The uncore clock is 2.48–2.50 GHz in every one of these launches and the package is not
clipped. So uncore frequency scaling does not explain the difference, and the controller counters rule out a
reporting artefact. Section 3.2's question is still open: is the 39.8 a property of four readers, or of where they run
and what runs next to them? This is a labelled diagnostic block `gddr` (SNC4 only, after the campaign). All its
cases run on s0d0's local DDR with 4 readers. It repeats the q1 case (CPUs 0–3, alone) and the q6 case (CPUs 1–4,
chase on CPU 0) as same-day controls (`control_of`). Its new cases are:
- 4 readers on CPUs 1–4, alone;
- 4 readers on CPUs 10–13, alone;
- 4 readers on CPUs 0–3, with a local-DDR chase on CPU 4;
- 4 readers on CPUs 1–4, with a chase on CPU 0 reading the domain's HBM;
- 4 readers on CPUs 0–3, with a chase on CPU 14 reading s0d1's own DDR.

All ratios are to the in-block 0–3 control. Verdicts follow section 5.1:
- G18 has its range as its statement, so it is held or failed.
- G19–G21 are partly held when the statement holds and a range is missed.

| Id | Prediction | Range (estimated) | Basis | Confidence |
| --- | --- | --- | --- | --- |
| G18 | **Placement does not lift the readers**: 4 readers alone on CPUs 1–4 or 10–13 read what they read on CPUs 0–3 | 1–4 alone and 10–13 alone each 0.95–1.05 × the 0–3 control | the first four cores of every socket-0 domain read 39.7 (q3b); CPUs 10–13 read 39.1 next to HBM readers (q9) | medium |
| G19 | **A chase on the readers' own DDR lifts them by at least 20%, wherever it sits** | q6 control (1–4, chase on CPU 0) 1.30–1.50 ×; 0–3 with a chase on CPU 4 1.20–1.50 × | q6: 56.1 local and 51.8 cross-tile against 39.8; a lift that comes only with a DDR chase | low |
| G20 | **A chase on HBM does not lift DDR readers** | 1–4 with an HBM chase on CPU 0: 0.95–1.05 × 1–4 alone | q9: ten HBM readers next to four DDR readers left them at 39.1 | low |
| G21 | **A chase on another domain's DDR does not lift them** | 0–3 with a chase on CPU 14 (s0d1's DDR): 0.95–1.05 × the 0–3 control | q3b: four domains each with four DDR readers read 39.7 each; no domain lifted another | medium |

### 3.4 Sweep Q1e: which CPU sets reach the DDR cap (2026-12-14 19:21, frozen before `gsweep` runs)

**Q1e.** `gddr` showed that 4 readers on s0d0's local DDR read 39.6 GB/s on CPUs 0–3 and 39.7 on CPUs 10–13, but
56.6 on CPUs 1–4, and that a chase beside them changes nothing (§5, G18–G21). CPUs 0, 1 and 2 read 39.7 GB/s together
(ghybrid), as much as 0–3. One reader on CPU 0 reads 19.4 GB/s and two on CPUs 0–1 read 37.4 (q1). Four HBM readers
read the same on 0–3 and 1–4. Which CPU sets are held near 40 GB/s, and is the pattern the same in other domains?
This is a labelled sweep block, `gsweep` (SNC4 only; the Quadrant node is unavailable). It runs one process per case
with 2 GiB on the domain's local DDR, as q1. Its cases:
- on s0d0: each of CPUs 0–13 alone; every 3 consecutive CPUs (0–2 … 11–13); every 4 consecutive CPUs
  (0–3 … 10–13);
- on s0d0, no prediction, recorded for the pattern: CPUs 0, 2, 4, 6; CPUs 1, 3, 5, 7; CPUs 0, 4, 8, 12;
- on s0d1 and s1d0: the domain's first four CPUs and the four from its second.

Five cases repeat earlier launches as same-day controls (`control_of`): CPU 0 alone (q1), 0–2 (ghybrid), 0–3 (q1),
1–4 and 10–13 (gddr). Pairs are not run: CPUs 0–1 already read twice one CPU, so a cap shows only from 3 readers.
Verdicts follow section 5.1. G22, G23 and G25 carry their range as their statement, so they are held or failed.

| Id | Prediction | Range (estimated) | Basis | Confidence |
| --- | --- | --- | --- | --- |
| G22 | **One reader reads the same on every CPU of the domain** | each of CPUs 0–13 alone 0.95–1.05 × CPU 0 alone | one reader is limited by its own lines in flight, not by the path; q1's CPU 0 reads 19.4 | medium |
| G23 | **Four consecutive readers fall into two classes, capped near 40 GB/s or open above 50** | each of the 11 windows ≤ 42 or ≥ 52 GB/s, at least 2 in each class | 0–3 and 10–13 at 39.6–39.7 against 1–4 at 56.6; nothing measured between | low |
| G24 | **The one-CPU shift repeats in other domains: the four CPUs from the domain's second read more than its first four** | s0d1 and s1d0: 1.30–1.50 × the domain's first four | the first four CPUs of every socket-0 domain read 39.7 (q3b); the domains share one layout | low |
| G25 | **Three readers are enough to reach the cap: every capped window of four contains a capped window of three** | each 4-CPU window ≤ 42 GB/s contains a 3-CPU window ≤ 42 GB/s | CPUs 0–2 read 39.7, as 0–3 | medium |

### 3.5 Q12: the reference cells no block has measured (2026-12-21, frozen before `gfill` runs)

**Q12.** The thesis compares Quadrant and SNC4 in one reference table. Five of its SNC4 cells have no measurement: the
latency of a chase beside 55 streaming cores (q6 stops at the domain's own 13), the whole socket reading the other
socket (q4 has one domain), one process interleaved over both sockets' HBM, and the 42 HBM + 14 DDR split on one and on
both sockets (ghybrid has 40 + 16 and 48 + 8). `gfill` (SNC4 only, on hbm13) measures them, each in the configuration
of its Quadrant counterpart:
- a chase on CPU 0's local HBM or DDR beside CPUs 1–55 streaming the same tier, each from its own domain's node;
- socket 0's 56 cores reading socket 1's HBM, and its DDR, domain by domain; and 16 cores, 4 per domain, reading its
  HBM, because Quadrant peaks at 14–28 threads and one SNC4 domain reaches only one remote node;
- one 112-thread process with 16 GiB page-interleaved over HBM nodes 8–15, THP on and off;
- 42 HBM + 14 DDR readers on the CPUs of the Quadrant search's best split, where every fourth CPU of the socket reads
  DDR (`striped`: 3 or 4 per domain); the same counts on each domain's last CPUs (`contiguous`), since gsweep showed
  that the CPU set decides the DDR rate; and the striped split on both sockets.

The node is drained in Slurm, so the block runs over SSH (`submit_two_modes.sh --ssh`, launch method `ssh_drained`).
It keeps every check of the earlier blocks and adds one: the node must stay drained. The Quadrant values come from hbm14,
the other node, so no prediction rates the mode. Verdicts follow section 5.1.

| Id | Prediction | Range (estimated) | Basis | Confidence |
| --- | --- | --- | --- | --- |
| G26 | **A chase on local HBM beside 55 HBM readers waits longer than beside its own domain's 13, and less than the Quadrant 209 ns** | 165–205 ns | 13 neighbours give 161 ns with the uncore at 2.46 GHz; 55 clip the package at 350 W (uncore about 1.7 GHz), while the HBM node of the chase still serves only its own 13 | medium |
| G27 | **A chase on local DDR beside 55 DDR readers waits as long as beside its own domain's 13** | 0.95–1.10 × the 13-neighbour 410 ns | the domain's two channels are already full at 13 readers; the other domains use their own channels | medium |
| G28 | **56 cores read the other socket's HBM at a small fraction of the local rate, as in Quadrant** | 35–65 GB/s | Quadrant 46.5 (November search 50–60); one SNC4 domain already reads 40.4 | medium |
| G29 | **56 cores read the other socket's DDR faster than its HBM** | 100–130 GB/s | Quadrant 123, the same inter-socket links; one SNC4 domain reads 60 beside a chase, four reach four remote nodes | medium |
| G30 | **16 cores over the four domains read the other socket's HBM faster than all 56** | 80–120 GB/s | Quadrant reads 112 at 14 threads and 46.5 at 56; 4 cores of one SNC4 domain read 34 beside a chase | low |
| G31 | **One 112-thread process interleaved over all 8 HBM nodes loses most of the two-socket rate, whatever the page size** | THP on and off each 200–300 GB/s | Quadrant 254: half of the pages are on the other socket, and the slowest path sets the rate | medium |
| G32 | **The striped 42 HBM + 14 DDR split does not beat 56 HBM readers** | 0.75–0.95 × the block's anchor | 40 + 16 reads 0.76 and 48 + 8 0.96 (ghybrid, contiguous); in Quadrant the striped split reads 1.03 × | medium |
| G33 | **At 42 + 14, striped DDR readers give a higher total than contiguous ones** | striped 1.03–1.25 × contiguous | contiguous readers sit in one CPU group and are capped near 40 GB/s per domain, striped ones are not (gsweep); under the package limit the extra DDR traffic may cost HBM rate | low |
| G34 | **The striped split adds up over two sockets** | 1.90–2.05 × one socket | HBM-only reads 1.98 × over two sockets (gplace, q5) | high |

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

Four more blocks follow block 8 on the SNC4 node only, and the diagnostic `gddr` and the sweep `gsweep` after them
(added 2026-12-14). Under Quadrant every one of their cases is n/a and the scripts
refuse them for that node. Each opens with the drift anchor. `gsmoke` has the smoke block's stop rule: one rejected or
failed launch stops it. Their launches are the second part of [`two_modes_dry_run.txt`](two_modes_dry_run.txt). Their
questions are not part of the frozen predictions in section 3.

| # | Block | Questions | Launches | Estimate, min | Gate to the next block |
| --- | --- | --- | --- | --- | --- |
| 9 | `gsmoke` | one launch per new mechanism: the `tile2_hbm` role, `firsttouch_bind`, `local`, membind over `local_both`, `preferred_spill` | 6 | 2.6 | every launch accepted |
| 10 | `gtile` | Q4b cross-tile read from each socket-0 domain to the tiles 1, 2 and 3 further on, and the whole socket crossing tiles; Q6b idle latency to tiles 2 and 3; Q1b the four domains of socket 1 | 66 | 19.1 | no stop |
| 11 | `gplace` | Q10 software placement: membind and page interleave over a domain's DDR and HBM; one 56-thread process first-touched over the 4 HBM nodes, bound to one HBM node, or with no policy; one 112-thread process over all 8 HBM nodes. Q11 capacity: preferred local HBM at 12, 20 and 28 GiB, 20 GiB bound to two HBM nodes, 48 GiB first-touched | 36 | 10.5 | no stop |
| 12 | `ghybrid` | Q9b concurrent HBM and DDR readers: h = 12, 13 HBM cores of 14 on one domain, h = 7, 10, 12, 13 on all four | 21 | 6.5 | — |
| 13 | `gddr` | Q1d diagnostic (§3.3, added 2026-12-14): 4 DDR readers on s0d0 by CPU set and by the chase next to them; two same-day controls | 24 | 8.2 | — |
| 14 | `gsweep` | Q1e sweep (§3.4, added 2026-12-14): one domain's local DDR read by CPU set, 1, 3 and 4 readers, and the shifted four in two other domains; five same-day controls | 135 | 36.1 | — |
| 15 | `gfill` | Q12 (§3.5, added 2026-12-21): the reference cells no block had measured: loaded latency beside 55 cores, 56 cores on the other socket, 112 threads interleaved, the 42 + 14 split | 33 | 10.1 | — |

New placement policies (`src/hwbench/groups.py`): `firsttouch_bind` is one multi-domain process with `--membind` to
several nodes, and its pages must be spread over them. `local` passes no memory flag (the OS default), so the pages
must lie on the nodes of the process's CPUs. `preferred_spill` is `--preferred` to the first of its nodes, and any
split over the listed nodes is accepted. Its spill set is the local HBM node, the socket's other HBM nodes and the
local DDR node, because the kernel falls back from a CPU-less HBM node to the other HBM nodes (distance 14) before the
local DDR node (13, plus one for a node with CPUs and one for a lower-numbered node).

## 5. Evaluation

Written after the data, from `data/processed/two_modes/predictions.csv` (notebook 08 at `08c97273`). Sections 3 and
3.1–3.5 are unchanged. SNC4 data: the blocks on cresco8-hbm13 listed in `configs/two_modes.json`, 8 measurement
blocks and 3 gap blocks of 2026-12-13 and the `gddr` diagnostic and `gsweep` sweep of 2026-12-14, and `gfill` of 2026-12-21, run twice (801 result
launches, 800 accepted; the drift anchor stayed within ±1.1% of its median, 694–702 GB/s over the 14 blocks). No
Quadrant block ran (deviation D1 in `SNC4_CAMPAIGN_LOG.md`): every Quadrant half is rated against the reference table
`analysis/two_modes/quadrant_reference.csv` (cresco8-hbm14, October–December), or not at all.

### 5.1 How the verdicts are read

- **held**: the statement and its frozen range both hold. **partly held**: the statement holds and the frozen range
  is missed; the size of the miss is given. **failed**: the statement fails, including a number written into the
  statement itself (G16's "about 10", P6c's rise). **inconclusive**: the data cannot decide it.
- A prediction that names both modes fails when either half fails and holds only when both hold; with a Quadrant half
  that has no same-protocol data, or a reference of fewer than 3 launches, it is inconclusive, and its SNC4 half is
  given in brackets.
- Within SNC4, a difference under 5% is "no difference". Across modes every Quadrant reference is from another node
  (hbm14), so no cross-mode result is rated on the mode, whether it shows a difference or none: such predictions are
  inconclusive (P1a, P4f, P6a). A split of the clipped ratios into clock × bytes per uncore cycle × byte accounting
  is kept in notebook 08 as a description only, with a ±4% resolution: the two sockets of hbm13 differ by up to 11%
  per uncore cycle within one mode (`socket_spread.csv`), and one case moves about 3.5% with die temperature.

### 5.2 Totals

57 predictions: 26 held, 9 partly held, 14 failed, 8 inconclusive.
Frozen campaign predictions P1a–P8: 6 held, 5 partly held, 4 failed, 8 inconclusive.
Gap predictions G1–G34: 20 held, 4 partly held, 10 failed, 0 inconclusive.

### 5.3 Campaign predictions (section 3)

| Id | Verdict | Measured | Why |
| --- | --- | --- | --- |
| P1a | inconclusive | SNC4 222 GB/s vs Quadrant reference 225 GB/s (flat-bandwidth-search-20261101T112108Z, 2026-11-01); ratio 0.989; no difference (within 5%); factors (a description, none attributed) clock 0.979 × per GHz 1.012 × bytes 0.998 | SNC4 half held: SNC4 222 GB/s inside the frozen 215–265; can't separate mode from node: Quadrant on hbm14, SNC4 on hbm13, so neither a difference nor a 'no difference' across the nodes is separable from the node |
| P1b | held | SNC4 raw read 222 [219–225] GB/s = 1.27 × 175 (derived 172–178) | the raw rate exceeds the derived 172–178 by more than 5% |
| P1c | held | SNC4 67 [66–67] GB/s | inside 55–75 GB/s |
| P2a | **failed** | SNC4 691 GB/s vs Quadrant reference 571 GB/s (flat-bandwidth-search-20261101T112108Z, 2026-11-01); ratio 1.210; SNC4 higher (× 1.210, beyond the 9.7% Quadrant campaign spread); can't separate mode from node; factors (a description, none attributed) clock 1.079 × per GHz 1.119 × bytes 1.002 | SNC4 691 outside the frozen 545–615; the 1.21× over Quadrant is not separable from the node |
| P2b | **partly held** | per domain 173 GB/s with 4 domains vs 222 alone; ratio 0.777 | the per-domain rate falls by more than 5%; frozen range missed: 0.777 is 0.027 above 0.550–0.750 |
| P3a | inconclusive | — | Quadrant-only: needs a Quadrant Q3 block on the same protocol (the reference rows are the November search and E7c values this prediction was built from) |
| P3b | **partly held** | ratio to k = 14 (691 GB/s): k=4: 0.428, k=6: 0.609, k=8: 0.749, k=10: 0.830, k=12: 0.921 | no reduced k beats k = 14 by 5%; frozen range missed: k = 12 at 0.921, 0.029 beyond the ±5% band |
| P3c | **partly held** | SNC4: max GB/s q3_read_hbm_k14_d4_spread_random at 526 pJ/B, min pJ/B q3_read_hbm_k14_d4_spread_random 526; 56 cores 526 pJ/B (socket-0 package) | SNC4 only (the statement names no mode); minimum pJ/B at the GB/s maximum; frozen range missed: 526 pJ/B is 74 pJ/B below 600–700 pJ/B |
| P3d | **partly held** | SNC4 read: package 339–363 W at 16–56 cores; 16 cores clip 1%, uncore 2.47 GHz; ≥ 32 cores uncore 1.74–2.03 GHz, clip ≥ 86%. Clipping at 32 cores: read packed 32 86% [83%–88%], read spread 4 × 8 94% [91%–95%], triad packed 32 96% [95%–97%], triad spread 4 × 8 98% [96%–98%] | rated on the read, SNC4 only (the statement names no mode): package near 350 W, uncore near its maximum at 16 cores and pulled down from 32; frozen range missed: read t32_packed (32 cores) clips 86%, 4.5% short of 90% |
| P3e | inconclusive | SNC4: 395 at 56 cores, 30 at 4 | SNC4 half held: falls by more than 5%; but it compares the clipped 56-core point (clip 100%) with the unclipped 4-core point (clip 0%), so the fall mixes the core count with the power limit; the Quadrant half needs a Quadrant block (the reference holds only the prior it was built from) |
| P3f | inconclusive | q3_read_hbm_k14_d3_spread_random: 1.93 vs 1.81 GHz (+0.12); q3_read_hbm_k14_d4_spread_random: 1.74 vs 1.61 GHz (+0.13); q3_read_hbm_t40_packed_random: 1.96 vs 1.81 GHz (+0.15); q4_read_hbm_interleave_k56_s0_thpon_random: 1.80 vs 1.61 GHz (+0.19); q5_read_hbm_k14_d8_random: 1.74 vs 1.64 GHz (+0.10); q5_read_hbm_k14_s1_random: 1.82 vs 1.65 GHz (+0.17) | can't separate mode from node: the SNC4 − Quadrant uncore clock is the clock factor of the node confound (Quadrant on hbm14, SNC4 on hbm13), and now neither can the per-GHz factor be separated from the node: the two sockets of hbm13 differ by up to 11% in controller GB/s per uncore GHz (socket_spread) |
| P4a | held | cross-tile 143 [142–144] GB/s vs local 222 [219–225] GB/s; ratio 0.643 | inside the range |
| P4b | held | cross-socket 40 [40–41] GB/s vs local 222 [219–225] GB/s; ratio 0.182 | inside the range |
| P4c | held | interleaved 191 [189–192] GB/s = 0.860 × local, cross-tile 0.643 × local | between cross-tile and local, inside the range |
| P4d | **failed** | THP on / off: 14 cores 0.872, 56 cores 0.883 | THP changes the rate by 5% or more |
| P4e | **partly held** | first touch 691 [687–693] GB/s over interleave: THP off: 1.600, THP on: 1.813 | first touch at least the interleave; frozen range missed: THP off 1.600 is 0.350 above 1.050–1.250; THP on 1.813 is 0.563 above 1.050–1.250 |
| P4f | inconclusive | SNC4 381 GB/s vs Quadrant reference 571 GB/s (flat-bandwidth-search-20261101T112108Z, 2026-11-01); ratio 0.668; SNC4 lower (× 0.668, beyond the 9.7% Quadrant campaign spread); can't separate mode from node | can't separate mode from node: Quadrant on hbm14, SNC4 on hbm13, so neither a difference nor a 'no difference' across the nodes is separable from the node |
| P5 | inconclusive | read: both 1381 GB/s = 1.007 × the sum; triad: both 1461 GB/s = 1.000 × the sum | SNC4 half partly held: within 5% of the sum; frozen range missed: read 1381 GB/s is 151 GB/s above 1080–1230 GB/s; the Quadrant half needs a Quadrant block (the reference holds only the prior it was built from, and its two-socket and socket-1 Triad references have 1 launch each) |
| P6a | inconclusive | SNC4 127 ns vs Quadrant reference 140 ns (flat-thesis-20261011T182357Z, 2026-10-11); ratio 0.910; reference has 1 launch; can't separate mode from node; Quadrant − SNC4 +12.5 ns | the Quadrant reference has 1 launch(es) (3 needed); can't separate mode from node |
| P6b | inconclusive | SNC4 HBM local 127 ns, tile +12, remote +121; Quadrant reference HBM local 140 ns, remote +111 (1 launch each, not rated); SNC4 DDR local 104 ns, tile +10, remote +117; Quadrant reference DDR local 116 ns, remote +106 (1 launch each, not rated) | SNC4 half partly held: local < cross-tile < cross-socket on both tiers; frozen range missed: SNC4 HBM cross-socket 121.0 ns is 1.0 ns above 60.0–120.0 ns; the Quadrant half needs a Quadrant block on the same protocol (the Quadrant reference latencies have 1 launch each and Quadrant has no cross-tile role) |
| P6c | **failed** | SNC4 127 → 161 ns (1.27 ×); Quadrant reference 139.5 → 152.2 ns (1.09 ×; flat-uloaded-20261019T211812Z, 1 launch(es), not the 56-core prior) | SNC4 half failed: outside 1.3–2.0 × (1.27 × is 0.03 × below 1.30–2.00 ×); the Quadrant half needs a Quadrant block on the same protocol (the 13-neighbour reference is one SSH launch, and a prediction needs three) |
| P7 | **failed** | random below constants: q7_read_hbm_k08_d4_spread_const +2.6%, q7_read_hbm_k14_d1_const +0.4%, q7_read_hbm_k14_d4_const +4.9% | SNC4 half failed: no difference (within 5%, random lower by less) in q7_read_hbm_k08_d4_spread_const, q7_read_hbm_k14_d1_const, q7_read_hbm_k14_d4_const; the Quadrant half needs a Quadrant block (the reference holds only the prior it was built from) |
| P8 | held | top-group share s0.0 DDR 100%, s0.1 DDR 100%, s0.2 DDR 100%, s0.3 DDR 100%, s0.0 HBM 100%, s0.1 HBM 100%, s0.2 HBM 100%, s0.3 HBM 100%; groups disjoint | ≥ 90% in disjoint groups |

### 5.4 Gap predictions (sections 3.1–3.5)

| Id | Verdict | Measured | Why |
| --- | --- | --- | --- |
| G1 | held | s1d0 223 (1.004), s1d1 220 (0.991), s1d2 227 (1.021), s1d3 227 (1.020) GB/s against s0d0 | every domain within 5% |
| G2 | **partly held** | max/min 1.185 (121–143 GB/s); ratios to local 0.53–0.65 | the pair matters; frozen range missed: s0d0 → tile 3 0.545 is 0.005 below 0.550–0.750; s0d1 → tile 2 0.549 is 0.001 below 0.550–0.750; s0d2 → tile 1 0.530 is 0.020 below 0.550–0.750; s0d3 → tile 0 0.534 is 0.016 below 0.550–0.750 |
| G3 | **failed** | tile + 2 HBM +16.6 ns; tile + 3 HBM +28.3 ns; tile + 2 DDR +17.5 ns; tile + 3 DDR +28.2 ns; tile spread DDR 17.9 ns, HBM 16.1 ns | a tile outside +5–25 ns |
| G4 | **failed** | tile + 1: 268 GB/s = 0.384 × 697; tile + 2: 326 GB/s = 0.467 × 697 | outside 0.55–0.80 |
| G5 | held | 100.0% of pages on DDR; 67 GB/s = 1.000 × local DDR 67 | pages on DDR, DDR rate |
| G6 | held | 135 GB/s vs local HBM 222; ratio 0.605 | inside the range |
| G7 | **failed** | 12 GiB 223 GB/s = 1.003 × local; pages N8 12.00 GiB; 20 GiB 233 GB/s = 1.048 × local; pages N8 15.97 GiB, N9 4.03 GiB; 28 GiB 232 GB/s = 1.041 × local; pages N8 15.97 GiB, N9 12.03 GiB | 20 and 28 GiB spill to the next tile's HBM, not to DDR (20 GiB 0% on DDR, 28 GiB 0% on DDR) |
| G8 | **failed** | 233 GB/s vs local 222; ratio 1.049 | outside 0.85–0.97 |
| G9 | held | 692 GB/s = 0.997 × anchor 694; pages N8 25.0%, N9 25.0%, N10 25.0%, N11 25.0% | rate and spread as stated |
| G10 | **failed** | 123 [121–126] GB/s | outside 250–400 |
| G11 | held | 267 GB/s vs anchor 694; 100% of pages on DDR; ratio 0.384 | inside the range |
| G12 | held | 1368 GB/s vs 56-thread 692; ratio 1.976 | inside the range |
| G13 | held | 48 GiB 692 GB/s vs 8 GiB 692; ratio 1.000 | inside the range |
| G14 | **failed** | h = 12: 237 GB/s = 1.066 ×, h = 13: 231 GB/s = 1.041 × HBM-only 222 | outside 0.90–1.00 |
| G15 | held | h = 7: 0.749, h = 10: 0.764, h = 12: 0.960, h = 13: 0.997 × anchor 696 GB/s | no split beats the anchor by 5% |
| G16 | **failed** | k = 2: 37.4, k = 3: 39.8, k = 4: 39.8, k = 5: 52.4, k = 6: 64.6, k = 7: 68.2 GB/s (saturation 68.2); per core k = 2 18.7, k = 4 9.9; added per core to k = 5 +12.6, to k = 6 +12.2 GB/s; the q6 neighbour set (4 readers on CPUs 1–4 plus a chaser on CPU 0) reads 56.1, so the step is not a function of the reader count alone; gddr: the same 4 readers on CPUs 1–4 alone read 56.6 and CPUs 0–3 39.6, so the CPU set, not the chaser, sets the rate (G18, G19); its mechanism is not measured | per-core step +12.6/+12.2 against about 10 (8–12, set before ghybrid) |
| G17 | held | k = 4 THP off 40 [39–40] GB/s against q1's 40 [40–40] GB/s; ratio 0.997; the q6 neighbour set (4 readers on CPUs 1–4 plus a chaser on CPU 0) reads 56.1, so the step is not a function of the reader count alone; gddr: the same 4 readers on CPUs 1–4 alone read 56.6 and CPUs 0–3 39.6, so the CPU set, not the chaser, sets the rate (G18, G19); its mechanism is not measured | within 5%: the step does not depend on the page size |
| G18 | **failed** | 1–4 alone 56.6 GB/s = 1.427 ×, 10–13 alone 39.7 GB/s = 1.002 × the 0–3 control 39.6 | a placement differs from CPUs 0–3 by 5% or more: the CPU set matters |
| G19 | **failed** | 1–4 with a DDR chase on CPU 0 56.3 GB/s = 1.420 ×; 0–3 with a DDR chase on CPU 4 39.8 = 1.003 × the 0–3 control 39.6 | the q6 control lifts, but the chase moved to CPU 4 does not lift CPUs 0–3 by 20% |
| G20 | held | 1–4 with an HBM chase on CPU 0 56.7 GB/s against 1–4 alone 56.6; ratio 1.001 | an HBM chase does not lift the readers |
| G21 | held | 0–3 with a chase on CPU 14 (s0d1's DDR) 39.8 GB/s against the 0–3 control 39.6; ratio 1.004 | a chase on another domain's DDR does not lift the readers |
| G22 | held | CPU 0 19.0 GB/s; others 1.000–1.041 × | every CPU within 5% of CPU 0 |
| G23 | held | 0–3 39.7, 1–4 56.6, 2–5 64.2, 3–6 56.5, 4–7 53.8, 5–8 64.2, 6–9 53.4, 7–10 56.6, 8–11 64.0, 9–12 56.6, 10–13 39.7 GB/s | two classes: 2 capped, 9 open, none between |
| G24 | held | s0d1: second four 56.6 against first four 39.7 GB/s (1.424 ×); s1d0: second four 56.2 against first four 39.5 GB/s (1.426 ×) | the shifted four read more in both domains |
| G25 | held | capped fours: 0–3, 10–13; threes: 0–2 39.7, 1–3 39.7, 2–4 53.5, 3–5 53.5, 4–6 39.7, 5–7 53.7, 6–8 53.7, 7–9 39.7, 8–10 53.4, 9–11 53.3, 10–12 39.7, 11–13 39.7 GB/s | every capped four contains a capped three |
| G26 | held | 180 ns beside 55 readers (5 launches, 179.4–180.4); 13 readers 161 ns (q6); Quadrant 209 ns | between the two, inside the range; inconclusive after the first run (2 accepted launches), see 5.6 |
| G27 | held | 407 ns beside 55 readers against 410 ns beside 13 (q6); ratio 0.992 | inside the range |
| G28 | **partly held** | 116.3 GB/s = 0.168 × the local anchor 694 | under a quarter of the local rate; frozen range missed: 116.3 is 51.3 above 35–65 |
| G29 | held | remote DDR 123.5 against remote HBM 116.3 GB/s (1.06 ×) | DDR is faster by 5% or more |
| G30 | **partly held** | 16 cores 123.0 against 56 cores 116.3 GB/s (1.06 ×) | fewer readers read more; frozen range missed: 123.0 is 3.0 above 80–120 |
| G31 | held | THP on 226, THP off 254 GB/s against first touch 1,368 (0.165, 0.186 ×) | both lose more than half of the first-touch rate |
| G32 | **partly held** | 721 GB/s against 56 HBM readers 694; ratio 1.039 | no gain of 5% over HBM only; frozen range missed: 1.039 is 0.089 above 0.75–0.95 |
| G33 | **failed** | striped 721 against contiguous 538 GB/s; ratio 1.341 | outside 1.03–1.25: the direction holds, the effect is larger |
| G34 | held | two sockets 1,453 against one 721 GB/s; ratio 2.015 | inside the range |

### 5.5 What the failures say

- **P2a** (SNC4 ≈ Quadrant per socket): SNC4 reads 691–702 GB/s, outside 545–615, and 1.16–1.23 × Quadrant on hbm14,
  socket-matched (read). The prediction assumed that one power limit gives one rate whatever the mode; it does not hold
  across these two nodes. Mode and node are not separable (`SNC4_FINDINGS.md` §9).
- **P4d, G7, G8**: page placement matters more and capacity less than predicted. THP off makes page interleave 13–15%
  faster, and a 28 GiB preferred allocation spills to the neighbouring tile's HBM, not to DDR, at no cost. G7 was
  frozen at 18:08, before the 18:35 finding (smoke topology) that a CPU-less HBM node falls back to the other HBM nodes
  first, so its failure was foreseeable once that was known.
- **P6c, P7**: the loaded-latency rise (1.27 ×) is smaller than the prior. Against its own block's anchor the
  data-pattern effect at 56 cores is random 4.9% below constants and 5.6% below zeros, smaller elsewhere; no
  constants cell clears 5%, and the one-domain cell does not move.
- **G3, G4, G10**: tile distance and crossing under load cost more than predicted. The diagonal tile adds 28 ns, all four
  domains crossing at once fall to 0.38–0.47 ×, and a socket bound to one HBM node reads 123 GB/s.
- **G14**: on an unclipped domain a small DDR share adds rate (1.07 ×); under the socket clip (G15, held) it does not.
- **G16**: the per-core drop between k = 2 and 4 is there, but each added core gives 12.4 GB/s, not about 10. The
  k = 3/5/6 ranges were frozen after q1 had measured k = 2, 4 and 7, so their holding is weak support. The "step"
  is not a function of the reader count: `gddr` (G18, G19) traces it to the CPU set.
- **G18, G19**: four DDR readers alone on CPUs 1–4 read 56.6 GB/s, 1.43 × CPUs 0–3 (39.6) and CPUs 10–13 (39.7). A
  dependent-load chase beside them changes nothing (on CPU 4 beside 0–3: 1.003 ×; G20 and G21 held, the HBM and
  other-domain chases within 0.5%). q6's 56.1 was the CPU set, not the chase. The two controls repeated q1 and q6 within
  0.4%. Uncore clock and controller rate do not differ between the sets.
- **The sweep that followed (G22–G25, all held)** maps it. One reader reads 19.0–19.8 GB/s on every CPU. Three
  consecutive readers read 39.7 or 53.3–53.7 GB/s. Exactly one split of the 14 CPUs into runs fits the
  three-reader windows: {0–3}, {4–6}, {7–9}, {10–13} (derived after the data, `sweep_groups`). The 4-reader and
  strided sets, not used to find it, all fit: 4 readers in one group 39.7, 3 + 1 53.4–56.6, at most 2 per group
  64.0–64.2. s0d1 and s1d0 repeat the shift (1.42–1.43 ×). What the groups share is not measured.
- **G28, G30**: the Quadrant drop from 112 GB/s at 14 threads to 46.5 at 56 was carried over to SNC4 and does not appear
  there: 16 and 56 cores read 123 and 116 GB/s. q4's 40.4 GB/s is what one remote HBM node gives one domain.
- **G32, G33**: the ranges came from ghybrid, whose DDR readers sit on each domain's last CPUs. With the DDR readers on
  every fourth CPU, HBM and DDR readers both read more (540 + 181 against 414 + 123 GB/s) at a lower uncore clock (1.59
  against 2.17 GHz) and the same package power. The committed rating of G33 tests the range only, so it reads failed.

### 5.6 Deviations and timeline

D1–D10 in `SNC4_CAMPAIGN_LOG.md`: SNC4 only, no same-week Quadrant block; the smoke wall-time model recalibrated and
smoke rerun; four gap blocks with predictions frozen in §3.1; the slide template's location and build tool; the Q1c
diagnostic with G16 and G17 frozen in §3.2; the `gddr` diagnostic block with G18–G21 frozen in §3.3; the `gsweep` sweep with G22–G25 frozen in §3.4; the `gfill` block with G26–G34 frozen in §3.5, run over SSH on the drained node; its
disturbed windows and the newer kernel; its one repeat. Freeze times,
from the commits:
- §3: 2026-12-12, before any two-mode launch.
- §3.1 (`70ad2e5`, 18:08): after the smoke rerun data (`c0165bd`, 18:06) and while q3a was running; before any gap
  block ran.
- §3.2 (`65a670a`, 19:38; its heading says 19:45): after the q1 data (`4f36c9e`, 19:35), which motivated it; before
  ghybrid ran. G16's numeric band (8–12 GB/s per core) was committed at 20:53 (`04cf21f`), before the ghybrid data
  (21:29). A rule change at 21:46 (`e533bbe`) that rated G16 partly held was post-hoc and was reverted after the
  independent review; the rating above uses the 20:53 rule. A fix at 21:33 (`2f92e77`) stops the step count at the
  saturation rate; it corrects a counting bug and does not change the verdict.
- §3.3 (`9ffc917`, 2026-12-14 18:40): after all of 2026-12-13's data, before `gddr` was submitted (18:41, job 6113713).
  Its rating code (`4a86afd`) was committed at 18:45, while the job ran and before its data were fetched (18:54).
- §3.4 (`511150a`, 19:23; its heading says 19:21) and its rating code (`faf26de`, 19:23): after the gddr data, before
  `gsweep` was submitted (19:23, job 6113718, 19:24–20:04). The CPU grouping (`eaaa392`, 20:09) was derived after the
  gsweep data and is labelled derived; no prediction rates it.
- §3.5 and its rating code (`ea6c033a`, 2026-12-21 22:18:26): before `gfill` was started (22:18:46, over SSH). After the
  data only the `hbm_gbs` and `ddr_gbs` columns of `q12_table` changed (a chase's ns had been added to its readers'
  GB/s); no prediction uses them.
- The pooling rule of the `gfill` repeat (`6a638f11`, 2026-12-21 23:00:22): after the first run's data and ratings, before
  the repeat was started (23:00:36). Ranges and rating code are unchanged; only G26 changed its verdict, because its case
  now has 5 accepted launches instead of 2.
