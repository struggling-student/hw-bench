#!/usr/bin/env bash
# Retrieve one block of the two-mode campaign once it has ended (COMPLETED, STOPPED, ABORT_THERMAL or
# FAILED); a block still running is left alone. It lands in data/raw/two_modes/<campaign>/ (outside the
# October/November selection of configs/analysis.json) and is cleaned at once, so it is ready to commit
# after inspection:
#   1. in every text file the cluster paths become placeholders, longest first:
#      HW_BENCH_REMOTE_ROOT -> <stage-root>, HW_BENCH_RESULTS_ROOT -> <results-root>,
#      the remote home -> <remote-home>;
#      The node's tuned profile is named after the cluster, which can equal the login alias: on the two lines
#      that name it, the value becomes <site-profile>;
#   2. scripts/scrub_raw.py on the campaign, then its --check;
#   3. the fetch fails if any of those prefixes, or the login alias as a name of its own, still occurs.
#      The alias is matched as a whole token: a compute node's host name that merely starts with it
#      (alias followed by "-") is a different name and is allowed.
# Gzipped telemetry (perf CSV, turbostat) is binary, holds counters only and is not rewritten.
# Usage: fetch_two_modes.sh CAMPAIGN_ID      (<quadrant|snc4>-twomodes_<block>-<UTC timestamp>)
#        fetch_two_modes.sh --sanitize DIR   (steps 1-3 on a local campaign directory, no ssh; the
#                                             remote home is taken from HW_BENCH_REMOTE_HOME, optional)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PY="${HW_BENCH_PYTHON:-python3}"

# sanitize DIR: steps 1-3; returns 1 if a cluster path or the login alias remains.
sanitize() {
  local dir="$1"
  local stage="${HW_BENCH_REMOTE_ROOT:-}" results="${HW_BENCH_RESULTS_ROOT:-}" home="${HW_BENCH_REMOTE_HOME:-}"
  stage="${stage%/}"
  results="${results%/}"
  home="${home%/}"
  local -a patterns=()
  local p f
  for p in "${stage}" "${results}" "${home}"; do
    if [[ -n "${p}" ]]; then patterns+=(-e "${p}"); fi
  done
  if ((${#patterns[@]})); then
    # grep -I skips binary files; perl rewrites in place, each prefix taken literally, longest first.
    grep -rlIF "${patterns[@]}" "${dir}" | while IFS= read -r f; do
      A="${stage}" B="${results}" C="${home}" perl -pi -e '
        BEGIN {
          @p = sort { length($b->[0]) <=> length($a->[0]) }
               grep { length $_->[0] }
               ([$ENV{A}, "<stage-root>"], [$ENV{B}, "<results-root>"], [$ENV{C}, "<remote-home>"]);
        }
        for my $x (@p) { s/\Q$x->[0]\E/$x->[1]/g }' "${f}"
    done || true
  fi
  if [[ -n "${HW_BENCH_LOGIN_ALIAS:-}" ]]; then
    find "${dir}" -name node_state.txt -type f -exec env A="${HW_BENCH_LOGIN_ALIAS}" perl -pi -e \
      's/^(\/etc\/tuned\/active_profile: |Current active profile: )\Q$ENV{A}\E$/$1<site-profile>/' {} +
  fi
  "${PY}" "${ROOT}/scripts/scrub_raw.py" "${dir}" || return 1
  "${PY}" "${ROOT}/scripts/scrub_raw.py" --check "${dir}" || return 1
  local left=""
  if ((${#patterns[@]})); then left="$(grep -rlIF "${patterns[@]}" "${dir}" || true)"; fi
  local alias="${HW_BENCH_LOGIN_ALIAS:-}"
  if [[ -n "${alias}" ]]; then
    local quoted found
    quoted="$(printf '%s' "${alias}" | sed 's/[][\.*^$+?(){}|/]/\\&/g')"
    found="$(grep -rlIE "(^|[^A-Za-z0-9_-])${quoted}([^A-Za-z0-9_-]|$)" "${dir}" || true)"
    if [[ -n "${found}" ]]; then left="${left}${left:+$'\n'}${found}"; fi
  fi
  if [[ -n "${left}" ]]; then
    echo "cluster path or login alias still present in:" >&2
    echo "${left}" | sort -u >&2
    return 1
  fi
}

if [[ "${1:-}" == --sanitize ]]; then
  sanitize "${2:?campaign directory}"
  exit 0
fi

CAMPAIGN="${1:?campaign id, e.g. quadrant-twomodes_smoke-20261214T090000Z}"
: "${HW_BENCH_LOGIN_ALIAS:?}" "${HW_BENCH_RESULTS_ROOT:?}" "${HW_BENCH_REMOTE_ROOT:?}"
[[ "${CAMPAIGN}" =~ ^(quadrant|snc4)-twomodes_(smoke|q3a|q3b|q1|q2q5|q4|q6|q7q8|q9|gsmoke|gtile|gplace|ghybrid|gddr|gsweep|gfill)-[0-9]{8}T[0-9]{6}Z$ ]] || {
  echo "not a two-mode campaign id: ${CAMPAIGN}" >&2
  exit 2
}
DEST="${ROOT}/data/raw/two_modes/${CAMPAIGN}"
ssh -O check "${HW_BENCH_LOGIN_ALIAS}"
REMOTE="${HW_BENCH_RESULTS_ROOT}/${CAMPAIGN}"
STATE="$(ssh -o BatchMode=yes "${HW_BENCH_LOGIN_ALIAS}" "$(printf 'cd %q && ls -1 COMPLETED STOPPED ABORT_THERMAL FAILED 2>/dev/null || true' "${REMOTE}")")"
if [[ -z "${STATE}" ]]; then
  echo "Not retrieved (no COMPLETED, STOPPED, ABORT_THERMAL or FAILED yet): ${CAMPAIGN}"
  exit 1
fi
if [[ -z "${HW_BENCH_REMOTE_HOME:-}" ]]; then
  HW_BENCH_REMOTE_HOME="$(ssh -o BatchMode=yes "${HW_BENCH_LOGIN_ALIAS}" 'printf %s "$HOME"')"
fi
mkdir -p "${DEST}"
rsync -a --exclude=build/hardware --exclude=build/hardware.asm --exclude=sync \
  "${HW_BENCH_LOGIN_ALIAS}:${REMOTE}/" "${DEST}/"
if ! sanitize "${DEST}"; then
  echo "Retrieved ${CAMPAIGN} but it is NOT clean: fix it before committing" >&2
  exit 1
fi
echo "Retrieved ${CAMPAIGN} ($(echo "${STATE}" | tr '\n' ' ')) into ${DEST#"${ROOT}"/}: cluster paths replaced, scrubbed, checked"
