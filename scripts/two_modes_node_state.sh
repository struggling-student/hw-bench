#!/usr/bin/env bash
# Read-only node state for the two-mode campaign (Flat Quadrant and Flat SNC4): the no-cap snapshot
# (scripts/nocap_node_state.sh: kernel, microcode, lscpu, numactl -H, cpufreq and uncore limits,
# powercap, the turbostat header with MSR_PKG_POWER_LIMIT (PL1/PL2) and TjMax, BMC sensors, THP,
# sudoers, perf idle) plus what the two modes add: NUMA balancing and zone reclaim (either could move
# or misplace pages), per-node memory and huge pages, the HMAT access classes, khugepaged, the uncore
# PMU devices (per-box HBM and DDR counters), the per-die uncore frequency domains and which privileged
# tools exist on this node. Nothing here changes the node; the only privileged commands are the ones
# the sudoers rule allows (perf stat, turbostat, ipmitool sensor) and `sudo -n -l`, which runs nothing.
# Usage: two_modes_node_state.sh OUTDIR [STAGE]
set -uo pipefail
OUT="${1:?output directory}"
STAGE="${2:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
mkdir -p "${OUT}"
bash "${STAGE}/scripts/nocap_node_state.sh" "${OUT}" "${STAGE}" >/dev/null
section() { printf '\n### %s\n' "$1"; }
show() { # show FILE...: print "path: value" for every readable file
  local f
  for f in "$@"; do
    [[ -r "${f}" ]] && printf '%s: %s\n' "${f}" "$(tr '\n' ' ' <"${f}" | sed 's/ $//')"
  done
}
{
  section kernel
  uname -a
  show /proc/sys/kernel/numa_balancing /proc/sys/vm/zone_reclaim_mode /proc/sys/kernel/perf_event_paranoid
  section thp
  show /sys/kernel/mm/transparent_hugepage/enabled /sys/kernel/mm/transparent_hugepage/defrag \
    /sys/kernel/mm/transparent_hugepage/hpage_pmd_size /sys/kernel/mm/transparent_hugepage/khugepaged/defrag \
    /sys/kernel/mm/transparent_hugepage/khugepaged/max_ptes_none
  section nodes
  show /sys/devices/system/node/online /sys/devices/system/node/possible /sys/devices/system/node/has_cpu
  for n in /sys/devices/system/node/node[0-9]*; do
    echo "$(basename "${n}"): cpus $(cat "${n}/cpulist" 2>/dev/null) distance $(cat "${n}/distance" 2>/dev/null)"
    grep -E 'MemTotal|MemFree|AnonHugePages|HugePages_Total|HugePages_Free' "${n}/meminfo" 2>/dev/null
    for a in "${n}"/access0 "${n}"/access1; do
      [[ -d "${a}" ]] || continue
      echo "  $(basename "${a}") initiators: $(ls "${a}/initiators" 2>/dev/null | grep '^node' | tr '\n' ' ')"
      show "${a}"/initiators/read_bandwidth "${a}"/initiators/write_bandwidth \
        "${a}"/initiators/read_latency "${a}"/initiators/write_latency
    done
  done
  section uncore_frequency
  for d in /sys/devices/system/cpu/intel_uncore_frequency/*/; do
    [[ -d "${d}" ]] || continue
    show "${d}"{package_id,die_id,domain_id,fabric_cluster_id} "${d}"{min,max,initial_min,initial_max,current}_freq_khz
  done
  section pmus
  ls /sys/bus/event_source/devices 2>&1 | tr '\n' ' '
  echo
  show /sys/bus/event_source/devices/uncore_type_14_0/cpumask /sys/bus/event_source/devices/uncore_imc_0/cpumask
  section tools
  for t in /usr/bin/perf /usr/bin/turbostat /usr/bin/ipmitool numactl gcc g++ objdump python3; do
    printf '%s: %s\n' "${t}" "$(command -v "${t}" || echo missing)"
  done
  for c in "/usr/bin/perf stat" "/usr/bin/turbostat" "/usr/bin/ipmitool sensor"; do
    # shellcheck disable=SC2086 # the command and its first argument, as the sudoers rule names them
    if sudo -n -l ${c} >/dev/null 2>&1; then echo "sudo -n allows: ${c}"; else echo "sudo -n does not allow: ${c}"; fi
  done
  section power_limits
  grep -E 'MSR_PKG_POWER_LIMIT|PKG Limit|MSR_IA32_TEMPERATURE_TARGET|MSR_PLATFORM_INFO|MSR_UNCORE_RATIO' \
    "${OUT}/turbostat_header.txt" 2>/dev/null || echo "no turbostat header (turbostat missing or not allowed)"
} >"${OUT}/two_modes_state.txt" 2>&1
echo "node state written to ${OUT}"
