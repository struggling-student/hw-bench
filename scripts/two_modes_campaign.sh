#!/usr/bin/env bash
# One block of the two-mode campaign (Flat Quadrant and Flat SNC4, one case list in roles:
# src/hwbench/two_modes.py), run ON the node inside the exclusive allocation of slurm/two_modes.sbatch,
# or, with HW_BENCH_DRAINED_SSH=1 (submit_two_modes.sh --ssh), in a direct SSH session on a node that Slurm has
# drained: no job can start there, and the block refuses, and stops, if the drain is lifted or any job appears.
#
# Usage: two_modes_campaign.sh [--dry-run] STAGE OUT MODE BLOCK      (or TWO_MODES_DRY_RUN=1)
#   MODE  quadrant | snc4 (the node must be in it: hwbench.roles.check_mode, exit 2 otherwise)
#   BLOCK smoke | q3a | q3b | q1 | q2q5 | q4 | q6 | q7q8 | q9   (docs/TWO_MODES.md, in this order), then the
#         SNC4 gap blocks gsmoke | gtile | gplace | ghybrid | gddr | gsweep | gfill (SNC4 only: refused on the Quadrant node)
#   --dry-run prints the launches of the block for the mode's topology fixture with a wall-time estimate
#   each and touches nothing (works with bash 3.2 and any Python 3.9+, on a laptop).
# On the node: waits up to 10 min for the node to be idle (load < 0.5), refuses a foreign Slurm job,
# checks the mode, records the node state at start and end (scripts/two_modes_node_state.sh), reads
# TjMax and stops at min(77, TjMax - 5) C package temperature (a watchdog polls coretemp every second,
# writes ABORT_THERMAL and kills the block; TjMax unreadable: no block), builds hardware.cpp with its
# disassembly check (scripts/build_benchmarks.sh) and runs scripts/run_two_modes.py for the block.
# Nothing here changes the node's configuration; sudo is used only for perf stat, turbostat and
# ipmitool sensor. Exit 0 completed, 1 stopped or failed, 2 refused, 3 thermal stop.
set -euo pipefail
DRY="${TWO_MODES_DRY_RUN:-0}"
if [[ "${1:-}" == --dry-run ]]; then
  DRY=1
  shift
fi
STAGE="${1:?staged source tree}"
OUT="${2:?campaign output directory}"
MODE="${3:?mode: quadrant|snc4}"
BLOCK="${4:?block: smoke|q3a|q3b|q1|q2q5|q4|q6|q7q8|q9|gsmoke|gtile|gplace|ghybrid|gddr|gsweep|gfill}"
case "${MODE}" in
  quadrant | snc4) ;;
  *) echo "unknown mode: ${MODE} (quadrant|snc4)" >&2; exit 2 ;;
esac
case "${BLOCK}" in
  smoke | q3a | q3b | q1 | q2q5 | q4 | q6 | q7q8 | q9 | gsmoke | gtile | gplace | ghybrid | gddr | gsweep | gfill) ;;
  *) echo "unknown block: ${BLOCK}" >&2; exit 2 ;;
esac
PY="${TWO_MODES_PYTHON:-python3}"
DRIVER="${STAGE}/scripts/run_two_modes.py"
CHECK="${STAGE}/scripts/nocap_check.py"
STATE_SCRIPT="${STAGE}/scripts/two_modes_node_state.sh"
THERMAL_STOP_C=77
THERMAL_MARGIN_C=5
EXPECTED_TJMAX_C=82

# ---------------------------------------------------------------- dry run
if ((DRY)); then
  echo "two-mode block ${BLOCK} on the ${MODE} node (dry run; nothing runs)"
  echo "  job set-up: idle wait (load < 0.5, up to 10 min), foreign-job check, mode check, node state at start and end,"
  echo "  TjMax readback (thermal stop at min(${THERMAL_STOP_C}, TjMax - ${THERMAL_MARGIN_C}) C), build and disassembly check"
  if [[ ! -f "${STATE_SCRIPT}" ]]; then echo "  node-state script MISSING: scripts/two_modes_node_state.sh (the block would fail)"; fi
  exec "${PY}" "${DRIVER}" --dry-run --fixture "${MODE}" --block "${BLOCK}"
fi

# ---------------------------------------------------------------- on the node
case "${MODE}:${BLOCK}" in
  quadrant:gsmoke | quadrant:gtile | quadrant:gplace | quadrant:ghybrid | quadrant:gddr | quadrant:gsweep | quadrant:gfill)
    echo "block ${BLOCK} is SNC4 only (every case is n/a under Quadrant)" >&2
    exit 2
    ;;
esac
JOB="${SLURM_JOB_ID:-}"
if [[ -n "${JOB}" && "${HW_BENCH_EXCLUSIVE:-}" == 1 ]]; then
  LAUNCH=slurm_exclusive
  JOB_JSON="\"${JOB}\""
