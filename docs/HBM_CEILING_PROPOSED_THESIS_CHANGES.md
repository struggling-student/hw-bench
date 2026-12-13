# Proposed changes to the thesis-facing documents after the HBM ceiling campaign

*Proposals only. None of the documents named below has been edited. Each proposal gives the current wording (in
short), the proposed wording, and the evidence it rests on. Evidence lives in [HBM_CEILING.md](HBM_CEILING.md) and
[HBM_CEILING_VERDICT.md](HBM_CEILING_VERDICT.md). Labels: measured, derived, estimated.*

## 1. `docs/SCIENTIFIC_CLAIMS.md`, row "Is the HBM plateau associated with package clipping and reduced uncore clock?"

**Current verdict.** Qualified: high for clipping and covariation, moderate for the broader mechanism. Exact recovery
at a counterfactual PL1 and the component power split are unsupported.

**Proposed verdict.** Qualified, now **high for the mechanism within the measured range**:
- Controller bandwidth is proportional to the clipped uncore clock (κ ≈ 348 GB/s per GHz for a read and ≈ 371 for
  Copy-shaped traffic). The evidence is 53 clipped 56-core launches plus about 10,600 burst intervals from 1.38 to
  2.02 GHz. Free least-squares fits on the same point sets bracket the proportional line (755–959 GB/s at 2.5 GHz
  against 829–928), so the intercept is not resolved by data spanning only 1.4–2.0 GHz.
- PL1 350 W is read back as enabled and locked (`MSR_PKG_POWER_LIMIT`), at the start and the end of the day.
- Above PL1 the PCU gives the headroom to the cores, not the uncore.
- Counterfactual recovery stays **estimated**: 830–960 GB/s read and 850–990 Copy-shaped at the 2.5 GHz uncore
  maximum. It is a linear extrapolation beyond 2.02 GHz. The component power split remains unsupported.

**Add to the evidence column.** `flat-nocap_burst-20261213T183107Z`, `flat-nocap_mix-20261213T184750Z`,
`flat-nocap_cores-20261213T191130Z`, the two `flat-nocap_anchor-20261213T*` campaigns, and figure
`figures/09_hbm_ceiling/bandwidth_vs_uncore`.

## 2. `docs/FINAL_RESEARCH_SUMMARY.md`, "Defensible mechanism" bullet

- **Replace** "The newer exclusive Slurm search reports about 362–363 W on its busiest packages and lacks a PL1
  readback" with: *The December campaign reads PL1 back as 350 W, enabled and locked, on both packages. Every 56-core
  HBM launch runs at 347–356 W with 100% PCU power clipping.*
- **Replace** the Little's-law sentence ("about 33 outstanding lines per streaming core ... about 58 per core to reach
  1,000 GB/s") with: *At 28 cores, where the uncore runs at 2.0 GHz, each core sustains about 13.5 GB/s, i.e. 42–44
  lines in flight at the measured loaded latency (derived). Raising the concurrency per core with more streams,
  software prefetch or 256-bit loads changes bandwidth by −4% to +1% (measured). At 56 cores the limit is therefore
  the clipped uncore clock, not request concurrency.*
- **Keep** "They leave the relative roles of mesh links, controller queues and component-level power unresolved". It
  is still true above 2.02 GHz.

## 3. `docs/FINAL_RESEARCH_SUMMARY.md`, open question "PL1 or uncore frequency changed independently of core count"

**Proposed status.** *Partly answered without root (December 13).*
- What was measured:
  - transient windows above PL1, at 10 ms resolution
  - traffic shapes at a fixed 350 W, which move the uncore by up to 0.2 GHz
  - core counts, idle-core states and data patterns
- What remains: a direct change of PL1 or of the uncore floor. Both need the administrators (see
  `docs/NODE14_ADMIN_NOTE.md`, ranked requests 1–2) or firmware.

## 4. `docs/FINAL_RESEARCH_SUMMARY.md`, "Why sustained HBM bandwidth is lower than the advertised figure"

Add one closing paragraph:

> *Within the 350 W package limit, no software, placement, page-size or idle-state lever moves one socket's read
> bandwidth by more than 5%. Copy-shaped traffic moves 12% more useful bytes (610.7 against 543.1 GB/s, random data),
> but that is a different workload. The node reaches 1,092 GB/s read and 1,237 GB/s Copy-shaped with both sockets.
> On the measured line, 1,000 GB/s per socket needs a 2.7–2.9 GHz uncore in Quadrant mode, above the part's 2.5 GHz
> maximum. In SNC4 mode (measured on node 13, +27%) Copy-shaped traffic needs 2.1 GHz, which a higher power limit
> could buy (estimated). The firmware's HMAT bandwidth of 869 GB/s per socket equals the Quadrant read at 2.5 GHz on
> this line.*

## 5. `docs/THESIS_FIGURES_AND_TABLES.md`

- **Add a candidate figure.** *F2b, bandwidth against uncore clock*, from `figures/09_hbm_ceiling/bandwidth_vs_uncore`.
  It supports F2 with the proportional line and the 2.5 GHz estimate band. The source ledger entry is notebook 09,
  `data/processed/hbm_ceiling/ceiling_points.csv` and `ceiling_fits.csv`.
- **Optional.** The gap waterfall (`gap_waterfall`) for the discussion chapter, labelled with measured, "measured,
  other node" and estimated steps.
- `scripts/make_analysis.sh` builds notebooks 00–07. If the thesis cites notebook 09, add it to the build list and the
  byte-for-byte check.

## 6. What should **not** change

- The 543 / 553 GB/s steady read references (T1). The December read, 539–543 useful, matches them within 2%.
- The dual-socket validation row. December gives 0.99–1.02 × twice one socket, inside the existing 0.984–1.017.
- The data-pattern wording. December repeats E6: +7.1% to +7.5% for constants on a read.
