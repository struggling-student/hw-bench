#!/usr/bin/env bash
# Stage the source and submit one block of the two-mode campaign (scripts/two_modes_campaign.sh) as an
# exclusive allocation of the Quadrant or the SNC4 node. Source the private environment file first;
# no site, node or account value is embedded here, and this script sources nothing itself.
# Usage: submit_two_modes.sh [--print] [--ssh] MODE BLOCK
#   MODE   quadrant (node HW_BENCH_QUADRANT_NODE) | snc4 (node HW_BENCH_SNC4_NODE)
#   BLOCK  smoke | q3a | q3b | q1 | q2q5 | q4 | q6 | q7q8 | q9   (run them in this order, one approved at a time),
#          then the SNC4 gap blocks gsmoke | gtile | gplace | ghybrid | gddr | gsweep | gfill (SNC4 only)
#   --print  print the exact ssh, rsync and job-submission commands, run none of them
#   --ssh    no job: start the block over SSH on a node that is drained in Slurm (the block refuses any other node)
# SNC4: the node has a queued gate job of another study. Set HW_BENCH_SNC4_AFTER_JOB to its job id
# (the block then waits for it with afterany), or HW_BENCH_SNC4_GATE_CLEARED=1 once it has left the queue.
# Optional: HW_BENCH_TIME (Slurm time limit instead of 3 x the dry-run estimate + 15 min),
# HW_BENCH_PYTHON (the local Python used for the estimate).
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PRINT=0
DIRECT=0
while [[ "${1:-}" == --* ]]; do
  case "$1" in
    --print) PRINT=1 ;;
    --ssh) DIRECT=1 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done
MODE="${1:-}"
BLOCK="${2:-}"
case "${MODE}" in
  quadrant) NODE_VAR=HW_BENCH_QUADRANT_NODE ;;
  snc4) NODE_VAR=HW_BENCH_SNC4_NODE ;;
  *) echo "usage: submit_two_modes.sh [--print] [--ssh] quadrant|snc4 BLOCK (mode: ${MODE:-missing})" >&2; exit 2 ;;
esac
case "${BLOCK}" in
  smoke | q3a | q3b | q1 | q2q5 | q4 | q6 | q7q8 | q9 | gsmoke | gtile | gplace | ghybrid | gddr | gsweep | gfill) ;;
  *) echo "unknown block: ${BLOCK:-missing} (smoke|q3a|q3b|q1|q2q5|q4|q6|q7q8|q9|gsmoke|gtile|gplace|ghybrid|gddr|gsweep|gfill)" >&2; exit 2 ;;
esac
case "${MODE}:${BLOCK}" in
  quadrant:gsmoke | quadrant:gtile | quadrant:gplace | quadrant:ghybrid | quadrant:gddr | quadrant:gsweep | quadrant:gfill)
    echo "block ${BLOCK} is SNC4 only (every case is n/a under Quadrant)" >&2
    exit 2
    ;;
esac
: "${HW_BENCH_LOGIN_ALIAS:?}" "${HW_BENCH_REMOTE_ROOT:?}" "${HW_BENCH_RESULTS_ROOT:?}" "${HW_BENCH_SLURM_ACCOUNT:?}"
: "${HW_BENCH_QUADRANT_NODE:?the Quadrant node (private env)}" "${HW_BENCH_SNC4_NODE:?the SNC4 node (private env)}"
if [[ "${HW_BENCH_QUADRANT_NODE}" == "${HW_BENCH_SNC4_NODE}" ]]; then
  echo "HW_BENCH_QUADRANT_NODE and HW_BENCH_SNC4_NODE name the same node" >&2
  exit 2
fi
NODE="${!NODE_VAR}"
DEPENDENCY=""
GATE=""
if [[ "${MODE}" == snc4 ]]; then
  GATE="${HW_BENCH_SNC4_AFTER_JOB:-}"
  if [[ -n "${GATE}" ]]; then
    if ((DIRECT)); then echo "--ssh cannot wait for a job: unset HW_BENCH_SNC4_AFTER_JOB" >&2; exit 2; fi
    [[ "${GATE}" =~ ^[0-9]+$ ]] || { echo "HW_BENCH_SNC4_AFTER_JOB is not a job id: ${GATE}" >&2; exit 2; }
    DEPENDENCY="--dependency=afterany:${GATE}"
  elif [[ "${HW_BENCH_SNC4_GATE_CLEARED:-}" != 1 ]]; then
    echo "refusing the SNC4 node: set HW_BENCH_SNC4_AFTER_JOB to the queued gate job id, or" >&2
    echo "HW_BENCH_SNC4_GATE_CLEARED=1 once the gate job has left the queue" >&2
    exit 2
  fi
