#!/usr/bin/env bash
# Retrieve one block of the two-mode campaign once it has ended (COMPLETED, STOPPED, ABORT_THERMAL or
# FAILED); a block still running is left alone. It lands in data/raw/two_modes/<campaign>/ (outside the
# October/November selection of configs/analysis.json) and is scrubbed at once (scripts/scrub_raw.py,
# then --check), so it is ready to commit after inspection.
# Usage: fetch_two_modes.sh CAMPAIGN_ID   (<quadrant|snc4>-twomodes_<block>-<UTC timestamp>)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CAMPAIGN="${1:?campaign id, e.g. quadrant-twomodes_smoke-20261214T090000Z}"
: "${HW_BENCH_LOGIN_ALIAS:?}" "${HW_BENCH_RESULTS_ROOT:?}"
[[ "${CAMPAIGN}" =~ ^(quadrant|snc4)-twomodes_(smoke|q3a|q3b|q1|q2q5|q4|q6|q7q8|q9)-[0-9]{8}T[0-9]{6}Z$ ]] || {
  echo "not a two-mode campaign id: ${CAMPAIGN}" >&2
  exit 2
}
DEST="${ROOT}/data/raw/two_modes/${CAMPAIGN}"
PY="${HW_BENCH_PYTHON:-python3}"
ssh -O check "${HW_BENCH_LOGIN_ALIAS}"
REMOTE="${HW_BENCH_RESULTS_ROOT}/${CAMPAIGN}"
STATE="$(ssh -o BatchMode=yes "${HW_BENCH_LOGIN_ALIAS}" "$(printf 'cd %q && ls -1 COMPLETED STOPPED ABORT_THERMAL FAILED 2>/dev/null || true' "${REMOTE}")")"
if [[ -z "${STATE}" ]]; then
  echo "Not retrieved (no COMPLETED, STOPPED, ABORT_THERMAL or FAILED yet): ${CAMPAIGN}"
  exit 1
fi
mkdir -p "${DEST}"
rsync -a --exclude=build/hardware --exclude=build/hardware.asm --exclude=sync \
  "${HW_BENCH_LOGIN_ALIAS}:${REMOTE}/" "${DEST}/"
"${PY}" "${ROOT}/scripts/scrub_raw.py" "${DEST}"
"${PY}" "${ROOT}/scripts/scrub_raw.py" --check "${DEST}"
echo "Retrieved ${CAMPAIGN} ($(echo "${STATE}" | tr '\n' ' ')) into ${DEST#"${ROOT}"/}, scrubbed and checked"