elif [[ -z "${JOB}" && "${HW_BENCH_DRAINED_SSH:-}" == 1 ]]; then
  LAUNCH=ssh_drained
  JOB_JSON=null
else
  echo "two_modes_campaign.sh runs only inside the exclusive allocation of slurm/two_modes.sbatch," >&2
  echo "or over SSH on a node drained in Slurm (HW_BENCH_DRAINED_SSH=1, no SLURM_JOB_ID)" >&2
  exit 2
fi
HOST="$(hostname -s)"
[[ -n "${HW_BENCH_TWO_MODES_NODE:-}" && "${HOST}" == "${HW_BENCH_TWO_MODES_NODE}" ]] || {
  echo "on ${HOST}; this block was submitted for HW_BENCH_TWO_MODES_NODE=${HW_BENCH_TWO_MODES_NODE:-}" >&2
  exit 2
}
if [[ -n "${HW_BENCH_EXPECT_MODE:-}" && "${HW_BENCH_EXPECT_MODE}" != "${MODE}" ]]; then
  echo "HW_BENCH_EXPECT_MODE=${HW_BENCH_EXPECT_MODE} but MODE=${MODE}" >&2
  exit 2
fi
export HW_BENCH_EXPECT_MODE="${MODE}"
export PYTHONPATH="${STAGE}/src${PYTHONPATH:+:${PYTHONPATH}}"
if [[ -e "${OUT}/campaign.json" || -e "${OUT}/system/two_modes_block.json" ]]; then
  echo "$(basename "${OUT}") already holds a campaign; use a fresh directory" >&2
  exit 2
fi
mkdir -p "${OUT}/records" "${OUT}/system"
META="${OUT}/system/two_modes_block.json"
LABEL="set-up"

log() { echo "[$(date -u +%H:%M:%S)] $*" | tee -a "${OUT}/run.log"; }
meta() { "${PY}" "${CHECK}" meta "${META}" "$@"; }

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

# check_drained: over SSH the node must be drained in Slurm, so that no job can be placed on it.
check_drained() {
  local state
  state="$(scontrol show node "${HOST}" 2>/dev/null | grep -o 'State=[^ ]*' || true)"
  if [[ "${state}" != *DRAIN* ]]; then
    log "${HOST} is not drained in Slurm (${state:-state unreadable}): submit the block as a job instead"
    exit 2
  fi
}

# check_alone [own]: no Slurm job but the allocation's own on this node ("own": it must be listed; over SSH there
# is no own job, so every listed job is foreign).
check_alone() {
  local listing="" others try
  for try in 1 2 3; do
    # Job id and state only: other users' names never enter the campaign's logs.
    if listing="$(squeue -h -w "${HOST}" -o '%i %T' 2>&1)"; then
      others="$(awk -v own="${JOB}" '$1 != own' <<<"${listing}")"
      if [[ -n "${others}" ]]; then
        log "foreign Slurm job on ${HOST}: ${others}"
        exit 1
      fi
      if [[ "${1:-}" == own && -n "${JOB}" ]] && ! awk -v own="${JOB}" '$1 == own {found = 1} END {exit !found}' <<<"${listing}"; then
        log "squeue does not list the own job ${JOB} on ${HOST}"
        exit 1
      fi
      return 0
    fi
    sleep 5
  done
  log "squeue failed (${try} tries): ${listing}"
  exit 1
}

abort_thermal() {
  { date -u +%FT%TZ; echo "during: ${LABEL}"; printf '%s\n' "$@"; } >"${OUT}/ABORT_THERMAL"
}
# watchdog PID: every package temperature once a second while PID runs.
watchdog() {
  local pid="$1" f t
  while kill -0 "${pid}" 2>/dev/null; do
    for f in "${TEMP_INPUTS[@]}"; do
      t="$(<"${f}")" || continue
      if ((t >= LIMIT_MC)); then
        abort_thermal "package temperature ${t} mC (${f}) reached the stop at ${LIMIT_MC} mC" \
          "TjMax ${TJMAX_C} C from ${TJMAX_SOURCE} (${TJMAX_FILE})"
        kill_tree "${pid}"
        return 0
      fi
    done
    sleep 1
  done
}

node_state() {
  if [[ ! -f "${STATE_SCRIPT}" ]]; then log "missing scripts/two_modes_node_state.sh in the stage"; exit 1; fi
  bash "${STATE_SCRIPT}" "${OUT}/system/node_state_$1" "${STAGE}" >>"${OUT}/run.log" 2>&1
}

