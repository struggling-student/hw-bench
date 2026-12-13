#!/usr/bin/env bash
# Read-only snapshot of the node state for the node-14 no-cap campaign (docs/NODE14_NOCAP.md).
# Records topology, cpufreq and uncore limits, RAPL power-limit readbacks (powercap sysfs and the
# turbostat header), TjMax, temperatures, BMC sensors, the sudoers rule, toolchain versions and
# whether the base perf events open. It changes nothing: every command only reads, and the only
# privileged commands are the ones the sudoers rule allows (perf stat, turbostat, ipmitool sensor).
# Usage: nocap_node_state.sh OUTDIR [STAGE]   (STAGE: source tree, for uncore.BASE_EVENTS)
set -uo pipefail
OUT="${1:?output directory}"
STAGE="${2:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
mkdir -p "${OUT}"
section() { printf '\n### %s\n' "$1"; }
show() { # show FILE...: print "path: value" for every readable file
  local f
  for f in "$@"; do
    [[ -r "${f}" ]] && printf '%s: %s\n' "${f}" "$(tr '\n' ' ' <"${f}" | sed 's/ $//')"
  done
}
{
  section host
  hostname -s; date -u +%Y-%m-%dT%H:%M:%SZ; uname -r; cat /proc/cmdline
  show /sys/class/dmi/id/bios_vendor /sys/class/dmi/id/bios_version /sys/class/dmi/id/bios_date
  grep -m1 '^model name' /proc/cpuinfo; grep '^microcode' /proc/cpuinfo | sort | uniq -c
  section load
  cat /proc/loadavg
  squeue -h -w "$(hostname -s)" -o '%i %u %P %T %M' 2>&1 || true
  echo "SLURM_JOB_ID=${SLURM_JOB_ID:-}"
  section topology
  lscpu
  numactl -H
  show /sys/devices/system/cpu/smt/active /sys/devices/system/cpu/smt/control
  section cpufreq
  show /sys/devices/system/cpu/cpufreq/boost /sys/devices/system/cpu/intel_pstate/status \
    /sys/devices/system/cpu/intel_pstate/no_turbo /sys/devices/system/cpu/intel_pstate/max_perf_pct \
    /sys/devices/system/cpu/intel_pstate/min_perf_pct
  for c in 0 55 56 111; do
    d="/sys/devices/system/cpu/cpu${c}/cpufreq"
    show "${d}/scaling_driver" "${d}/scaling_governor" "${d}/scaling_min_freq" "${d}/scaling_max_freq" \
      "${d}/cpuinfo_min_freq" "${d}/cpuinfo_max_freq" "${d}/scaling_available_frequencies" \
      "${d}/scaling_available_governors" "${d}/scaling_cur_freq" "${d}/energy_performance_preference" \
      "${d}/base_frequency" "${d}/bios_limit"
  done
  echo "distinct (driver governor min max) over all cpus:"
  for d in /sys/devices/system/cpu/cpu[0-9]*/cpufreq; do
    echo "$(cat "${d}/scaling_driver" "${d}/scaling_governor" "${d}/scaling_min_freq" "${d}/scaling_max_freq" 2>/dev/null | tr '\n' ' ')"
  done | sort | uniq -c
  section uncore
  for d in /sys/devices/system/cpu/intel_uncore_frequency/*/; do
    show "${d}"{min,max,initial_min,initial_max,current}_freq_khz "${d}"{package_id,die_id,domain_id}
  done
  section powercap
  for z in /sys/class/powercap/intel-rapl:* /sys/class/powercap/intel-rapl-mmio:*; do
    [[ -d "${z}" ]] || continue
    show "${z}/name" "${z}/enabled" "${z}"/constraint_*_name "${z}"/constraint_*_power_limit_uw \
      "${z}"/constraint_*_time_window_us "${z}"/constraint_*_max_power_uw "${z}/max_energy_range_uj"
  done
  section thermal
  for h in /sys/class/hwmon/hwmon*; do
    [[ "$(cat "${h}/name" 2>/dev/null)" == coretemp ]] || continue
    show "${h}/name" "${h}/temp1_label" "${h}/temp1_input" "${h}/temp1_crit" "${h}/temp1_max"
  done
  section thp
  show /sys/kernel/mm/transparent_hugepage/enabled /sys/kernel/mm/transparent_hugepage/defrag
  # Added for the HBM-ceiling campaign (docs/HBM_CEILING.md): idle states, the PM QoS hold, tuned,
  # hugetlb pools and the per-CPU EPB, all read as an unprivileged user.
  section cpuidle
  show /sys/devices/system/cpu/cpuidle/current_driver /sys/devices/system/cpu/cpuidle/current_governor \
    /sys/devices/system/cpu/cpuidle/current_governor_ro /sys/module/intel_idle/parameters/max_cstate \
    /sys/module/processor/parameters/max_cstate
  for c in 0 56; do
    for s in /sys/devices/system/cpu/cpu${c}/cpuidle/state*; do
      show "${s}/name" "${s}/desc" "${s}/latency" "${s}/residency" "${s}/disable" "${s}/usage" "${s}/time"
    done
    show "/sys/devices/system/cpu/cpu${c}/power/pm_qos_resume_latency_us" \
      "/sys/devices/system/cpu/cpu${c}/power/energy_perf_bias"
  done
  section pm_qos
  ls -l /dev/cpu_dma_latency 2>&1
  echo "holders among this user's processes (other users' descriptors are not readable):"
  for p in /proc/[0-9]*; do
    if ls -l "${p}/fd" 2>/dev/null | grep -q cpu_dma_latency; then echo "  pid ${p#/proc/} $(cat "${p}/comm" 2>/dev/null)"; fi
  done
  section tuned
  show /etc/tuned/active_profile /etc/tuned/profile_mode
  echo "tuned service: $(systemctl is-active tuned 2>&1) / $(systemctl is-enabled tuned 2>&1)"
  timeout 10 tuned-adm active 2>&1 | head -3
  echo "running services:"
  systemctl list-units --type=service --state=running --no-pager --no-legend 2>&1 | awk '{print "  " $1}'
  echo "root-owned process names:"
  ps -eo user=,comm= 2>/dev/null | awk '$1 == "root" {print $2}' | sort | uniq -c | sort -rn | awk '{print "  " $2 " x" $1}'
  section hugepages
  show /proc/sys/vm/nr_hugepages /proc/sys/kernel/numa_balancing /proc/sys/vm/zone_reclaim_mode
  for h in /sys/devices/system/node/node*/hugepages/hugepages-*; do
    show "${h}/nr_hugepages" "${h}/free_hugepages"
  done
  grep -i huge /proc/meminfo
  section toolchain
  gcc --version | head -1; python3 --version; /usr/bin/perf --version 2>&1
  section sudoers
  sudo -n -l 2>&1
} >"${OUT}/node_state.txt" 2>&1

# The turbostat header (not --quiet) carries MSR_PKG_POWER_LIMIT, MSR_PLATFORM_INFO, TjMax and the
# turbo ratio limits; one 1 s interval is enough.
sudo -n /usr/bin/turbostat --num_iterations 1 --interval 1 >"${OUT}/turbostat_header.txt" 2>&1 || true
sudo -n /usr/bin/ipmitool sensor >"${OUT}/ipmi_sensor.txt" 2>&1 || true
EVENTS="$(python3 -c "import sys; sys.path.insert(0, '${STAGE}/src'); from hwbench import uncore; print(','.join(uncore.BASE_EVENTS.values()))" 2>/dev/null || true)"
echo "${EVENTS}" >"${OUT}/perf_events.txt"
if [[ -n "${EVENTS}" ]]; then
  sudo -n /usr/bin/perf stat -a --per-socket -x, -e "${EVENTS}" -- sleep 0.2 >"${OUT}/perf_idle.csv" 2>&1 || true
fi
echo "node state written to ${OUT}"
