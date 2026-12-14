#!/usr/bin/env bash
# The no-power-cap campaign on the Flat node: the node used to run at a 350 W PL1 with the PCU
# clipping for power in every high-bandwidth interval; it now runs with no power cap and core
# clocks nominally fixed at 1900 MHz, inside the shared partition. Baseline configurations run
# again unchanged (binaries, flags, element counts, bindings, iteration counts, labels), with the
# same system-wide perf session beside every launch and, new, a turbostat session beside it, to
# see whether the per-socket HBM bandwidth (530-590 GB/s capped) moves.
#
# Usage: nocap_campaign.sh [--dry-run] STAGE OUT BLOCK      (or NOCAP_DRY_RUN=1)
#   One invocation is one block and one campaign directory. It runs ON the node, inside the
#   exclusive allocation of slurm/nocap.sbatch (HW_BENCH_EXCLUSIVE=1, SLURM_JOB_ID); --dry-run
#   prints the launches of the block with a wall-time estimate each and touches nothing.
# Blocks, in priority order:
#   smoke      run_campaign.py part uidle (perf + turbostat), then one counted 56-core read of
#              constants on socket 0's HBM, about 10 s of steady state
#   e6         scripts/streamgap_e6.sh again (4 patterns x HBM/DDR x 3 rotated repeats)
#   ustreams   run_campaign.py part ustreams (HW_BENCH_SKIP_ISA=1 leaves out the six compute peaks)
#   e7c        scripts/streamgap_e7c.sh again (18 configurations + 2 reads x 3 rotated repeats)
#   uloaded    run_campaign.py part uloaded (HBM and DDR)
#   sustained  two 120 s counted 56-core reads on socket 0's HBM, constants and random mantissas
#   dual       the read cases of run_campaign.py part udual (both sockets on local HBM, on DDR,
#              each with its one-socket control)
# HBM-ceiling campaign (docs/HBM_CEILING.md), December 2026:
#   anchor     the drift anchor: 56-core HBM read on socket 0, constants and random mantissas, 600
#              iterations as E6, 3 rotated repeats; first, the 10 ms sampling probes (perf FAST_EVENTS
#              and turbostat at 10 ms, 1 s each, on the idle node)
#   mix        read:write mix at 56 cores (read, 4:1, 3:1, Triad, Copy, write-only; NT and ordinary stores)
#   cores      read at 28-56 cores, close and spread
#   conc       streams per thread, software prefetch distance and hint, ymm loads, at 28/42/56 cores
#   heat       42 or 28 reading cores beside idle, pause, tpause or FMA-heated cores; a heater on socket 1
#   pages      working set 256 MiB-16 GiB, THP off/on
#   burst      6 x (6 s idle, 2.5 s of passes) per launch, perf and turbostat at 10 ms
#   tiers      k = 4/8/14 DDR + (56 - k) HBM reading cores on socket 0, DDR-alone controls, both sockets at once
# Phase 3 (docs/HBM_CEILING.md section 1c), after the administrators set the uncore minimum to 2.0 GHz:
#   floor      the 350 W reference launches again, unchanged (anchor reads, mix read/Copy/Triad/write-only, cores
#              28/42/48/56 close, both sockets read and Copy), rotated, then one 120 s sustained random read; refused
#              unless both packages' uncore min_freq_khz read 2000000 at the start, and that readback is recorded
# Every lever launch runs a time-based stream_gap (--seconds) or a burst; multi-process launches start together.
# Every launch: foreign-job check (the allocation's own job excepted), perf (uncore.BASE_EVENTS,
# 100 ms) and turbostat (hwbench.turbostat's command, 100 ms) ended with the launch, both gzipped,
# and a thermal watchdog: any package at TjMax - 5 C kills the launch, writes ABORT_THERMAL and
# stops the block (exit 3); so do PCU thermal-limit cycles in the steady state of a launch
# (scripts/nocap_check.py thermal). Node state (scripts/nocap_node_state.sh) at start and end.
# Nothing here changes the node's configuration; sudo is used only for perf stat and turbostat.
set -euo pipefail
DRY="${NOCAP_DRY_RUN:-0}"
if [[ "${1:-}" == --dry-run ]]; then
  DRY=1
  shift
fi
STAGE="${1:?staged source tree}"
OUT="${2:?campaign output directory}"
BLOCK="${3:?block: smoke|e6|ustreams|e7c|uloaded|sustained|dual|anchor|mix|cores|conc|heat|pages|burst|tiers|floor}"
case "${BLOCK}" in
  smoke | e6 | ustreams | e7c | uloaded | sustained | dual | anchor | mix | cores | conc | heat | pages | burst | tiers | floor) ;;
  *) echo "unknown block: ${BLOCK}" >&2; exit 2 ;;
esac
PY="${NOCAP_PYTHON:-python3}"
export PYTHONPATH="${STAGE}/src${PYTHONPATH:+:${PYTHONPATH}}"
CHECK="${STAGE}/scripts/nocap_check.py"
SNAPSHOT_SCRIPT="${STAGE}/scripts/nocap_node_state.sh"
REPEATS="${STREAMGAP_REPEATS:-3}"
READ_E=1073741824  # doubles in the 8 GiB read working set of the thesis (E6, E7c)
ARRAY_E=357913920  # elements per array of the thesis 8 GiB, three-array Triad (E7c)
# About 10 s of 56-core HBM read after the first 2 s: 13.6 s of kernel at the capped 15.1 ms per
# iteration (E6), 11.7 s at 650 GB/s.
SMOKE_NTIMES=900
SUSTAINED_S=120
CAL_NTIMES=100
THERMAL_MARGIN_C=5
BUILD="${OUT}/build"
TOTAL=0
LAUNCHES=0
LABEL=""

log() {
  if ((DRY)); then echo "$*"; else echo "[$(date -u +%H:%M:%S)] $*" | tee -a "${OUT}/run.log"; fi
}

# ---------------------------------------------------------------- process control
tree() {
  local p
  echo "$1"
  for p in $(pgrep -P "$1" || true); do tree "${p}"; done
}
# Parents first, so nothing spawns a replacement; root-owned perf/turbostat end with their workload.
kill_tree() {
  local pids
  pids="$(tree "$1")"
  # shellcheck disable=SC2086 # one pid per word
  kill -TERM ${pids} 2>/dev/null || true
}

# ---------------------------------------------------------------- guards
# check_alone [own]: no Slurm job but the allocation's own on this node ("own": it must be listed).
check_alone() {
  local listing="" others try
  for try in 1 2 3; do
    if listing="$(squeue -h -w "${HOST}" -o '%i %u %T' 2>&1)"; then
      others="$(awk -v own="${SLURM_JOB_ID}" '$1 != own' <<<"${listing}")"
      if [[ -n "${others}" ]]; then
        log "foreign Slurm job on ${HOST}: ${others}"
        exit 1
      fi
      if [[ "${1:-}" == own ]] && ! awk -v own="${SLURM_JOB_ID}" '$1 == own {found = 1} END {exit !found}' <<<"${listing}"; then
        log "squeue does not list the own job ${SLURM_JOB_ID} on ${HOST}"
        exit 1
      fi
      return 0
    fi
    sleep 5
  done
  log "squeue failed (${try} tries): ${listing}"
  exit 1
}