STARTED=0
ENDED=0
on_exit() {
  local rc=$? p status=failed
  trap - EXIT
  for p in $(jobs -p); do kill_tree "${p}"; done
  if ((rc)); then
    if ((STARTED && !ENDED)); then node_state end || true; fi
    if [[ -e "${OUT}/ABORT_THERMAL" ]]; then
      status=thermal_abort
    elif [[ -e "${OUT}/STOPPED" ]]; then
      status=stopped
    else
      echo "exit ${rc} at $(date -u +%FT%TZ)" >"${OUT}/FAILED"
    fi
    meta status "\"${status}\"" exit_code "${rc}" finished_utc "\"$(date -u +%FT%TZ)\"" >/dev/null 2>&1 || true
  fi
  exit "${rc}"
}
trap on_exit EXIT

log "two-mode block ${BLOCK} (${MODE}) on ${HOST}, ${LAUNCH}${JOB:+, job ${JOB}}"
if [[ "${LAUNCH}" == ssh_drained ]]; then check_drained; fi
for _ in $(seq 1 120); do
  awk '{exit !($1 < 0.5)}' /proc/loadavg && break
  sleep 5
done
awk '{exit !($1 < 0.5)}' /proc/loadavg || { log "node not idle: $(cat /proc/loadavg)"; exit 1; }
check_alone own

# The mode check before anything else touches the node: node literals mean different things in the two modes.
"${PY}" -m hwbench.topology --expect-mode flat --expect-numa-mode "${MODE}" --output "${OUT}/system/topology.json" \
  >>"${OUT}/run.log" 2>&1 || { log "mode check failed: not Flat ${MODE} (see run.log)"; exit 2; }

node_state start
STARTED=1

# Thermal stop: TjMax once per block from the turbostat header (else coretemp), package temperatures from coretemp.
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
  { log "TjMax unreadable: no thermal stop, no block"; exit 1; }
eval "${TJMAX}"
# Paths in the logs and metadata are relative to the campaign directory (no cluster path enters the data).
TJMAX_FILE="${TJMAX_FILE//${OUT}\//}"
if [[ "${TJMAX_C}" != "${EXPECTED_TJMAX_C}" ]]; then
  log "note: TjMax reads ${TJMAX_C} C, not the ${EXPECTED_TJMAX_C} C of the earlier campaigns"
fi
LIMIT_MC="$(awk -v t="${TJMAX_C}" -v m="${THERMAL_MARGIN_C}" -v s="${THERMAL_STOP_C}" \
  'BEGIN {l = t - m; if (l > s) l = s; printf "%d", l * 1000}')"
log "thermal stop at ${LIMIT_MC} mC: TjMax ${TJMAX_C} C from ${TJMAX_SOURCE} (${TJMAX_FILE}); turbostat TCC ${TURBOSTAT_TCC_C}, coretemp crit ${CORETEMP_CRIT_C}"

meta schema_version 1 campaign_id "\"$(basename "${OUT}")\"" block "\"${BLOCK}\"" mode "\"${MODE}\"" \
  launch_method "\"${LAUNCH}\"" slurm_job_id "${JOB_JSON}" node "\"${HOST}\"" \
  started_utc "\"$(date -u +%FT%TZ)\"" status '"running"' \
  thermal_stop "{\"tjmax_c\": \"${TJMAX_C}\", \"tjmax_source\": \"${TJMAX_SOURCE}\", \"tjmax_file\": \"${TJMAX_FILE}\", \"turbostat_tcc_c\": \"${TURBOSTAT_TCC_C}\", \"coretemp_crit_c\": \"${CORETEMP_CRIT_C}\", \"margin_c\": ${THERMAL_MARGIN_C}, \"stop_c\": ${THERMAL_STOP_C}, \"limit_mc\": ${LIMIT_MC}, \"poll_s\": 1}" \
  node_state '["system/node_state_start", "system/node_state_end"]' >/dev/null

LABEL="build"
HW_BENCH_BUILD_DIR="${OUT}/build" bash "${STAGE}/scripts/build_benchmarks.sh" >>"${OUT}/run.log" 2>&1 ||
  { log "build or disassembly check failed (see run.log)"; exit 1; }

LABEL="run_two_modes.py --block ${BLOCK}"
log "${LABEL}"
rc=0
"${PY}" "${DRIVER}" --block "${BLOCK}" --output "${OUT}" --binary "${OUT}/build/hardware" >>"${OUT}/run.log" 2>&1 &
pid=$!
watchdog "${pid}" &
wpid=$!
wait "${pid}" || rc=$?
wait "${wpid}" || true
if [[ -e "${OUT}/ABORT_THERMAL" ]]; then log "thermal stop: $(cat "${OUT}/ABORT_THERMAL")"; exit 3; fi
if ((rc)); then log "run_two_modes.py exited ${rc}: $(cat "${OUT}/STOPPED" 2>/dev/null || true)"; exit "${rc}"; fi

node_state end
ENDED=1
meta status '"completed"' finished_utc "\"$(date -u +%FT%TZ)\"" >/dev/null
touch "${OUT}/COMPLETED"
log done
