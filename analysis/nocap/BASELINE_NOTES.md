# Power-capped baseline of cresco8-hbm14 (the "before" side)

These notes describe the baseline before node 14 was reconfigured. In the October and November 2026 campaigns the node was power-capped (PL1 350 W) and clipped by the PCU (power-control unit). All values come from committed data at commit 3865c21 and were re-derived with the repo's own functions. To regenerate:

```
PYTHONPATH=$PWD/src .venv/bin/python analysis/nocap/extract_baseline.py
```

| File | Contents |
| --- | --- |
| `baseline.csv` | One row per configuration. Each quantity `q` has the median over launches (`q`) and the range (`q_min`, `q_max`). |
| `baseline_launches.csv` | One row per launch. For `firstwindow`, one row per window group. |
| `platform_october.json` | The node state, with the file each field came from. |
| `docs_crosscheck.csv` | 82 docs values against the derived values. |

## Launches and windows

| Block | Campaign | Launches per configuration | Value of one launch |
| --- | --- | --- | --- |
| e6 | `flat-streamgap_e6-20261019T212743Z` | 3 | Kernel: median iteration after the first. Counters: medians over the read phase of `uncore.kernel_phase` (100 ms intervals, `write_cap` 0.05). The functions are `report.data_pattern_counters` and `kernel_phase`. |
| e7c | `flat-streamgap_e7c-20261101T103151Z` | 3 | As for E6, but with `write_cap=None`, the same as `scripts/streamgap_e7c_summary.py`. |
| ustreams | `flat-ustreams-20261019T205225Z` | 1 | Medians over all five 1 s windows from `measurements.csv` (`report.load_uncore`). This follows the convention of `report.power_table` and `controller_table`. |
| firstwindow | same as ustreams | 1 | Window 1, window 2 and the median of windows 3–5. This is the split used by `report.first_window_counters`, for the 56-core u1 streams. |
| uloaded | `flat-uloaded-20261019T211812Z` | 1 | Five synchronized windows. Uses `report.loaded_concurrency`. |
| uidle | `flat-uidle-20261031T200539Z` (repo selection) | 1 | Five windows of 60 s for idle and 30 s for the reads. Uses `report.idle_floor` and `idle_load_table`. |
| uidle (`_probe` rows) | `flat-uidle-20261031T180522Z` | — | Context only. This is a session-probe campaign and is not in the repo's uncore selection. |
| udual | `flat-udual-20261031T182202Z` | 1 | Five windows of 10 s. Uses the `report.dual_energy` rows. |
| search | `flat-bandwidth-search-20261101T112108Z` | 3 | `bandwidth_search.load_study` (2 s windows 2–6). The re-derived `gbs` equals `data/processed/bandwidth_search/launches.csv` for all 342 launches. |

A single-launch block has min = max = median. For clouds of points, use the 1 s windows in `measurements.csv` through `report.load_uncore(mode="flat")`.

## Columns

Kernel bytes and controller bytes are never mixed.

**Bandwidth**

| Column | Meaning |
| --- | --- |
| `kernel_gbs` | Useful (modeled) bytes. For uloaded this is the streaming cores' rate. For dual cases it is the sum of both sockets. |
| `gops` | Only for the u1_isa register peaks. |
| `ctrl_gbs` | Controller CAS bytes of the memory socket, all channels (HBM and DDR). For u* this is `ctrl_bytes_memory_socket`. For E6/E7c it is socket 0, recomputed on the `kernel_phase` intervals. For dual cases it is socket 0 plus socket 1. |
| `ctrl_tier_gbs` | The bound tier's controllers only. For E6/E7c this is socket 0 (`kernel_phase` `ctrl_gbs`). For u* it is both sockets (`ctrl_hbm_*` or `ctrl_ddr_*`, as in `loaded_concurrency`). The STREAMGAP tables quote this number. |
| `ctrl_node_gbs` | Every channel on both sockets. |
| `ctrl_read_gbs`, `ctrl_write_gbs` | Read and write split. |

**Clocks**

| Column | Meaning |
| --- | --- |
| `uncore_ghz_s0`, `uncore_ghz_s1` | CHA clockticks from perf. |
| `core_ghz` | The effective clock, cycles / (threads × elapsed). This is `ghz_effective`, the core clock of `report.power_table`. Exceptions: for uidle idle it is the turbostat Bzy_MHz of CPU 0. For uloaded it is the streaming cores' clock; `chase_core_ghz` is the chasing core. E6/E7c have no core clock: `stream_gap` records no cycles. |

**Power and clipping**

| Column | Meaning |
| --- | --- |
| `pkg_w_s0`, `pkg_w_s1` | RAPL package power per socket. |
| `dram_w` | RAPL DRAM of socket 0; `dram_w_s1` is socket 1. RAPL DRAM covers the DDR DIMMs only (claim `rapl_dram_is_ddr`). |
| `node_rapl_w` | Package plus DRAM power of both sockets. |
| `wall_w` | BMC Sys Power. |
| `pcu_power_clip_pct`, `pcu_thermal_clip_pct` | PCU cycles clipped for power and for thermal reasons, on the computing socket (socket 0). `pcu_power_clip_pct_s1` is socket 1. |

**Latency and derived columns**