# ---------------------------------------------------------------- thermal stop
abort_thermal() {
  { date -u +%FT%TZ; echo "launch: ${LABEL}"; printf '%s\n' "$@"; } >"${OUT}/ABORT_THERMAL"
}
# PCU thermal-limit cycles in the steady state of the given sessions: stop the block.
check_pcu_thermal() {
  local out rc=0
  out="$("${PY}" "${CHECK}" thermal "$@" 2>&1)" || rc=$?
  case "${rc}" in
    0) ;;
    3) abort_thermal "PCU thermal-limit cycles in steady state (first 2 s and last 0.5 s excluded)" "${out}"
       log "thermal stop: ${out}"
       exit 3 ;;
    *) log "thermal-limit check failed (${rc}): ${out}"; exit 1 ;;
  esac
}
# Sessions of run_campaign records that appeared since the last look (watchdog of a part).
scan_records() {
  local f out rc
  for f in "${OUT}"/records/*.perf.csv.gz; do
    [[ -e "${f}" ]] || continue
    if grep -qxF "${f}" "${CHECKED}" 2>/dev/null; then continue; fi
    rc=0
    out="$("${PY}" "${CHECK}" thermal "${f}" 2>&1)" || rc=$?
    if ((rc == 3)); then
      abort_thermal "PCU thermal-limit cycles in steady state" "${out}"
      kill_tree "$1"
      return 1
    fi
    # A session still being written fails to parse: look again next time.
    if ((rc == 0)); then echo "${f}" >>"${CHECKED}"; fi
  done
}
# watchdog PID SCAN: package temperature every second while PID runs; SCAN=1 also checks records.
watchdog() {
  local pid="$1" scan="$2" tick=0 f t
  while kill -0 "${pid}" 2>/dev/null; do
    for f in "${TEMP_INPUTS[@]}"; do
      t="$(<"${f}")" || continue
      if ((t >= LIMIT_MC)); then
        abort_thermal "package temperature ${t} mC (${f}) reached TjMax - ${THERMAL_MARGIN_C} C = ${LIMIT_MC} mC" \
          "TjMax ${TJMAX_C} C from ${TJMAX_SOURCE} (${TJMAX_FILE})"
        kill_tree "${pid}"
        return 0
      fi
    done
    tick=$((tick + 1))
    if ((scan && tick % 5 == 0)); then scan_records "${pid}" || return 0; fi
    sleep 1
  done
}

# ---------------------------------------------------------------- sessions
# Back-to-back turbostat runs (hwbench.turbostat's command and chunk) while PID runs.
sample_turbostat() {
  local pid="$1" out="$2" rc
  : >"${out}"
  while kill -0 "${pid}" 2>/dev/null; do
    rc=0
    "${TURBOSTAT[@]}" >>"${out}" 2>&1 || rc=$?
    if ((rc)); then
      echo "turbostat exited ${rc}" >>"${out}"
      return 1
    fi
  done
}

plan() {
  printf '  ~%5ss  %s\n' "$1" "$2"
  TOTAL=$((TOTAL + $1))
  LAUNCHES=$((LAUNCHES + 1))
}

# counted LABEL NODE CORES BIND EST args...: one stream_gap launch on socket 0's cores with perf,
# turbostat and the watchdog beside it (EST: dry-run wall-time estimate, seconds).
counted() {
  local label="$1" node="$2" cores="$3" bind="$4" est="$5"
  shift 5
  if ((DRY)); then
    plan "${est}" "${label}  [${cores} cores ${bind}, membind ${node}] stream_gap $*"
    return 0
  fi
  check_alone
  LABEL="${label}"
  local rec="${OUT}/records/${label}" pid tpid wpid prc=0 rc=0
  if [[ -e "${rec}.json" ]]; then log "refusing to overwrite ${rec}.json"; exit 1; fi
  OMP_NUM_THREADS="${cores}" OMP_PLACES=cores OMP_PROC_BIND="${bind}" \
    numactl --physcpubind="${S0_CPUS}" --membind="${node}" "${BUILD}/stream_gap" --label "${label}" "$@" \
    >"${rec}.json" &
  pid=$!
  sample_turbostat "${pid}" "${rec}.turbostat.txt" &
  tpid=$!
  watchdog "${pid}" 0 &
  wpid=$!
  sudo -n /usr/bin/perf stat -a --per-socket -I 100 -x, -e "${EVENTS}" \
    -- tail -s 0.1 --pid="${pid}" -f /dev/null >"${rec}.perf.csv" 2>&1 || prc=$?
  wait "${pid}" || rc=$?
  wait "${wpid}" || true
  wait "${tpid}" || log "turbostat session of ${label} failed: $(tail -n 3 "${rec}.turbostat.txt")"
  gzip -n "${rec}.perf.csv" "${rec}.turbostat.txt"
  if [[ -e "${OUT}/ABORT_THERMAL" ]]; then log "thermal stop during ${label}: $(cat "${OUT}/ABORT_THERMAL")"; exit 3; fi
  if ((prc)); then log "perf session of ${label} failed (${prc})"; exit 1; fi
  check_pcu_thermal "${rec}.perf.csv.gz"
  "${PY}" "${CHECK}" summary "${rec}.perf.csv.gz" | tee -a "${OUT}/system/nocap_summary.txt" >>"${OUT}/run.log"
  if ((rc)); then log "${label} exited ${rc}"; exit 1; fi
}

# run_part PART [VAR=1 ...]: one run_campaign.py part into this campaign directory, turbostat on.
run_part() {
  local part="$1" listing estimate isa pid wpid rc=0 f
  shift
  # ${@+"$@"}: no extra settings is not an unbound variable under bash 3.2 (dry runs on a laptop)
  local -a cmd=(env ${@+"$@"} HW_BENCH_FLAT_TURBOSTAT=1 "${PY}" "${STAGE}/scripts/run_campaign.py" flat "${OUT}" --only "${part}")
  if ((DRY)); then
    listing="$("${cmd[@]}" --dry-run)"
    estimate="$("${PY}" "${CHECK}" estimate --turbostat <<<"${listing}")"
    echo "  run_campaign.py --only ${part}${*:+ $*} (HW_BENCH_FLAT_TURBOSTAT=1): $(head -n 1 <<<"${listing}")"
    grep -v '^TOTAL_SECONDS=' <<<"${estimate}"
    TOTAL=$((TOTAL + $(sed -n 's/^TOTAL_SECONDS=//p' <<<"${estimate}")))
    LAUNCHES=$((LAUNCHES + $(grep -c '^  ~' <<<"${estimate}")))
    if [[ "${part}" == ustreams ]]; then
      isa="$(sed -n 's/^ *~ *\([0-9]*\)s  u1_isa.*/\1/p' <<<"${estimate}" | awk '{t += $1} END {print t + 0}')"
      echo "  (the six ISA peaks u1_isa: ~${isa}s of these; HW_BENCH_SKIP_ISA=1 leaves them out)"
    fi
    return 0
  fi
  : "${AMX_CONTAINER:?AMX_CONTAINER (private container path) is required by run_campaign.py}"
  check_alone
  LABEL="run_campaign.py --only ${part}"
  log "run_campaign.py --only ${part}${*:+ $*}"
  "${cmd[@]}" --container "${AMX_CONTAINER}" >>"${OUT}/run.log" 2>&1 &
  pid=$!
  watchdog "${pid}" 1 &
  wpid=$!
  wait "${pid}" || rc=$?
  wait "${wpid}" || true
  # The block, not the part, completes the campaign directory.
  if [[ -e "${OUT}/COMPLETED" ]]; then mv "${OUT}/COMPLETED" "${OUT}/system/run_campaign_${part}.COMPLETED"; fi
  if [[ -e "${OUT}/ABORT_THERMAL" ]]; then log "thermal stop during ${part}: $(cat "${OUT}/ABORT_THERMAL")"; exit 3; fi
  local -a perfs=()
  for f in "${OUT}"/records/*.perf.csv.gz; do
    if [[ -e "${f}" ]]; then perfs+=("${f}"); fi
  done
  if ((${#perfs[@]})); then
    check_pcu_thermal "${perfs[@]}"
    "${PY}" "${CHECK}" summary "${perfs[@]}" | tee -a "${OUT}/system/nocap_summary.txt" >>"${OUT}/run.log"
  fi
  if ((rc)); then log "run_campaign.py --only ${part} exited ${rc}"; exit 1; fi
}

node_state() {
  if [[ ! -f "${SNAPSHOT_SCRIPT}" ]]; then log "missing ${SNAPSHOT_SCRIPT}"; exit 1; fi
  bash "${SNAPSHOT_SCRIPT}" "${OUT}/system/node_state_$1"
}

meta() { "${PY}" "${CHECK}" meta "${OUT}/system/nocap_campaign.json" "$@"; }

# ---------------------------------------------------------------- blocks
block_smoke() {
  run_part uidle
  counted nocap_smoke_read_hbm_const "${S0_HBM}" "${S0_CORES}" close 18 \
    --kernel read --init const --elements "${READ_E}" --ntimes "${SMOKE_NTIMES}"
}

# scripts/streamgap_e6.sh: same element count, iteration counts, pattern rotation and labels.
block_e6() {
  local inits=(varied const random zero) rep k init hbm_est
  for rep in $(seq 1 "${REPEATS}"); do
    log "repeat ${rep}"
    for k in 0 1 2 3; do
      init="${inits[$(((k + rep - 1) % 4))]}"
      # Capped launch times (flat-streamgap_e6-20261019T212743Z: HBM 8.7-9.6 s, DDR 9.8 s) + 3 s.
      case "${init}" in const | zero) hbm_est=12 ;; *) hbm_est=13 ;; esac
      counted "e6_read_hbm_${init}_r${rep}" "${S0_HBM}" 56 close "${hbm_est}" \
        --kernel read --init "${init}" --elements "${READ_E}" --ntimes 600
      counted "e6_read_ddr_${init}_r${rep}" "${S0_DDR}" 56 close 13 \
        --kernel read --init "${init}" --elements "${READ_E}" --ntimes 300
    done
  done
}

# scripts/streamgap_e7c.sh: same configurations, iteration counts, rotation and labels.
block_e7c() {
  # One configuration per line: tier|name|cores|bind|width|store|unroll|reads|init|pad|estimate,
  # the estimate being the capped launch time (flat-streamgap_e7c-20261101T103151Z) + 3 s.
  local -a configs=()
  add() { configs+=("$1|$2|${3:-56}|${4:-close}|${5:-512}|${6:-nt}|${7:-8}|${8:-2}|${9:-const}|${10:-0}|${11}"); }
  add hbm ref_u8 "" "" "" "" "" "" "" "" 7
  add hbm reads_1 56 close 512 nt 8 1 "" "" 6
  add hbm data_varied_u8 56 close 512 nt 8 2 varied "" 8
  add hbm cores_28 28 close "" "" "" "" "" "" 9
  add ddr ref_u8 "" "" "" "" "" "" "" "" 9
  add ddr reads_1 56 close 512 nt 8 1 "" "" 7
  add ddr data_varied_u8 56 close 512 nt 8 2 varied "" 9
  add ddr cores_28 28 close "" "" "" "" "" "" 9
  add hbm reads_4 56 close 512 nt 8 4 "" "" 10
  add hbm cores_36 36 close "" "" "" "" "" "" 8
  add hbm cores_42 42 close "" "" "" "" "" "" 8
  add hbm cores_48 48 close "" "" "" "" "" "" 7
  add hbm cores_52 52 close "" "" "" "" "" "" 7
  add hbm width256_u8 56 close 256 nt 8 "" "" "" 7
  add hbm store_reg_u8 56 close 512 reg 8 "" "" "" 7
  add hbm pad_67 56 close 512 nt 8 2 const 67 7
  local total=${#configs[@]} rep shift_by k i tier name cores bind width store unroll reads init pad est node ntimes
  for rep in $(seq 1 "${REPEATS}"); do
    log "repeat ${rep}"
    shift_by=$(((rep - 1) * total / REPEATS))
    for k in $(seq 0 $((total - 1))); do
      i=$(((k + shift_by) % total))
      IFS='|' read -r tier name cores bind width store unroll reads init pad est <<<"${configs[$i]}"
      node="${S0_HBM}"
      ntimes=300
      if [[ "${tier}" == ddr ]]; then node="${S0_DDR}"; ntimes=150; fi
      counted "e7c_${tier}_${name}_r${rep}" "${node}" "${cores}" "${bind}" "${est}" --kernel mix --width "${width}" \
        --store "${store}" --unroll "${unroll}" --reads "${reads}" --pad "${pad:-0}" --init "${init}" \
        --elements "${ARRAY_E}" --ntimes "${ntimes}"
    done
    # the read-only kernel with constants, the E6 reference, once per repeat on each tier
    counted "e7c_hbm_read_const_r${rep}" "${S0_HBM}" 56 close 7 --kernel read --init const --elements "${READ_E}" --ntimes 300
    counted "e7c_ddr_read_const_r${rep}" "${S0_DDR}" 56 close 8 --kernel read --init const --elements "${READ_E}" --ntimes 150
  done
}

# Two 120 s reads. stream_gap has no time mode: --ntimes is NOCAP_SUSTAINED_NTIMES if set, else
# the rate of a 100-iteration calibration launch (same pattern, same binding) times 120 s.
block_sustained() {
  local init
  for init in const random; do sustained_one "${init}"; done
}
sustained_one() {
  local init="$1" ntimes
  if [[ -n "${NOCAP_SUSTAINED_NTIMES:-}" ]]; then
    ntimes="${NOCAP_SUSTAINED_NTIMES}"
  else
    counted "nocap_sustained_cal_hbm_${init}" "${S0_HBM}" "${S0_CORES}" close 6 \
      --kernel read --init "${init}" --elements "${READ_E}" --ntimes "${CAL_NTIMES}"
    if ((DRY)); then
      ntimes="<${SUSTAINED_S}s-at-calibrated-rate>"
    else
      ntimes="$("${PY}" "${CHECK}" calibrate "${OUT}/records/nocap_sustained_cal_hbm_${init}.json" --seconds "${SUSTAINED_S}")"
      log "sustained ${init}: --ntimes ${ntimes} for ${SUSTAINED_S} s"
    fi
  fi
  counted "nocap_sustained_read_hbm_${init}" "${S0_HBM}" "${S0_CORES}" close $((SUSTAINED_S + 5)) \
    --kernel read --init "${init}" --elements "${READ_E}" --ntimes "${ntimes}"
}

# The 10 ms sampling the burst test needs, tried for 1 s on the idle node: does perf accept -I 10
# with FAST_EVENTS (msr/aperf/, msr/mperf/ included), and does turbostat run at 10 ms?
probe_sampling() {
  if ((DRY)); then
    plan 8 "probes: perf -I 10 FAST_EVENTS 1 s; turbostat --interval 0.01 x 100 (idle node)"
    return 0
  fi
  check_alone
  local dir="${OUT}/system/probes" fast rc=0
  mkdir -p "${dir}"
  fast="$("${PY}" "${CHECK}" events --set fast)"
  echo "${fast}" >"${dir}/fast_events.txt"
  sudo -n /usr/bin/perf stat -a --per-socket -I 10 -x, -e "${fast}" -- sleep 1 >"${dir}/perf_10ms_idle.csv" 2>&1 || rc=$?
  log "probe perf -I 10 FAST_EVENTS: exit ${rc}, $(grep -c ',S0,' "${dir}/perf_10ms_idle.csv" || true) socket-0 rows"
  local -a fast_ts
  read -ra fast_ts <<<"$("${PY}" "${CHECK}" turbostat-command --cpus "${FIRST_CPUS}" --interval 0.01 --chunk 100)"
  rc=0
  "${fast_ts[@]}" >"${dir}/turbostat_10ms_idle.txt" 2>&1 || rc=$?
  log "probe turbostat 10 ms: exit ${rc}, $(wc -l <"${dir}/turbostat_10ms_idle.txt") lines"
}

# The drift anchor of the HBM-ceiling campaign: E6's 56-core read, constants and random, rotated.
block_anchor() {
  local inits=(const random) rep k init
  probe_sampling
  for rep in $(seq 1 "${REPEATS}"); do
    log "repeat ${rep}"
    for k in 0 1; do
      init="${inits[$(((k + rep - 1) % 2))]}"
      counted "anchor_read_hbm_${init}_r${rep}" "${S0_HBM}" "${S0_CORES}" close 13 \
        --kernel read --init "${init}" --elements "${READ_E}" --ntimes 600
    done
  done
}

# ---------------------------------------------------------------- HBM-ceiling lever blocks
# group LABEL EST MODE SPEC...: one launch of one or more stream_gap processes started together, with one perf
# session, one turbostat session and the thermal watchdog over the whole group (EST: dry-run wall time, s).
#   MODE std:  perf BASE_EVENTS at 100 ms, turbostat at 100 ms in 5 s chunks (as `counted`)
#   MODE fast: perf FAST_EVENTS at 10 ms, one turbostat run at 10 ms sized to EST + 3 s (the burst test)
#   SPEC "CPUS|NODE|THREADS|BIND|ENV|ARGS": numactl --physcpubind=CPUS --membind=NODE, OMP_NUM_THREADS=THREADS,
#   OMP_PROC_BIND=BIND, extra environment ENV (space separated VAR=VALUE, or -), stream_gap ARGS; @T@ in ARGS
#   becomes a common CLOCK_REALTIME start (now + GROUP_LEAD_S) for the processes of the launch.
# Each process writes records/LABEL.p<i>.json (--out); they are joined into records/LABEL.json, one line each.
GROUP_LEAD_S=5
group() {
  local label="$1" est="$2" mode="$3" s cpus node threads bind envs args desc="" n=0
  shift 3
  if ((DRY)); then
    for s in "$@"; do
      IFS='|' read -r cpus node threads bind envs args <<<"${s}"
      desc+="${n:+ }{${threads}t ${bind} cpus ${cpus} membind ${node}$([[ "${envs}" == - ]] || echo " ${envs}"): stream_gap ${args}}"
      n=$((n + 1))
    done
    plan "${est}" "${label} [${mode}]${desc}"
    return 0
  fi
  check_alone
  LABEL="${label}"
  local rec="${OUT}/records/${label}" pid tpid wpid prc=0 rc=0 start i
  if [[ -e "${rec}.json" ]]; then log "refusing to overwrite ${rec}.json"; exit 1; fi
  start="$(awk -v now="$(date +%s.%N)" -v lead="${GROUP_LEAD_S}" 'BEGIN {printf "%.3f", now + lead}')"
  date +%s.%N >"${rec}.launch_epoch"
  (
    pids=()
    i=0
    for s in "$@"; do
      IFS='|' read -r cpus node threads bind envs args <<<"${s}"
      [[ "${envs}" == - ]] && envs=""
      # shellcheck disable=SC2086 # ENV and ARGS are word lists
      env ${envs} OMP_NUM_THREADS="${threads}" OMP_PLACES=cores OMP_PROC_BIND="${bind}" \
        numactl --physcpubind="${cpus}" --membind="${node}" "${BUILD}/stream_gap" --label "${label}" \
        --out "${rec}.p${i}.json" ${args//@T@/${start}} &
      pids+=($!)
      i=$((i + 1))
    done
    status=0
    for p in "${pids[@]}"; do wait "${p}" || status=1; done
    exit "${status}"
  ) &
  pid=$!
  if [[ "${mode}" == fast ]]; then
    local -a ts
    read -ra ts <<<"$("${PY}" "${CHECK}" turbostat-command --cpus "${FIRST_CPUS}" --interval 0.01 \
      --chunk "$(awk -v e="${est}" 'BEGIN {printf "%d", (e + 3) / 0.01}')")"
    "${ts[@]}" >"${rec}.turbostat.txt" 2>&1 &
  else
    sample_turbostat "${pid}" "${rec}.turbostat.txt" &
  fi
  tpid=$!
  watchdog "${pid}" 0 &
  wpid=$!
  if [[ "${mode}" == fast ]]; then
    sudo -n /usr/bin/perf stat -a --per-socket -I 10 -x, -e "${FAST}" \
      -- tail -s 0.01 --pid="${pid}" -f /dev/null >"${rec}.perf.csv" 2>&1 || prc=$?
  else
    sudo -n /usr/bin/perf stat -a --per-socket -I 100 -x, -e "${EVENTS}" \
      -- tail -s 0.1 --pid="${pid}" -f /dev/null >"${rec}.perf.csv" 2>&1 || prc=$?
  fi
  wait "${pid}" || rc=$?
  wait "${wpid}" || true
  wait "${tpid}" || log "turbostat session of ${label} failed: $(tail -n 3 "${rec}.turbostat.txt")"
  for ((i = 0; i < $#; i++)); do
    if [[ -e "${rec}.p${i}.json" ]]; then cat "${rec}.p${i}.json" >>"${rec}.json"; rm -f "${rec}.p${i}.json"; fi
  done
  gzip -n "${rec}.perf.csv" "${rec}.turbostat.txt"
  if [[ -e "${OUT}/ABORT_THERMAL" ]]; then log "thermal stop during ${label}: $(cat "${OUT}/ABORT_THERMAL")"; exit 3; fi
  if ((prc)); then log "perf session of ${label} failed (${prc})"; exit 1; fi
  check_pcu_thermal "${rec}.perf.csv.gz"
  "${PY}" "${CHECK}" summary "${rec}.perf.csv.gz" | tee -a "${OUT}/system/nocap_summary.txt" >>"${OUT}/run.log"
  if ((rc)); then log "${label} exited ${rc}"; exit 1; fi
}

# rotate NAME...: run the configurations (functions cfg_<name> taking the repeat) in an order rotated per repeat.
rotate() {
  local -a names=("$@")
  local total=${#names[@]} rep shift_by k
  for rep in $(seq 1 "${REPEATS}"); do
    log "repeat ${rep}"
    shift_by=$(((rep - 1) * total / REPEATS))
    for k in $(seq 0 $((total - 1))); do
      "cfg_${names[$(((k + shift_by) % total))]}" "${rep}"
    done
  done
}

# cpus_of SOCKET FIRST COUNT: COUNT consecutive CPUs of a socket from its FIRST-th core (0-based)
cpus_of() {
  local base
  base="$([[ "$1" == 0 ]] && echo "${S0_FIRST_CPU}" || echo "${S1_FIRST_CPU}")"
  echo "$((base + $2))-$((base + $2 + $3 - 1))"
}
LEVER_S=6      # seconds of timed passes per launch (--seconds)
LEVER_EST=11   # wall time of one 6 s launch: about 1.5 s set-up, 6 s, 0.5 s check, 2.5 s turbostat chunk
# one LABEL CORES BIND NODE ARGS...: one process of CORES threads placed by BIND over socket 0's 56 cores (as
# `counted`: close = the first CORES cores, spread = spread over the socket), time-based (--seconds LEVER_S)
one() {
  local label="$1" cores="$2" bind="$3" node="$4"
  shift 4
  group "${label}" "${LEVER_EST}" std "$(cpus_of 0 0 56)|${node}|${cores}|${bind}|-|$* --seconds ${LEVER_S}"
}

# mix: the read:write mix at 56 cores on socket 0's HBM (A, traffic shape)
block_mix() {
  local m
  for m in read_random read_const k4nt_random k4nt_const k3nt_random k3nt_const k2nt_random k2nt_const \
    k1nt_random k1nt_const k0nt k2reg_random k1reg_random k0reg; do
    eval "cfg_mix_${m}() { mix_one ${m} \"\$1\"; }"
  done
  rotate mix_read_random mix_read_const mix_k4nt_random mix_k4nt_const mix_k3nt_random mix_k3nt_const \
    mix_k2nt_random mix_k2nt_const mix_k1nt_random mix_k1nt_const mix_k0nt mix_k2reg_random mix_k1reg_random mix_k0reg
}
mix_one() {
  local m="$1" rep="$2" kind init reads store
  kind="${m%%_*}"
  init="${m#*_}"
  [[ "${init}" == "${m}" ]] && init=const
  if [[ "${kind}" == read ]]; then
    one "mix_${m}_r${rep}" 56 close "${S0_HBM}" --kernel read --init "${init}" --elements "${READ_E}"
    return
  fi
  reads="${kind:1:1}"
  store="${kind:2}"
  one "mix_${m}_r${rep}" 56 close "${S0_HBM}" --kernel mix --reads "${reads}" --store "${store}" --unroll 8 \
    --width 512 --init "${init}" --elements "${ARRAY_E}"
}

# cores: core count and layout at fixed traffic (read, random) (B, power budget)
block_cores() {
  local c b
  local -a names=()
  for c in 28 36 42 48 56; do eval "cfg_cores_${c}c() { one cores_${c}_close_r\$1 ${c} close \"\${S0_HBM}\" --kernel read --init random --elements \"\${READ_E}\"; }"; names+=("cores_${c}c"); done
  for c in 28 32 42 48; do eval "cfg_cores_${c}s() { one cores_${c}_spread_r\$1 ${c} spread \"\${S0_HBM}\" --kernel read --init random --elements \"\${READ_E}\"; }"; names+=("cores_${c}s"); done
  rotate "${names[@]}"
}

# conc: request concurrency per core (streams, software prefetch) and vector width (A, B)
block_conc() {
  local spec c name opts
  local -a names=()
  for spec in "56:s4:--streams 4" "56:s8:--streams 8" "56:pf32h1:--pf 32 --hint 1" "56:s4pf32h1:--streams 4 --pf 32 --hint 1" \
    "56:w256:--width 256" "42:s4:--streams 4" "42:s4pf32h1:--streams 4 --pf 32 --hint 1" "28:s4:--streams 4" \
    "28:s8:--streams 8" "28:pf8h1:--pf 8 --hint 1" "28:pf16h1:--pf 16 --hint 1" "28:pf32h1:--pf 32 --hint 1" \
    "28:pf64h1:--pf 64 --hint 1" "28:pf32h0:--pf 32 --hint 0" "28:s4pf32h1:--streams 4 --pf 32 --hint 1" "28:w256:--width 256"; do
    IFS=: read -r c name opts <<<"${spec}"
    eval "cfg_conc_${c}_${name}() { one conc_${c}_${name}_r\$1 ${c} close \"\${S0_HBM}\" --kernel read --init random --elements \"\${READ_E}\" ${opts}; }"
    names+=("conc_${c}_${name}")
  done
  rotate "${names[@]}"
}

# heat: power without traffic on the cores that do not stream (B, the power-sharing hypothesis), and a
# heater on the other package as the control (PL1 is per package)
HEAT_S=8
HEAT_EST=14
block_heat() {
  local rd="--kernel read --init random --elements ${READ_E} --seconds ${HEAT_S} --start-at @T@"
  eval "cfg_heat_42_idle() { group heat_42_idle_r\$1 ${HEAT_EST} std \"\$(cpus_of 0 0 42)|\${S0_HBM}|42|close|-|${rd}\"; }"
  local sp
  for sp in pause tpause fma; do
    eval "cfg_heat_42_${sp}() { group heat_42_${sp}_r\$1 ${HEAT_EST} std \"\$(cpus_of 0 0 42)|\${S0_HBM}|42|close|-|${rd}\" \"\$(cpus_of 0 42 14)|\${S0_DDR}|14|close|-|--kernel spin --spin ${sp} --seconds ${HEAT_S} --start-at @T@\"; }"
  done
  eval "cfg_heat_28_idle() { group heat_28_idle_r\$1 ${HEAT_EST} std \"\$(cpus_of 0 0 28)|\${S0_HBM}|28|close|-|${rd}\"; }"
  eval "cfg_heat_28_fma() { group heat_28_fma_r\$1 ${HEAT_EST} std \"\$(cpus_of 0 0 28)|\${S0_HBM}|28|close|-|${rd}\" \"\$(cpus_of 0 28 28)|\${S0_DDR}|28|close|-|--kernel spin --spin fma --seconds ${HEAT_S} --start-at @T@\"; }"
  eval "cfg_heat_56_s1fma() { group heat_56_s1fma_r\$1 ${HEAT_EST} std \"\$(cpus_of 0 0 56)|\${S0_HBM}|56|close|-|${rd}\" \"\$(cpus_of 1 0 56)|\${S1_DDR}|56|close|-|--kernel spin --spin fma --seconds ${HEAT_S} --start-at @T@\"; }"
  rotate heat_42_idle heat_42_pause heat_42_tpause heat_42_fma heat_28_idle heat_28_fma heat_56_s1fma
}

# pages: working-set size and transparent huge pages (A)
block_pages() {
  local spec name elements thp
  local -a names=()
  for spec in "256m:33554432:-1" "1g:134217728:-1" "4g:536870912:-1" "8g:1073741824:-1" "16g:2147483648:-1" \
    "8g_thp0:1073741824:0" "8g_thp1:1073741824:1"; do
    IFS=: read -r name elements thp <<<"${spec}"
    eval "cfg_pages_${name}() { one pages_${name}_r\$1 56 close \"\${S0_HBM}\" --kernel read --init random --elements ${elements} --thp ${thp}; }"
    names+=("pages_${name}")
  done
  rotate "${names[@]}"
}

# burst: bandwidth per pass from an idle start, 6 cycles of 2.5 s on / 6 s idle, perf and turbostat at 10 ms (C)
BURST="2.5,6,6"
BURST_EST=56
block_burst() {
  local env="OMP_WAIT_POLICY=passive"
  eval "cfg_burst_read_const() { group burst_read_const_r\$1 ${BURST_EST} fast \"\$(cpus_of 0 0 56)|\${S0_HBM}|56|close|${env}|--kernel read --init const --elements \${READ_E} --burst ${BURST}\"; }"
  eval "cfg_burst_read_random() { group burst_read_random_r\$1 ${BURST_EST} fast \"\$(cpus_of 0 0 56)|\${S0_HBM}|56|close|${env}|--kernel read --init random --elements \${READ_E} --burst ${BURST}\"; }"
  eval "cfg_burst_copy_const() { group burst_copy_const_r\$1 ${BURST_EST} fast \"\$(cpus_of 0 0 56)|\${S0_HBM}|56|close|${env}|--kernel mix --reads 1 --store nt --unroll 8 --width 512 --init const --elements \${ARRAY_E} --burst ${BURST}\"; }"
  eval "cfg_burst_read28_const() { group burst_read28_const_r\$1 ${BURST_EST} fast \"\$(cpus_of 0 0 28)|\${S0_HBM}|28|close|${env}|--kernel read --init const --elements \${READ_E} --burst ${BURST}\"; }"
  rotate burst_read_const burst_read_random burst_copy_const burst_read28_const
}

# tiers: HBM and DDR read together on socket 0 (k cores on DDR, 56 - k on HBM), DDR-alone controls, and both
# sockets at once (D)
TIER_S=8
TIER_EST=14
block_tiers() {
  local rd="--kernel read --init random --elements ${READ_E} --seconds ${TIER_S} --start-at @T@" k
  local -a names=()
  for k in 4 8 14; do
    eval "cfg_tiers_split_${k}() { group tiers_split_d${k}_r\$1 ${TIER_EST} std \"\$(cpus_of 0 0 $((56 - k)))|\${S0_HBM}|$((56 - k))|close|-|${rd}\" \"\$(cpus_of 0 $((56 - k)) ${k})|\${S0_DDR}|${k}|close|-|${rd}\"; }"
    names+=("tiers_split_${k}")
  done
  for k in 8 14; do
    eval "cfg_tiers_ddr_${k}() { group tiers_ddr_d${k}_r\$1 ${TIER_EST} std \"\$(cpus_of 0 $((56 - k)) ${k})|\${S0_DDR}|${k}|close|-|${rd}\"; }"
    names+=("tiers_ddr_${k}")
  done
  eval "cfg_tiers_s01_read() { group tiers_s01_read_r\$1 ${TIER_EST} std \"\$(cpus_of 0 0 56)|\${S0_HBM}|56|close|-|${rd}\" \"\$(cpus_of 1 0 56)|\${S1_HBM}|56|close|-|${rd}\"; }"
  local cp="--kernel mix --reads 1 --store nt --unroll 8 --width 512 --init random --elements ${ARRAY_E} --seconds ${TIER_S} --start-at @T@"
  eval "cfg_tiers_s01_copy() { group tiers_s01_copy_r\$1 ${TIER_EST} std \"\$(cpus_of 0 0 56)|\${S0_HBM}|56|close|-|${cp}\" \"\$(cpus_of 1 0 56)|\${S1_HBM}|56|close|-|${cp}\"; }"
  names+=(tiers_s01_read tiers_s01_copy)
  rotate "${names[@]}"
}

# floor: phase 3, the 2.0 GHz uncore minimum set by the administrators. The 350 W reference configurations again,
# same functions, labels and lengths as their blocks (anchor, mix, cores, tiers), in one rotation, then the 120 s
# sustained random read with its calibration launch, last.
FLOOR_KHZ=2000000
block_floor() {
  local init m c
  for init in const random; do
    eval "cfg_anchor_${init}() { counted anchor_read_hbm_${init}_r\$1 \"\${S0_HBM}\" \"\${S0_CORES}\" close 13 --kernel read --init ${init} --elements \"\${READ_E}\" --ntimes 600; }"
  done
  for m in read_random read_const k1nt_random k1nt_const k2nt_random k0nt; do
    eval "cfg_mix_${m}() { mix_one ${m} \"\$1\"; }"
  done
  for c in 28 42 48 56; do
    eval "cfg_cores_${c}c() { one cores_${c}_close_r\$1 ${c} close \"\${S0_HBM}\" --kernel read --init random --elements \"\${READ_E}\"; }"
  done
  local rd="--kernel read --init random --elements ${READ_E} --seconds ${TIER_S} --start-at @T@"
  local cp="--kernel mix --reads 1 --store nt --unroll 8 --width 512 --init random --elements ${ARRAY_E} --seconds ${TIER_S} --start-at @T@"
  eval "cfg_tiers_s01_read() { group tiers_s01_read_r\$1 ${TIER_EST} std \"\$(cpus_of 0 0 56)|\${S0_HBM}|56|close|-|${rd}\" \"\$(cpus_of 1 0 56)|\${S1_HBM}|56|close|-|${rd}\"; }"
  eval "cfg_tiers_s01_copy() { group tiers_s01_copy_r\$1 ${TIER_EST} std \"\$(cpus_of 0 0 56)|\${S0_HBM}|56|close|-|${cp}\" \"\$(cpus_of 1 0 56)|\${S1_HBM}|56|close|-|${cp}\"; }"
  rotate anchor_const anchor_random mix_read_random mix_read_const mix_k1nt_random mix_k1nt_const mix_k2nt_random \
    mix_k0nt cores_28c cores_42c cores_48c cores_56c tiers_s01_read tiers_s01_copy
  sustained_one random
}
# The floor block's precondition, read as an unprivileged user: both packages' uncore minimum at FLOOR_KHZ.
floor_guard() {
  local f n=0 v
  if ((DRY)); then
    echo "  guard: uncore min_freq_khz must read ${FLOOR_KHZ} on both packages (else the block stops before any launch)"
    return 0
  fi
  : >"${OUT}/system/uncore_floor.txt"
  for f in /sys/devices/system/cpu/intel_uncore_frequency/package_*_die_*/min_freq_khz; do
    [[ -r "${f}" ]] || continue
    v="$(<"${f}")"
    echo "${f}: ${v}" >>"${OUT}/system/uncore_floor.txt"
    if [[ "${v}" != "${FLOOR_KHZ}" ]]; then log "uncore floor not set: ${f} reads ${v}, expected ${FLOOR_KHZ}"; exit 4; fi
    n=$((n + 1))
  done
  if ((n != 2)); then log "expected two uncore domains, found ${n}"; exit 4; fi
  log "uncore floor: both packages' min_freq_khz read ${FLOOR_KHZ}"
}

