#!/usr/bin/env bash
# One block of the two-mode campaign (scripts/two_modes_campaign.sh) on the Quadrant or the SNC4 node,
# submitted by scripts/submit_two_modes.sh: the node comes only from the private environment
# (the node list of the submission, HW_BENCH_TWO_MODES_NODE here), the time limit is set per block on
# the command line, and the mode check inside the block refuses a node in the wrong mode.
#SBATCH --job-name=hw-twomodes
#SBATCH --partition=cresco8_hbm
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=112
#SBATCH --exclusive
#SBATCH --mem=0
#SBATCH --time=01:00:00
set -euo pipefail
: "${HW_BENCH_STAGE:?}" "${HW_BENCH_OUTPUT:?}" "${HW_BENCH_TWO_MODES_NODE:?}" "${HW_BENCH_EXPECT_MODE:?}" "${HW_BENCH_TWO_MODES_BLOCK:?}"
[[ "$(hostname -s)" == "${HW_BENCH_TWO_MODES_NODE}" ]] || { echo "on $(hostname -s), not ${HW_BENCH_TWO_MODES_NODE}" >&2; exit 2; }
export HW_BENCH_EXCLUSIVE=1
exec bash "${HW_BENCH_STAGE}/scripts/two_modes_campaign.sh" "${HW_BENCH_STAGE}" "${HW_BENCH_OUTPUT}" \
  "${HW_BENCH_EXPECT_MODE}" "${HW_BENCH_TWO_MODES_BLOCK}"
