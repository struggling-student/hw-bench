#!/usr/bin/env bash
# One block of the no-power-cap campaign on the Flat node, pinned by scripts/submit_nocap.sh
# (--nodelist, --exclusive, --mem=0; the time limit is set per block on the command line).
# The Cache-mode templates keep their Flat-node exclusion.
#SBATCH --job-name=hw-nocap
#SBATCH --partition=cresco8_hbm
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=112
#SBATCH --exclusive
#SBATCH --mem=0
#SBATCH --time=00:30:00
set -euo pipefail
: "${HW_BENCH_STAGE:?}" "${HW_BENCH_OUTPUT:?}" "${HW_BENCH_NOCAP_NODE:?}" "${HW_BENCH_NOCAP_BLOCK:?}"
[[ "${HW_BENCH_NOCAP_NODE}" == cresco8-hbm14 ]] || exit 2
[[ "$(hostname -s)" == "${HW_BENCH_NOCAP_NODE}" ]] || exit 2
export HW_BENCH_EXCLUSIVE=1
export HW_BENCH_BUILD_DIR="${HW_BENCH_OUTPUT}/build"
bash "${HW_BENCH_STAGE}/scripts/build_benchmarks.sh"
exec bash "${HW_BENCH_STAGE}/scripts/nocap_campaign.sh" "${HW_BENCH_STAGE}" "${HW_BENCH_OUTPUT}" "${HW_BENCH_NOCAP_BLOCK}"