run_block() {
  case "${BLOCK}" in
    smoke) block_smoke ;;
    e6) block_e6 ;;
    ustreams) run_part ustreams ;;
    e7c) block_e7c ;;
    uloaded) run_part uloaded ;;
    sustained) block_sustained ;;
    dual) run_part udual HW_BENCH_UDUAL_READS_ONLY=1 ;;
    anchor) block_anchor ;;
    mix) block_mix ;;
    cores) block_cores ;;
    conc) block_conc ;;
    heat) block_heat ;;
    pages) block_pages ;;
    burst) block_burst ;;
    tiers) block_tiers ;;
    floor) block_floor ;;
  esac
}

# ---------------------------------------------------------------- dry run
if ((DRY)); then
  # A synthetic Flat-quadrant topology; on the node every id comes from hwbench.topology.
  S0_CPUS=0-55 S0_CORES=56 S0_HBM=2 S0_DDR=0 S0_FIRST_CPU=0
  S1_CPUS=56-111 S1_HBM=3 S1_DDR=1 S1_FIRST_CPU=56 FIRST_CPUS=0,56
  echo "nocap block ${BLOCK} (dry run; NUMA ids shown for the synthetic topology, rediscovered on the node)"
  if [[ -f "${SNAPSHOT_SCRIPT}" ]]; then
    echo "  node-state snapshot: ${SNAPSHOT_SCRIPT} at start and end"
  else
    echo "  node-state snapshot: MISSING ${SNAPSHOT_SCRIPT} (the block would fail)"
  fi
  if [[ "${BLOCK}" == floor ]]; then floor_guard; fi
  run_block
  case "${BLOCK}" in
    ustreams | uloaded | dual) setup=150 ;;  # nocap.sbatch build, run_campaign build and system info, snapshots
    smoke) setup=170 ;;                     # the same and the stream_gap build
    *) setup=90 ;;                          # nocap.sbatch build, stream_gap build, snapshots
  esac
  awk -v b="${BLOCK}" -v n="${LAUNCHES}" -v t="${TOTAL}" -v s="${setup}" 'BEGIN {
    printf "%s: %d launches, ~%.1f min of launches + ~%.1f min set-up = ~%.1f min (queue wait not included)\n",
      b, n, t / 60, s / 60, (t + s) / 60 }'
  exit 0
