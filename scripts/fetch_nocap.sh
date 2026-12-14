#!/usr/bin/env bash
# Retrieve one block of the no-power-cap campaign once it has ended (COMPLETED, ABORT_THERMAL or
# FAILED); a block still running is left alone. Every block goes to data/raw/nocap/, outside the
# October/November selection (configs/analysis.json reads data/raw/flat and data/raw/cache only).
# No scrubbing here: run scripts/scrub_raw.py before committing.
# Usage: fetch_nocap.sh CAMPAIGN_ID   (flat-nocap_<block>-<UTC timestamp>)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CAMPAIGN="${1:?campaign id, e.g. flat-nocap_e6-20261210T090000Z}"
: "${HW_BENCH_LOGIN_ALIAS:?}" "${HW_BENCH_RESULTS_ROOT:?}"
[[ "${CAMPAIGN}" =~ ^flat-nocap_([a-z0-9]+)-[0-9]{8}T[0-9]{6}Z$ ]] || {
  echo "not a no-cap campaign id: ${CAMPAIGN}" >&2
  exit 2
}
BLOCK="${BASH_REMATCH[1]}"
case "${BLOCK}" in
  smoke | ustreams | uloaded | e6 | e7c | sustained | dual | anchor | mix | cores | conc | heat | pages | burst | tiers | floor) DEST="${ROOT}/data/raw/nocap/${CAMPAIGN}" ;;
  *) echo "unknown block: ${BLOCK}" >&2; exit 2 ;;
esac
ssh -O check "${HW_BENCH_LOGIN_ALIAS}"
REMOTE="${HW_BENCH_RESULTS_ROOT}/${CAMPAIGN}"
STATE="$(ssh -o BatchMode=yes "${HW_BENCH_LOGIN_ALIAS}" "$(printf 'cd %q && ls -1 COMPLETED ABORT_THERMAL FAILED 2>/dev/null || true' "${REMOTE}")")"
if [[ -z "${STATE}" ]]; then
  echo "Not retrieved (no COMPLETED, ABORT_THERMAL or FAILED yet): ${CAMPAIGN}"
  exit 1
fi
mkdir -p "${DEST}"
rsync -a --exclude=build/hardware --exclude=build/hardware.asm --exclude=build/stream_gap --exclude=sync \
  "${HW_BENCH_LOGIN_ALIAS}:${REMOTE}/" "${DEST}/"
echo "Retrieved ${CAMPAIGN} ($(echo "${STATE}" | tr '\n' ' ')) into ${DEST#"${ROOT}"/}"
echo "Unscrubbed: run scripts/scrub_raw.py before committing."
