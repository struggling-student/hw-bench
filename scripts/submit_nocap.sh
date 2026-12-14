#!/usr/bin/env bash
# Stage the source and submit one block of the no-power-cap campaign (scripts/nocap_campaign.sh)
# as an exclusive allocation of the Flat node, pinned with --nodelist. Source the private
# environment file first; no site or account value is embedded here.
# Usage: submit_nocap.sh BLOCK   (smoke | e6 | ustreams | e7c | uloaded | sustained | dual | anchor |
#                                 mix | cores | conc | heat | pages | burst | tiers | floor)
# Optional: HW_BENCH_TIME (Slurm time limit), HW_BENCH_SKIP_ISA=1 (ustreams without the ISA
# peaks), NOCAP_SUSTAINED_NTIMES (sustained without calibration launches).
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BLOCK="${1:?block: smoke|e6|ustreams|e7c|uloaded|sustained|dual|anchor|mix|cores|conc|heat|pages|burst|tiers|floor}"
: "${HW_BENCH_LOGIN_ALIAS:?}" "${HW_BENCH_REMOTE_ROOT:?}" "${HW_BENCH_RESULTS_ROOT:?}"
: "${HW_BENCH_SLURM_ACCOUNT:?}" "${HW_BENCH_NOCAP_NODE:?explicit Flat node required}"
if [[ "${HW_BENCH_NOCAP_NODE}" == cresco8-hbm13 ]]; then
  echo "cresco8-hbm13 is the Cache-mode node; the no-cap campaign runs only on cresco8-hbm14" >&2
  exit 2
fi
if [[ "${HW_BENCH_NOCAP_NODE}" != cresco8-hbm14 ]]; then
  echo "HW_BENCH_NOCAP_NODE=${HW_BENCH_NOCAP_NODE}: the no-cap campaign runs only on cresco8-hbm14" >&2
  exit 2
fi
# Wall-time limit per block: about three times the dry-run estimate plus the 10-minute idle wait.
case "${BLOCK}" in
  smoke) LIMIT=00:45:00 ;;
  e6 | ustreams | e7c | uloaded | sustained | dual | anchor) LIMIT=00:30:00 ;;
  mix | cores | conc | heat | pages | burst | tiers | floor) LIMIT=00:45:00 ;;
  *) echo "unknown block: ${BLOCK}" >&2; exit 2 ;;
esac
LIMIT="${HW_BENCH_TIME:-${LIMIT}}"
case "${BLOCK}" in
  smoke | ustreams | uloaded | dual) : "${AMX_CONTAINER:?run_campaign.py needs AMX_CONTAINER}" ;;
esac
for value in "${AMX_CONTAINER:-}" "${HW_BENCH_SKIP_ISA:-}" "${NOCAP_SUSTAINED_NTIMES:-}"; do
  if [[ "${value}" == *,* ]]; then echo "a comma cannot pass through --export: ${value}" >&2; exit 2; fi
done
ssh -O check "${HW_BENCH_LOGIN_ALIAS}"
RUN_ID="flat-nocap_${BLOCK}-$(date -u +%Y%m%dT%H%M%SZ)"
STAGE="${HW_BENCH_REMOTE_ROOT}/${RUN_ID}"
OUTPUT="${HW_BENCH_RESULTS_ROOT}/${RUN_ID}"
remote() { ssh "${HW_BENCH_LOGIN_ALIAS}" "$(printf '%q ' "$@")"; }
remote mkdir -p "${STAGE}" "${OUTPUT}"
rsync -a --exclude=.git --exclude=.venv --exclude=data --exclude=figures --exclude=notebooks \
  --exclude=build --exclude=__pycache__ --exclude=.ruff_cache --exclude=.pytest_cache \
  "${ROOT}/" "${HW_BENCH_LOGIN_ALIAS}:${STAGE}/"
JOB="$(remote sbatch --parsable --partition=cresco8_hbm --exclusive --mem=0 \
  --nodelist="${HW_BENCH_NOCAP_NODE}" --account="${HW_BENCH_SLURM_ACCOUNT}" --time="${LIMIT}" \
  --job-name="hw-nocap-${BLOCK}" --output="${OUTPUT}/slurm-%j.out" --error="${OUTPUT}/slurm-%j.err" \
  --export="ALL,HW_BENCH_STAGE=${STAGE},HW_BENCH_OUTPUT=${OUTPUT},HW_BENCH_NOCAP_NODE=${HW_BENCH_NOCAP_NODE},HW_BENCH_NOCAP_BLOCK=${BLOCK},AMX_CONTAINER=${AMX_CONTAINER:-},HW_BENCH_SKIP_ISA=${HW_BENCH_SKIP_ISA:-},NOCAP_SUSTAINED_NTIMES=${NOCAP_SUSTAINED_NTIMES:-}" \
  "${STAGE}/slurm/nocap.sbatch")"
echo "campaign=${RUN_ID} job=${JOB}"
echo "remote_stage=${STAGE}"
echo "remote_result=${OUTPUT}"