fi

# ---------------------------------------------------------------- on the node
[[ -n "${SLURM_JOB_ID:-}" && "${HW_BENCH_EXCLUSIVE:-}" == 1 ]] || {
  echo "nocap_campaign.sh runs only inside the exclusive allocation of slurm/nocap.sbatch" >&2
  exit 2
}
HOST="$(hostname -s)"
FLAT_NODE="$("${PY}" -c "import sys; sys.path.insert(0, '${STAGE}/src'); from hwbench.execution import flat_node; print(flat_node())")"
[[ "${HOST}" == "${FLAT_NODE}" && "${HOST}" == "${HW_BENCH_NOCAP_NODE:-}" ]] || {
  echo "on ${HOST}; the campaign runs only on ${FLAT_NODE} (HW_BENCH_NOCAP_NODE=${HW_BENCH_NOCAP_NODE:-})" >&2
  exit 2
}
if [[ -e "${OUT}/system/nocap_campaign.json" ]]; then
  echo "${OUT} already holds a campaign; use a fresh directory" >&2
  exit 2
fi
mkdir -p "${OUT}/records" "${OUT}/system" "${BUILD}"
CHECKED="${OUT}/system/nocap_checked.txt"
STARTED=0
ENDED=0
on_exit() {
  local rc=$? p status=failed
  trap - EXIT
  for p in $(jobs -p); do kill_tree "${p}"; done
  if ((rc)); then
    if ((STARTED && !ENDED)); then bash "${SNAPSHOT_SCRIPT}" "${OUT}/system/node_state_end" >/dev/null 2>&1 || true; fi
    if [[ -e "${OUT}/ABORT_THERMAL" ]]; then status=thermal_abort; else echo "exit ${rc} at $(date -u +%FT%TZ)" >"${OUT}/FAILED"; fi
    meta status "\"${status}\"" exit_code "${rc}" finished_utc "\"$(date -u +%FT%TZ)\"" >/dev/null 2>&1 || true
  fi
  exit "${rc}"
}
trap on_exit EXIT