fi
PY="${HW_BENCH_PYTHON:-python3}"
LIMIT="${HW_BENCH_TIME:-$("${PY}" "${ROOT}/scripts/run_two_modes.py" --print-time-limit --fixture "${MODE}" --block "${BLOCK}")}"
[[ "${LIMIT}" =~ ^[0-9]{1,2}:[0-9]{2}:[0-9]{2}$ ]] || { echo "bad time limit: ${LIMIT}" >&2; exit 2; }
if ((10#${LIMIT%%:*} >= 24)); then echo "time limit ${LIMIT} is not under 24 h" >&2; exit 2; fi
RUN_ID="${MODE}-twomodes_${BLOCK}-$(date -u +%Y%m%dT%H%M%SZ)"
STAGE="${HW_BENCH_REMOTE_ROOT}/${RUN_ID}"
OUTPUT="${HW_BENCH_RESULTS_ROOT}/${RUN_ID}"
for value in "${STAGE}" "${OUTPUT}" "${NODE}"; do
  if [[ "${value}" == *,* ]]; then echo "a comma cannot pass through --export: ${value}" >&2; exit 2; fi
done

show() {
  printf '%q ' "$@" | sed 's/ $//'
  echo
}
run() { if ((PRINT)); then show "$@"; else "$@"; fi; }
# remote ARGS...: one command line on the login node, quoted for its shell (printed in single quotes).
remote() {
  local line
  line="$(printf '%q ' "$@")"
  line="${line% }"
  if ((PRINT)); then
    printf "ssh %q '%s'\n" "${HW_BENCH_LOGIN_ALIAS}" "${line}"
  else
    ssh "${HW_BENCH_LOGIN_ALIAS}" "${line}"
  fi
}

run ssh -O check "${HW_BENCH_LOGIN_ALIAS}"

# One job at a time per node: refuse if a job of this user is queued or running on (or for) the node.
# The SNC4 gate job is the one exception: this block waits for it (afterany).
LISTING_CMD=(squeue -h --me -o '%i|%T|%N|%n')
if ((PRINT)); then
  remote "${LISTING_CMD[@]}"
  echo "# refuse if a listed job other than ${GATE:-<none>} names ${NODE} in its node or requested-node list"
else
  LISTING="$(remote "${LISTING_CMD[@]}")"
  BUSY="$(awk -F'|' -v node="${NODE}" -v gate="${GATE}" '$1 != gate && ($3 == node || $4 == node)' <<<"${LISTING}")"
  if [[ -n "${BUSY}" ]]; then
    echo "a job of this user is already queued or running on ${NODE}; one job at a time per node:" >&2
    echo "${BUSY}" >&2
    exit 2
  fi
fi

remote mkdir -p "${STAGE}" "${OUTPUT}"
# Staging leaves out hidden directories (local tool settings, caches) besides the listed ones.
run rsync -a --exclude=.git --exclude=.venv --exclude=data --exclude=figures --exclude=notebooks \
  --exclude=build --exclude=__pycache__ --exclude=.ruff_cache --exclude=.pytest_cache --exclude='.*/' \
  "${ROOT}/" "${HW_BENCH_LOGIN_ALIAS}:${STAGE}/"
if ((DIRECT)); then
  # Detached on the node, so the block outlives this connection; its own log is run.log in the output directory.
  START="$(printf '%q ' env HW_BENCH_DRAINED_SSH=1 "HW_BENCH_TWO_MODES_NODE=${NODE}" "HW_BENCH_EXPECT_MODE=${MODE}" \
    bash "${STAGE}/scripts/two_modes_campaign.sh" "${STAGE}" "${OUTPUT}" "${MODE}" "${BLOCK}")"
  LOG="$(printf '%q' "${OUTPUT}/ssh.out")"
  remote ssh -o BatchMode=yes "${NODE}" "nohup setsid ${START}> ${LOG} 2>&1 < /dev/null & echo started"
  echo "campaign=${RUN_ID} launch=ssh_drained node=${NODE} mode=${MODE} block=${BLOCK}"
  echo "remote_result=${OUTPUT}"
  exit 0
fi
SUBMIT=(sbatch --parsable --partition=cresco8_hbm --exclusive --mem=0 --nodes=1 --ntasks=1 --cpus-per-task=112 \
  --nodelist="${NODE}" --account="${HW_BENCH_SLURM_ACCOUNT}" --time="${LIMIT}" ${DEPENDENCY:+"${DEPENDENCY}"} \
  --job-name="hw-twomodes-${MODE}-${BLOCK}" --output="${OUTPUT}/slurm-%j.out" --error="${OUTPUT}/slurm-%j.err" \
  --export="ALL,HW_BENCH_STAGE=${STAGE},HW_BENCH_OUTPUT=${OUTPUT},HW_BENCH_TWO_MODES_NODE=${NODE},HW_BENCH_EXPECT_MODE=${MODE},HW_BENCH_TWO_MODES_BLOCK=${BLOCK}" \
  "${STAGE}/slurm/two_modes.sbatch")
if ((PRINT)); then
  remote "${SUBMIT[@]}"
  echo "# campaign=${RUN_ID} time=${LIMIT}${DEPENDENCY:+ ${DEPENDENCY}}"
  exit 0
fi
JOB="$(remote "${SUBMIT[@]}")"
echo "campaign=${RUN_ID} job=${JOB} node=${NODE} mode=${MODE} block=${BLOCK} time=${LIMIT}${DEPENDENCY:+ ${DEPENDENCY}}"
echo "remote_stage=${STAGE}"
echo "remote_result=${OUTPUT}"
