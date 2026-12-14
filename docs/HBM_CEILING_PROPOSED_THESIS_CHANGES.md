# Proposed changes to the thesis-facing documents after the HBM ceiling campaign

*Proposals only. None of the documents named below has been edited. Each proposal gives the current wording (in
short), the proposed wording, and the evidence it rests on. Evidence lives in [HBM_CEILING.md](HBM_CEILING.md),
[HBM_CEILING_VERDICT.md](HBM_CEILING_VERDICT.md) and the review in [HBM_CEILING_REVIEW.md](HBM_CEILING_REVIEW.md).
Labels: measured, derived, estimated.*

## 1. `docs/SCIENTIFIC_CLAIMS.md`, row "Is the HBM plateau associated with package clipping and reduced uncore clock?"

**Current verdict.** Qualified: high for clipping and covariation, moderate for the broader mechanism. Exact recovery
at a counterfactual PL1 and the component power split are unsupported.

**Proposed verdict.** Qualified; high for clipping and for the near-proportional relation at 56 cores, moderate for
the mechanism, unsupported beyond 2.02 GHz:
- PL1 350 W is read back as enabled and locked (`MSR_PKG_POWER_LIMIT`) at the start and the end of the day; every
  56-core HBM configuration runs at 348–350 W with 100% PCU power clipping (measured).
- At 56 cores, controller bandwidth per uncore GHz (κ) is nearly constant for one traffic shape: 347 (read) and 370
  (Copy-shaped) in the 350 W launches, all of them within ±5%; 90–96% of about 10,600 burst intervals from 1.38 to
  2.02 GHz within ±5% of their own κ (measured points, κ derived). κ is not one constant: it is 4–5% lower in the
  bursts, rises 2–5% when the cores slow at the same uncore clock, and the burst lines are flatter than proportional.
- Above PL1 the PCU's split between cores and uncore depends on the launch's history (after idle: the cores; in
  back-to-back launches: the uncore in about half the configurations).
- Counterfactual recovery stays **estimated**: 766–869 GB/s read and 857–921 Copy-shaped at the 2.5 GHz uncore
  maximum (the spread between model forms, not a confidence interval). The component power split remains
  unsupported.

**Add to the evidence column.** `flat-nocap_burst-20261213T183107Z`, `flat-nocap_mix-20261213T184750Z`,
`flat-nocap_cores-20261213T191130Z`, the two `flat-nocap_anchor-20261213T*` campaigns, and figure
`figures/09_hbm_ceiling/bandwidth_vs_uncore`.

## 2. `docs/FINAL_RESEARCH_SUMMARY.md`, "Defensible mechanism" bullet

- **Replace** "The newer exclusive Slurm search reports about 362–363 W on its busiest packages and lacks a PL1
  readback" with: *The December campaign reads PL1 back as 350 W, enabled and locked, on both packages. Every 56-core
  HBM launch runs at 348–350 W with 100% PCU power clipping.*
- **Keep** the Little's-law sentence ("about 33 outstanding lines per streaming core at 549 GB/s ... about 58 per core
  to reach 1,000 GB/s"), and **add**: *At 28 cores, where the uncore runs at 2.0 GHz, each core sustains about
  13.5 GB/s; 56 cores at that per-core rate would carry about 756 GB/s (derived, assuming the same loaded latency;
  the latency at 28 cores was not measured). Raising the concurrency per core with more streams, software prefetch or
  256-bit loads changes bandwidth by −4% to +1% (measured). Both the clock model and this concurrency estimate put a
  56-core Quadrant read below 1,000 GB/s; which of the two binds first above 2.0 GHz is not measured.*
- **Keep** "They leave the relative roles of mesh links, controller queues and component-level power unresolved".

## 3. `docs/FINAL_RESEARCH_SUMMARY.md`, open question "PL1 or uncore frequency changed independently of core count"

**Proposed status.** *Partly answered (December 13 without root; December 14 with the administrators' uncore floor).*
- What was measured:
  - transient windows above PL1, at 10 ms resolution;
  - traffic shapes at a fixed 350 W, which move the uncore by up to 0.2 GHz;
  - core counts, idle-core states and data patterns.
- What was measured on December 14: the uncore floor. The administrators set a 2.0 GHz uncore minimum. Under a
  memory-bound load the PCU overrode it (1.50–1.62 GHz, 100% power clipping), and no configuration gained (−3% to
  −16% useful GB/s; `docs/HBM_CEILING.md` §2.13). Proposed sentence: *"Raising the uncore minimum to 2.0 GHz did not
  raise the clipped uncore clock: under the 350 W limit the PCU overrides the minimum and gives the power to the
  cores instead."*
- What remains: a direct change of PL1, which needs firmware, and a core-clock cap, which needs a cpufreq driver
  (`docs/NODE14_ADMIN_NOTE.md`, request 2).

## 4. `docs/FINAL_RESEARCH_SUMMARY.md`, "Why sustained HBM bandwidth is lower than the advertised figure"

Add one closing paragraph:

> *Within the 350 W package limit, no software, placement, page-size or idle-state lever moves one socket's read
> bandwidth by more than 5%. Copy-shaped traffic moves 12% more useful bytes (610.7 against 543.1 GB/s, random data),
> but that is a different workload. The node reaches 1,092 GB/s read and 1,237 GB/s Copy-shaped (useful) with both
> sockets. Extrapolated to the part's 2.5 GHz uncore maximum, one socket in Quadrant mode would deliver 766–921
> controller GB/s depending on the model form and traffic shape (estimated), i.e. still below 1,000. In every model
> form, 1,000 GB/s per socket needs SNC4 clustering, Copy-shaped traffic and a 2.1–2.4 GHz uncore together; the SNC4
> evidence comes from the other node, whose OS power state, package power and core clocks also differ.*

The comparison with HMAT (869) and Reguly et al. (~820) should not be presented as corroboration: HMAT is a firmware
descriptor and Reguly et al. measured another system with another benchmark.

## 5. `docs/THESIS_FIGURES_AND_TABLES.md`

- **Add a candidate figure.** *F2b, bandwidth against uncore clock at 56 cores*, from
  `figures/09_hbm_ceiling/bandwidth_vs_uncore`, with the model range shaded and labelled as such. Source ledger:
  notebook 09, `data/processed/hbm_ceiling/ceiling_points.csv`, `ceiling_fits.csv`, `ceiling_model_range.csv`.
- **Optional.** The gap waterfall (`gap_waterfall`) for the discussion chapter, captioned as one ordering of
  interacting steps, with the factor ranges over all orders (`gap_orderings.csv`) and the SNC4 step marked
  "measured on another node, confounded".
- `scripts/make_analysis.sh` builds notebooks 00–07. If the thesis cites notebook 09, add it to the build list and the
  byte-for-byte check.

## 6. What should **not** change

- The 543 / 553 GB/s steady read references (T1). The December read, 535–543 useful, matches them within 2%.
- The dual-socket validation row. In December each socket of the two-socket read delivers 1.006 and 1.022 × the
  one-socket value of socket 0 (socket 1 alone was not run that day, so this is not the row's dual / isolated-sum
  ratio); it is consistent with independent sockets, and the row's wording holds.
- The data-pattern wording. December repeats E6: +7.1% to +7.5% for constants on a read.