| Column | Meaning |
| --- | --- |
| `pkg_temp_c` | turbostat PkgTmp of socket 0. It exists only for uidle and udual. |
| `latency_ns` | The chase latency. |
| `lines_in_flight` | `ctrl_tier_gbs × latency_ns / 64`, the same bytes as `report.loaded_concurrency`. |
| `lines_per_core` | Divided by the n streaming cores. This is the docs' "~33". |
| `lines_per_core_nb06` | Divided by n+1. This is the claim `loaded_concurrency_counted`, which divides by 56 at n = 55. |
| `ctrl_gbs_per_uncore_ghz` | `ctrl_gbs / uncore_ghz` of the memory socket. Each launch gets the ratio, and the row takes its median. Empty for idle and for two-socket rows. |

**Minimal code added**, where no repo function returns the quantity:

* **`phase_extended`.** `kernel_phase` returns socket 0 and the bound tier only. This function copies its interval selection and adds the socket-1 values, the all-channel controller bytes, the thermal clip and node RAPL. It asserts that the shared columns equal `kernel_phase`'s output, and E6 is asserted against `data_pattern_counters`.
* **`search_extra`.** It adds per-socket controller bytes, DRAM power, the thermal clip and the effective core clock on the same windows as `summarize_record`, using `uncore.sample_fields`.
* **Little's-law columns.** They are asserted against `loaded_concurrency`.

## Discrepancies with the docs

All 82 checks are in `docs_crosscheck.csv`. Three differ by more than 1%:

1. **HBM read harness, 543 GB/s (docs) against 552.6 GB/s (`u1_read_hbm_t56`, +1.8%).** The 543 comes from a different campaign: `flat-bandwidth2-20261011T230637Z`, uncounted, socket 0 (`report.bandwidth_summary`: 543.4). In the ustreams launch the first two windows are lifted (606.6 and 598.2 GB/s, at 377 and 372 W). Windows 3–5 give 539.0. The 56-core uncounted control in the same campaign gives 545.0.
2. **Controller-counted, 553 GB/s (docs) against 546.1 GB/s (`ctrl_gbs` of `u1_read_hbm_t56`, −1.2%).** Over both sockets this run gives 546.4. The 553 is `report.measured_memory_ceiling`, which picks the best counted 56-core read. That is `flat-usweep-20261020T210357Z` (553.0), a campaign that is not part of this baseline.
3. **E7c DDR 28-core clipping, 17% (docs) against 17.2%.** This is rounding only.

Points under 1% that still need a note:

* **E7c reference kernel.** The task brief calls it the "Triad 4-line NT". The E7c reference `e7c_*_ref_u8` is `--unroll 8`, so 8 cache lines per iteration. The 4-line reference (`ref_u4`) exists only in E7, which has no counters. The value matches the docs: 641.4 GB/s.
* **DDR loaded latency, 373 ns (docs) against 376.4 ns.** The 373 comes from `flat-loadedlat-20261016` (`report.loaded_latency`).
* **Lines per core.** 32.8 per streaming core (/55) on controller bytes, against "~33" in the docs. Notebook 06's /56 gives 32.2.
* **ctrl GB/s per uncore GHz.** The docs take the ratio of the medians, on socket-0 bound-tier bytes. This file takes the median of per-launch ratios, on all channels. The two agree within 0.7%: the 52–56-core range is 349.5–375.4 against 349–376.
* **First HBM window.** 376.7 W, +12.9% controller bytes and +11.5% uncore, measured against windows 3–5.

## What could not be extracted

* **Power limits.** There is no raw powercap readback for hbm14. PL1 350 W (0.999 s) and PL2 420 W (11.7 ms) come only from `configs/theory.toml [power]`, which was entered by hand and is described as read on 2026-10-19. The committed readbacks belong to the Cache node hbm13 (`data/probes/uncore-cache-2026102*/node.txt`). Socket 1's limits were never recorded. The bandwidth search has no readback at all, and its package power reaches 363.5 W.
* **TDP and TjMax.** TDP 350 W appears only as an Intel ARK figure in a comment. TjMax is absent.
* **Frequency settings.** Uncore initial limits and `scaling_available_frequencies` were never recorded. Uncore min/max (0.8/2.5 GHz) and `scaling_min`/`scaling_max` (800000/1901000 kHz) exist only in E0 `node_state.txt` (2026-10-16).
* **`data/processed/platform_flat.json`.** It does not exist at this commit. The per-campaign `system/platform.json` files are used instead; all five agree on processor, kernel policy, OS and HMAT. E6 and E7c have no system state in their `system/` directories (only `perf_events.txt`). The bandwidth search has no `system/` directory.
* **Package temperature.** It is not available for E6, E7c, ustreams, uloaded or search. The BMC log (`ipmi.log`) stores power only, not temperature.
* **Wall power for the dual rows.** For the udual two-socket rows, `wall_w` is empty in `measurements.csv` (`ipmi_record_*` is filled for the single-socket controls only). It was not re-derived from `ipmi.log`.
* **Thermal clipping.** Socket 1's thermal clip is not recorded (`sample_fields` keeps the computing socket only). Where the thermal clip is recorded, it is 0% everywhere.
* **Worktree commit.** The worktree was checked out at d17f83f, not 3865c21. It was detached to 3865c21 before extraction; nothing was committed.
