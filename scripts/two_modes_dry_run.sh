#!/usr/bin/env bash
# The full dry run of the two-mode campaign: every block on both nodes, every launch with its members and
# a wall-time estimate, then one summary line per block and node (the launch list of the run plan,
# docs/two_modes_dry_run.txt). The SNC4 gap blocks follow as a second part in the same form, so the
# campaign's part stays as it was. NUMA ids are those of the topology fixtures; on the node every id is
# rediscovered. Runs nothing; bash 3.2 and Python 3.9+ are enough.
# Usage: two_modes_dry_run.sh [> docs/two_modes_dry_run.txt]   (TWO_MODES_PYTHON: the Python to use)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PY="${TWO_MODES_PYTHON:-python3}"
BLOCKS="smoke q3a q3b q1 q2q5 q4 q6 q7q8 q9"
GAP_BLOCKS="gsmoke gtile gplace ghybrid gddr gsweep gfill"
# part BLOCKS HEADER_SUFFIX SUMMARY_TITLE: the blocks on both nodes, then one summary line per block and node.
part() {
  local blocks="$1" suffix="$2" title="$3" summary="" mode block listing
  for mode in snc4 quadrant; do
    echo "################ ${mode} node${suffix}"
    for block in ${blocks}; do
      listing="$(TWO_MODES_PYTHON="${PY}" bash "${ROOT}/scripts/two_modes_campaign.sh" --dry-run "${ROOT}" - "${mode}" "${block}")"
      echo "${listing}"
      echo
      summary="${summary}$(tail -n 1 <<<"${listing}")"$'\n'
    done
  done
  echo "################ ${title}"
  printf '%s' "${summary}"
}
part "${BLOCKS}" "" "summary (estimated; q9 is optional)"
echo
part "${GAP_BLOCKS}" ", SNC4 gap blocks" "gap-block summary (estimated; SNC4 only: under Quadrant every case is n/a)"