log "block ${BLOCK} on ${HOST}, job ${SLURM_JOB_ID}"
for _ in $(seq 1 120); do
  awk '{exit !($1 < 0.5)}' /proc/loadavg && break
  sleep 5
done
awk '{exit !($1 < 0.5)}' /proc/loadavg || { log "node not idle: $(cat /proc/loadavg)"; exit 1; }
check_alone own

# NUMA ids and CPU lists from the node, never assumed; anything but Flat quadrant is refused.
"${PY}" -m hwbench.topology --expect-mode flat --output "${OUT}/system/topology.json" 2>&1 | tee -a "${OUT}/run.log" ||
  { log "topology discovery failed"; exit 1; }
TOPOLOGY="$("${PY}" "${CHECK}" topology "${OUT}/system/topology.json" --status /proc/self/status)" ||
  { log "topology refused"; exit 1; }
eval "${TOPOLOGY}"
log "socket 0: CPUs ${S0_CPUS}, DDR node ${S0_DDR}, HBM node ${S0_HBM}; socket 1: CPUs ${S1_CPUS}, DDR node ${S1_DDR}, HBM node ${S1_HBM}"

node_state start
STARTED=1
if [[ "${BLOCK}" == floor ]]; then floor_guard; fi

# Thermal stop: TjMax once per block, package temperatures from coretemp (no sudo).
TEMP_INPUTS=()
CRITS=()
for label in /sys/devices/platform/coretemp.*/hwmon/hwmon*/temp*_label; do
  [[ -r "${label}" ]] || continue
  if [[ "$(<"${label}")" == "Package id "* ]]; then
    TEMP_INPUTS+=("${label%_label}_input")
    CRITS+=("${label%_label}_crit")
  fi
