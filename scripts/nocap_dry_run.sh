#!/usr/bin/env bash
# The full dry run of the node-14 no-cap and HBM-ceiling blocks: every launch with its members and a wall-time
# estimate, then one summary line per block (docs/hbm_ceiling_dry_run.txt). NUMA ids are those of the synthetic
# topology; on the node every id is rediscovered. Runs nothing; bash 3.2 and Python 3.9+ are enough.
# Usage: nocap_dry_run.sh [> docs/hbm_ceiling_dry_run.txt]   (NOCAP_PYTHON: the Python to use)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT}"
BLOCKS="anchor ustreams e7c uloaded sustained dual burst mix conc cores heat pages tiers floor"
SUMMARY=""
for block in ${BLOCKS}; do
  # "." as the stage keeps the local checkout path out of the listing
  listing="$(bash scripts/nocap_campaign.sh --dry-run . - "${block}")"
  echo "${listing}"
  echo
  SUMMARY="${SUMMARY}$(tail -n 1 <<<"${listing}")"$'\n'
done
echo "################ summary (estimated)"
printf '%s' "${SUMMARY}"