done
if ((${#TEMP_INPUTS[@]} != 2)); then log "expected two coretemp package sensors, found ${#TEMP_INPUTS[@]}"; exit 1; fi
TJMAX="$("${PY}" "${CHECK}" tjmax --snapshot "${OUT}/system/node_state_start" --crit "${CRITS[@]}")" ||
  { log "TjMax not found"; exit 1; }
eval "${TJMAX}"
LIMIT_MC="$(awk -v t="${TJMAX_C}" -v m="${THERMAL_MARGIN_C}" 'BEGIN {printf "%d", (t - m) * 1000}')"
log "thermal stop at ${LIMIT_MC} mC: TjMax ${TJMAX_C} C from ${TJMAX_SOURCE} (${TJMAX_FILE}); turbostat TCC ${TURBOSTAT_TCC_C}, coretemp crit ${CORETEMP_CRIT_C}"
read -ra TURBOSTAT <<<"$("${PY}" "${CHECK}" turbostat-command --cpus "${FIRST_CPUS}")"
EVENTS="$("${PY}" -c "import sys; sys.path.insert(0, '${STAGE}/src'); from hwbench import uncore; print(','.join(uncore.BASE_EVENTS.values()))")"
echo "${EVENTS}" >"${OUT}/system/perf_events.txt"
FAST="$("${PY}" "${CHECK}" events --set fast)"
echo "${TURBOSTAT[*]}" >"${OUT}/system/turbostat_command.txt"

meta schema_version 1 campaign_id "\"$(basename "${OUT}")\"" block "\"${BLOCK}\"" \
  launch_method '"slurm_exclusive"' slurm_job_id "\"${SLURM_JOB_ID}\"" node "\"${HOST}\"" \
  started_utc "\"$(date -u +%FT%TZ)\"" status '"running"' \
  declared '{"power_cap": "none", "core_clock_mhz": 1900, "core_clock": "nominally fixed", "source": "the administrators reconfiguration of the node; declared, not measured here"}' \
  measured_readback '{"node_state": ["system/node_state_start", "system/node_state_end"], "turbostat_per_launch": "records/<launch>.turbostat.txt.gz (Bzy_MHz, PkgWatt, RAMWatt, UncMHz, PkgTmp per package, 100 ms)", "perf_per_launch": "records/<launch>.perf.csv.gz (CAS bytes, package and DRAM energy, uncore and PCU clocks, PCU power- and thermal-limit cycles, 100 ms)", "summary": "system/nocap_summary.txt"}' \
  thermal_stop "{\"tjmax_c\": ${TJMAX_C}, \"tjmax_source\": \"${TJMAX_SOURCE}\", \"tjmax_file\": \"${TJMAX_FILE}\", \"turbostat_tcc_c\": \"${TURBOSTAT_TCC_C}\", \"coretemp_crit_c\": \"${CORETEMP_CRIT_C}\", \"margin_c\": ${THERMAL_MARGIN_C}, \"limit_mc\": ${LIMIT_MC}, \"poll_s\": 1, \"pcu_thermal_cycles\": \"steady state: first 2 s and last 0.5 s of each launch excluded\"}" \
  topology "{\"s0_cpus\": \"${S0_CPUS}\", \"s0_ddr\": ${S0_DDR}, \"s0_hbm\": ${S0_HBM}, \"s1_cpus\": \"${S1_CPUS}\", \"s1_ddr\": ${S1_DDR}, \"s1_hbm\": ${S1_HBM}}" \
  options "{\"HW_BENCH_SKIP_ISA\": \"${HW_BENCH_SKIP_ISA:-}\", \"NOCAP_SUSTAINED_NTIMES\": \"${NOCAP_SUSTAINED_NTIMES:-}\", \"STREAMGAP_REPEATS\": ${REPEATS}}" \
  replicates '{"smoke": "run_campaign.py uidle + one counted 56-core HBM read", "e6": "scripts/streamgap_e6.sh (flat-streamgap_e6-20261019T212743Z)", "ustreams": "run_campaign.py ustreams (flat-ustreams-20261019T205225Z)", "e7c": "scripts/streamgap_e7c.sh (flat-streamgap_e7c-20261101T103151Z)", "uloaded": "run_campaign.py uloaded (flat-uloaded-20261019T211812Z)", "sustained": "new: two 120 s counted reads", "dual": "run_campaign.py udual, read cases (flat-udual-20261031T182202Z)", "anchor": "HBM ceiling: E6 56-core read, constants and random (flat-streamgap_e6-20261019T212743Z, flat-nocap_e6-20261209T121515Z)"}' \
  source_sha256 "$(cd "${STAGE}" && "${PY}" -c 'import hashlib, json, sys; print(json.dumps({p: hashlib.sha256(open(p, "rb").read()).hexdigest() for p in sys.argv[1:]}))' \
    scripts/nocap_campaign.sh scripts/nocap_check.py benchmarks/streamgap/stream_gap.c scripts/run_campaign.py src/hwbench/execution.py)"

if [[ "${BLOCK}" == floor ]]; then
  meta uncore_floor "{\"declared_min_khz\": ${FLOOR_KHZ}, \"source\": \"the administrators, 2026-12-14, through sysfs min_freq_khz on both packages\", \"readback\": \"system/uncore_floor.txt\", \"power_limit\": \"PL1 350 W unchanged (system/node_state_start)\"}"
fi
case "${BLOCK}" in
  smoke | e6 | e7c | sustained | anchor | mix | cores | conc | heat | pages | burst | tiers | floor)
    gcc -O3 -march=sapphirerapids -fopenmp -std=gnu11 -Wall -Wextra -o "${BUILD}/stream_gap" \
      "${STAGE}/benchmarks/streamgap/stream_gap.c"
    ;;
esac

run_block

node_state end
ENDED=1
meta status '"completed"' finished_utc "\"$(date -u +%FT%TZ)\""
touch "${OUT}/COMPLETED"
log done
