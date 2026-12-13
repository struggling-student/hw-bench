"""The no-power-cap campaign: thermal checks on synthetic perf sessions, the topology and TjMax
rules, the estimates, and the dry runs of scripts/nocap_campaign.sh against the baseline records."""

import gzip
import importlib.util
import json
import os
import re
import subprocess
import sys
from pathlib import Path

import pytest

from hwbench import uncore

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("nocap_check", ROOT / "scripts/nocap_check.py")
nocap = importlib.util.module_from_spec(spec)
spec.loader.exec_module(nocap)

PRINTED = {name: ("power/energy-pkg/" if name == "energy_pkg_j" else "power/energy-ram/" if name == "energy_ram_j"
                  else uncore._printed_name(event)) for name, event in uncore.BASE_EVENTS.items()}


def perf_csv(seconds=5.0, step=0.1, gbs=600.0, thermal_at=(), uncounted=False, record=False):
    """A perf session of ``seconds`` at ``gbs`` HBM read on socket 0; thermal cycles at the given times."""

    n = round(seconds / step)
    lines = ["Events disabled", "Events enabled"] if record else []
    offset = 3.0 if record else 0.0  # a record enables its counters after perf started

    def rows(t, values):
        for socket in ("S0", "S1"):
            for name, value in values(socket).items():
                unit = "Joules" if name.startswith("energy") else ""
                lines.append(f"{t:.9f},{socket},1,{value},{unit},{PRINTED[name]},100000000,100.00,,")

    for i in range(1, n + 1):
        t = offset + i * step

        def values(socket, t=t):
            busy = socket == "S0"
            hot = any(abs(t - at) < step / 2 for at in thermal_at) and busy
            return dict(
                ddr_cas_rd=1000, ddr_cas_wr=1000,
                hbm_cas_rd=int(gbs * 1e9 * step / 32) if busy else 1000, hbm_cas_wr=1000,
                energy_pkg_j=40.0 * step / 0.1 if busy else 20.0, energy_ram_j=4.0,
                cha_clockticks=int(2.0e9 * step), upi_tx_data_flits=0, upi_rx_data_flits=0,
                m2m_directory_updates=0, pcu_clockticks=int(1e8),
                pcu_power_limit_cycles=0,
                pcu_thermal_limit_cycles="<not counted>" if uncounted else (5_000_000 if hot else 0),
            )

        rows(t, values)
    if record:
        lines.append("Events disabled")
        rows(offset + (n + 0.5) * step, lambda socket: {k: 0 for k in PRINTED})
    return "\n".join(lines) + "\n"


def write_gz(path, text):
    path.write_bytes(gzip.compress(text.encode()))
    return path


# --------------------------------------------------------------------------- thermal stop
def test_thermal_cycles_in_the_steady_state_stop_the_block():
    t = nocap.thermal(nocap.parse_session(perf_csv(thermal_at=[3.0])))
    assert t["verified"] and t["limited"] and t["cycles"]["0"] == 5_000_000 and t["cycles"]["1"] == 0
    assert t["share"]["0"] == pytest.approx(5e6 / (1e8 * t["intervals"]))


@pytest.mark.parametrize("at", [0.1, 1.0, 1.9, 4.6, 5.0])
def test_thermal_cycles_in_the_first_2_s_or_last_half_second_are_ignored(at):
    t = nocap.thermal(nocap.parse_session(perf_csv(thermal_at=[at])))
    assert t["verified"] and not t["limited"]


def test_steady_window_bounds():
    parsed = nocap.parse_session(perf_csv(seconds=5.0))
    keep = nocap.steady(parsed)
    times = parsed["times"]
    assert times[keep[0] - 1] == pytest.approx(2.0) and times[keep[-1]] == pytest.approx(4.5)
    assert nocap.steady(nocap.parse_session(perf_csv(seconds=2.4))) == []


def test_record_sessions_are_measured_from_the_enable():
    text = perf_csv(record=True, thermal_at=[3.0 + 1.0])  # 1 s after the enable: not steady
    assert not nocap.thermal(nocap.parse_session(text))["limited"]
    text = perf_csv(record=True, thermal_at=[3.0 + 3.0])
    assert nocap.thermal(nocap.parse_session(text))["limited"]


def test_an_uncounted_thermal_event_cannot_be_verified(tmp_path):
    t = nocap.thermal(nocap.parse_session(perf_csv(uncounted=True)))
    assert not t["verified"]
    ok = write_gz(tmp_path / "ok.perf.csv.gz", perf_csv())
    hot = write_gz(tmp_path / "hot.perf.csv.gz", perf_csv(thermal_at=[3.0]))
    blind = write_gz(tmp_path / "blind.perf.csv.gz", perf_csv(uncounted=True))
    assert nocap.main(["thermal", str(ok)]) == 0
    assert nocap.main(["thermal", str(ok), str(hot)]) == 3
    assert nocap.main(["thermal", str(blind)]) == 4


def test_baseline_capped_sessions_show_no_thermal_limit():
    sessions = sorted((ROOT / "data/raw/streamgap/flat-streamgap_e6-20261019T212743Z/records").glob("*.perf.csv.gz"))
    assert sessions
    assert nocap.main(["thermal", *map(str, sessions[:4])]) == 0


# --------------------------------------------------------------------------- summary
def test_summary_reads_controller_rate_clocks_and_turbostat(tmp_path, capsys):
    perf = write_gz(tmp_path / "launch.perf.csv.gz", perf_csv(gbs=600.0, thermal_at=[3.0]))
    (tmp_path / "launch.turbostat.txt").write_text(
        "Time_Of_Day_Seconds Package CPU Bzy_MHz PkgWatt RAMWatt UncMHz PkgTmp\n"
        "1.0 - - 1900 300 30 2400 71\n1.0 0 0 1900 400.00 40.00 2400 71\n1.0 1 56 1900 200.00 20.00 2000 55\n"
        "1.1 0 0 1901 400.00 40.00 2400 73\n1.1 1 56 1899 200.00 20.00 2000 56\n")
    s = nocap.summarize(perf)
    assert s["tier"] == "hbm" and s["ctrl_gbs_s0"] == pytest.approx(600.0, rel=1e-3)
    assert s["uncore_ghz_s0"] == pytest.approx(2.0) and s["pkg_w_s0"] == pytest.approx(400.0)
    assert s["power_clip_s0"] == 0 and s["thermal_clip"] > 0
    assert s["max_pkg_c"] == 73 and s["bzy_mhz_s0"] == pytest.approx(1900.5) and s["bzy_mhz_s1"] == pytest.approx(1899.5)
    assert nocap.main(["summary", str(perf)]) == 0
    line = capsys.readouterr().out
    assert line.startswith("launch: hbm ctrl 600.0/") and "max PkgTmp 73 C" in line


def test_summary_without_turbostat_and_of_a_ddr_launch(tmp_path):
    text = perf_csv().replace(f",{PRINTED['hbm_cas_rd']},", ",SWAP,").replace(f",{PRINTED['ddr_cas_rd']},", f",{PRINTED['hbm_cas_rd']},")
    text = text.replace(",SWAP,", f",{PRINTED['ddr_cas_rd']},")
    s = nocap.summarize(write_gz(tmp_path / "d.perf.csv.gz", text))
    assert s["tier"] == "ddr" and s["max_pkg_c"] is None
    assert s["ctrl_gbs_s0"] == pytest.approx(600.0 * 64 / 32, rel=1e-3)


# --------------------------------------------------------------------------- topology
def flat_topology():
    return json.loads((ROOT / "data/raw/flat/flat-ustreams-20261019T205225Z/system/topology.json").read_text())


STATUS = "Name:\tx\nCpus_allowed_list:\t0-111\nMems_allowed_list:\t0-3\n"


def test_topology_of_the_flat_quadrant_node_gives_the_ids():
    out = nocap.check_topology(flat_topology(), STATUS)
    assert out == {"S0_CPUS": "0-55", "S0_FIRST_CPU": 0, "S0_CORES": 56, "S0_DDR": 0, "S0_HBM": 2,
                   "S1_CPUS": "56-111", "S1_FIRST_CPU": 56, "S1_CORES": 56, "S1_DDR": 1, "S1_HBM": 3,
                   "FIRST_CPUS": "0,56"}


def test_topology_ids_are_read_not_assumed():
    t = flat_topology()
    # The same machine with its HBM nodes numbered first.
    rename = {0: 2, 1: 3, 2: 0, 3: 1}
    for node in t["numa_nodes"]:
        node["node"] = rename[node["node"]]
        old = node["distances"]
        node["distances"] = [old[[k for k, v in rename.items() if v == j][0]] for j in range(4)]
    for s in t["sockets"]:
        s["ddr_nodes"] = [rename[n] for n in s["ddr_nodes"]]
        s["hbm_nodes"] = [rename[n] for n in s["hbm_nodes"]]
    out = nocap.check_topology(t, STATUS)
    assert (out["S0_DDR"], out["S0_HBM"], out["S1_DDR"], out["S1_HBM"]) == (2, 0, 3, 1)


@pytest.mark.parametrize("change, message", [
    (lambda t: t.update(memory_mode="cache"), "not flat"),
    (lambda t: t["numa_nodes"].extend([dict(t["numa_nodes"][0], node=n) for n in (4, 5, 6, 7)]), "not 4"),
    (lambda t: [n.update(distances=[d if d != 13 else 12 for d in n["distances"]]) for n in t["numa_nodes"]], "quadrant"),
    (lambda t: t["sockets"][1].update(physical_cores=48), "not 56"),
    (lambda t: t["sockets"][0].update(hbm_nodes=[]), "want one each"),
])
def test_anything_but_flat_quadrant_is_refused(change, message):
    t = flat_topology()
    change(t)
    with pytest.raises(ValueError, match=message):
        nocap.check_topology(t, STATUS)


def test_topology_needs_every_node_and_cpu_allowed(tmp_path, capsys):
    with pytest.raises(ValueError, match="memory nodes allowed"):
        nocap.check_topology(flat_topology(), STATUS.replace("0-3", "0-1"))
    with pytest.raises(ValueError, match="every CPU"):
        nocap.check_topology(flat_topology(), STATUS.replace("0-111", "0-55"))
    path = tmp_path / "t.json"
    path.write_text(json.dumps(dict(flat_topology(), memory_mode="cache")))
    assert nocap.main(["topology", str(path)]) == 2


def test_cpu_ranges():
    assert nocap.cpu_ranges(list(range(56))) == "0-55"
    assert nocap.cpu_ranges([0, 1, 2, 5, 7, 8]) == "0-2,5,7-8"
    assert nocap.expand("0-2,5,7-8") == {0, 1, 2, 5, 7, 8}


# --------------------------------------------------------------------------- TjMax
def crit(tmp_path, *values):
    paths = []
    for i, v in enumerate(values):
        p = tmp_path / f"temp{i}_crit"
        p.write_text(f"{v}\n")
        paths.append(p)
    return paths


def test_tjmax_prefers_the_turbostat_tcc_activation_temperature(tmp_path):
    snap = tmp_path / "node_state_start"
    snap.mkdir()
    (snap / "turbostat.txt").write_text(
        "cpu0: MSR_IA32_TEMPERATURE_TARGET: 0x0a640000 (90 C) (100 default - 10 offset)\n"
        "cpu56: MSR_IA32_TEMPERATURE_TARGET: 0x0a640000 (90 C) (100 default - 10 offset)\n")
    out = nocap.tjmax(snap, crit(tmp_path, 100000, 100000))
    assert out["TJMAX_C"] == 90 and out["TJMAX_SOURCE"] == "turbostat"
    assert out["CORETEMP_CRIT_C"] == "100" and out["TJMAX_FILE"].endswith("turbostat.txt")


def test_tjmax_reads_a_snapshot_given_as_a_file_prefix_and_gzipped(tmp_path):
    write_gz(tmp_path / "node_state_start.turbostat.txt.gz", "cpu0: MSR_IA32_TEMPERATURE_TARGET: 0x00640000 (100 C)\n")
    assert nocap.tjmax(tmp_path / "node_state_start", [])["TJMAX_C"] == 100


def test_tjmax_falls_back_to_coretemp_and_fails_without_either(tmp_path):
    (tmp_path / "snap").mkdir()
    out = nocap.tjmax(tmp_path / "snap", crit(tmp_path, 100000, 98000))
    assert out["TJMAX_SOURCE"] == "coretemp" and out["TJMAX_C"] == "98" and out["TURBOSTAT_TCC_C"] == "none"
    with pytest.raises(ValueError):
        nocap.tjmax(tmp_path / "snap", [])


# --------------------------------------------------------------------------- calibration, estimates, metadata
def test_sustained_ntimes_from_the_calibration_rate():
    record = dict(bytes_per_iter=8589930496, median_gbs=572.0, wrong=0)
    assert nocap.ntimes_for(record, 120) == 7991  # 15.02 ms per iteration
    assert nocap.ntimes_for(dict(record, median_gbs=1.0), 120) == 600
    assert nocap.ntimes_for(dict(record, median_gbs=1e6), 120) == 200_000
    with pytest.raises(ValueError):
        nocap.ntimes_for(dict(record, wrong=1), 120)


def test_estimate_groups_synchronized_members():
    plan = [
        "flat x: 4 records",
        "  1s  u_loaded_latency_idle-single-s0-latency-hbm-m0-t1-g0-n0-k1-b1073741824",
        "  5s  u_loaded_latency_n1-concurrent_tier_component-s0-latency-hbm-m0-t1-g0-n0-k1-b1073741824",
        "  5s  u_loaded_stream_n1-concurrent_tier_component-s0-read-hbm-m0-t1-g8-n0-k1",
        "  1s  u1_read-single-s0-read-hbm-m0-t1-g8-n0-k1",
        "  1s  u1_read-single-s0-read-hbm-m0-t56-g8-n0-k1",
    ]
    rows, total = nocap.estimate(plan, with_turbostat=False)
    assert len(rows) == 4 and " + " in rows[1][1]
    assert [round(e, 1) for e, _ in rows] == [9.3, 30.9, 10.3, 6.3]
    _, with_ts = nocap.estimate(plan, with_turbostat=True)
    assert with_ts == pytest.approx(total + 4 * nocap.TURBOSTAT_S)


def test_meta_merges_json_values(tmp_path):
    path = tmp_path / "m.json"
    nocap.main(["meta", str(path), "status", '"running"', "declared", '{"power_cap": "none"}', "note", "plain text"])
    nocap.main(["meta", str(path), "status", '"completed"'])
    assert json.loads(path.read_text()) == {"status": "completed", "declared": {"power_cap": "none"}, "note": "plain text"}


def test_turbostat_command_is_the_sampler_command(capsys):
    nocap.main(["turbostat-command", "--cpus", "0,56"])
    out = capsys.readouterr().out.split()
    assert out[:3] == ["sudo", "-n", "/usr/bin/turbostat"] and "0.1" in out and "0,56" in out


def test_turbostat_command_at_10_ms_for_the_burst_test(capsys):
    nocap.main(["turbostat-command", "--cpus", "0,56", "--interval", "0.01", "--chunk", "100"])
    out = capsys.readouterr().out.split()
    assert out[out.index("--interval") + 1] == "0.01" and out[out.index("--num_iterations") + 1] == "100"


def test_fast_events_are_a_base_subset_plus_aperf_and_mperf(capsys):
    from hwbench import uncore
    nocap.main(["events", "--set", "fast"])
    assert capsys.readouterr().out.strip() == ",".join(uncore.FAST_EVENTS.values())
    extra = {k: v for k, v in uncore.FAST_EVENTS.items() if k not in uncore.BASE_EVENTS}
    assert extra == {"aperf": "msr/aperf/", "mperf": "msr/mperf/"}
    for name in ("hbm_cas_rd", "hbm_cas_wr", "energy_pkg_j", "cha_clockticks", "pcu_clockticks",
                 "pcu_power_limit_cycles", "pcu_thermal_limit_cycles"):
        assert uncore.FAST_EVENTS[name] == uncore.BASE_EVENTS[name]
    nocap.main(["events"])
    assert capsys.readouterr().out.strip() == ",".join(uncore.BASE_EVENTS.values())


# --------------------------------------------------------------------------- the campaign script
def dry(block, **env):
    done = subprocess.run(
        ["bash", str(ROOT / "scripts/nocap_campaign.sh"), "--dry-run", str(ROOT), "/nonexistent/out", block],
        capture_output=True, text=True, env=dict(os.environ, NOCAP_PYTHON=sys.executable, **env), check=True)
    return done.stdout


def launches(text):
    return [line for line in text.splitlines() if re.match(r"^\s+~\s*\d+s\s", line)]


@pytest.mark.parametrize("block, count", [("smoke", 4), ("e6", 24), ("ustreams", 36), ("e7c", 54),
                                          ("uloaded", 12), ("sustained", 4), ("dual", 4), ("anchor", 7),
                                          ("mix", 42), ("cores", 27), ("conc", 48), ("heat", 21),
                                          ("pages", 21), ("burst", 12), ("tiers", 21)])
def test_dry_run_lists_every_block(block, count):
    out = dry(block)
    assert len(launches(out)) == count
    assert re.search(rf"^{block}: {count} launches, ~[\d.]+ min", out, re.M)


def test_dry_run_options():
    assert len(launches(dry("ustreams", HW_BENCH_SKIP_ISA="1"))) == 30
    assert "u1_isa" in dry("ustreams") and "ISA peaks u1_isa: ~" in dry("ustreams")
    out = dry("sustained", NOCAP_SUSTAINED_NTIMES="8000")
    assert len(launches(out)) == 2 and out.count("--ntimes 8000") == 2
    assert "gemm" not in dry("dual") and "amx" not in dry("dual")
    bad = subprocess.run(["bash", str(ROOT / "scripts/nocap_campaign.sh"), "--dry-run", str(ROOT), "/x", "gemm"],
                         capture_output=True, text=True)
    assert bad.returncode == 2


def test_the_campaign_refuses_to_run_outside_the_allocation(tmp_path):
    env = {k: v for k, v in os.environ.items() if k not in ("SLURM_JOB_ID", "HW_BENCH_EXCLUSIVE")}
    done = subprocess.run(["bash", str(ROOT / "scripts/nocap_campaign.sh"), str(ROOT), str(tmp_path / "out"), "e6"],
                          capture_output=True, text=True, env=dict(env, NOCAP_PYTHON=sys.executable))
    assert done.returncode == 2 and "exclusive allocation" in done.stderr
    assert not (tmp_path / "out").exists()


def stream_gap_args(line):
    label = re.match(r"^\s+~\s*\d+s\s+(\S+)", line).group(1)
    cores = int(re.search(r"\[(\d+) cores", line).group(1))
    args = line.split("stream_gap ", 1)[1].split()
    return label, cores, dict(zip(args[::2], args[1::2]))


@pytest.mark.parametrize("block, campaign", [("e6", "flat-streamgap_e6-20261019T212743Z"),
                                             ("e7c", "flat-streamgap_e7c-20261101T103151Z")])
def test_replicas_launch_exactly_the_baseline_configurations(block, campaign):
    records = {p.stem: json.loads(p.read_text())
               for p in (ROOT / "data/raw/streamgap" / campaign / "records").glob("*.json")}
    planned = {label: (cores, args) for label, cores, args in map(stream_gap_args, launches(dry(block)))}
    assert set(planned) == set(records)
    for label, (cores, args) in planned.items():
        r = records[label]
        assert (r["kernel"], r["init"], r["ntimes"], r["threads"]) == (args["--kernel"], args["--init"], int(args["--ntimes"]), cores), label
        assert 0 <= int(args["--elements"]) - r["elements"] < 64 * 56, label  # whole cache lines per thread
        if r["kernel"] == "mix":
            assert (r["store"], r["reads"], r["unroll"], r["width"], r["pad_lines"]) == (
                args["--store"], int(args["--reads"]), int(args["--unroll"]), int(args["--width"]), int(args["--pad"])), label


def test_submit_refuses_any_node_but_the_flat_node(tmp_path):
    env = dict(os.environ, HW_BENCH_LOGIN_ALIAS="unused", HW_BENCH_REMOTE_ROOT="/x", HW_BENCH_RESULTS_ROOT="/y",
               HW_BENCH_SLURM_ACCOUNT="z", AMX_CONTAINER="/c.sif")
    for node, message in (("cresco8-hbm13", "Cache-mode node"), ("cresco8-hbm02", "runs only on cresco8-hbm14")):
        done = subprocess.run(["bash", str(ROOT / "scripts/submit_nocap.sh"), "e6"], capture_output=True, text=True,
                              env=dict(env, HW_BENCH_NOCAP_NODE=node))
        assert done.returncode == 2 and message in done.stderr
    done = subprocess.run(["bash", str(ROOT / "scripts/submit_nocap.sh"), "e6"], capture_output=True, text=True,
                          env={k: v for k, v in env.items() if k != "HW_BENCH_NOCAP_NODE"})
    assert done.returncode != 0 and "explicit Flat node required" in done.stderr


def test_sbatch_and_submit_pin_the_node_and_hard_code_no_site_value():
    sbatch = (ROOT / "slurm/nocap.sbatch").read_text()
    assert '[[ "$(hostname -s)" == "${HW_BENCH_NOCAP_NODE}" ]] || exit 2' in sbatch
    assert "export HW_BENCH_EXCLUSIVE=1" in sbatch and "scripts/build_benchmarks.sh" in sbatch
    assert "scripts/nocap_campaign.sh" in sbatch
    submit = (ROOT / "scripts/submit_nocap.sh").read_text()
    assert 'RUN_ID="flat-nocap_${BLOCK}-$(date -u +%Y%m%dT%H%M%SZ)"' in submit
    assert "ssh -O check" in submit and "--exclude=notebooks" in submit
    for name in ("nocap_campaign.sh", "nocap_check.py", "submit_nocap.sh", "fetch_nocap.sh"):
        text = (ROOT / "scripts" / name).read_text()
        assert "/lpor1" not in text and "crainic" not in text and "enea.it" not in text


def test_shell_scripts_parse():
    for path in ("scripts/nocap_campaign.sh", "scripts/submit_nocap.sh", "scripts/fetch_nocap.sh", "slurm/nocap.sbatch"):
        assert subprocess.run(["bash", "-n", str(ROOT / path)]).returncode == 0, path


def test_only_the_permitted_privileged_commands_are_used():
    text = (ROOT / "scripts/nocap_campaign.sh").read_text()
    sudo = re.findall(r"sudo -n (\S+)", text)
    assert set(sudo) == {"/usr/bin/perf"}  # turbostat comes from hwbench.turbostat.command()
    for forbidden in ("cpupower", "wrmsr", "> /sys", ">/sys", "tee /sys", "ipmitool"):
        assert forbidden not in text


def test_lever_launches_are_time_based_and_groups_start_together():
    for block in ("mix", "cores", "conc", "heat", "pages", "tiers"):
        for line in launches(dry(block)):
            procs = re.findall(r"\{[^}]*\}", line)
            assert procs and all("--seconds" in p for p in procs), line
            if len(procs) > 1:
                assert all("--start-at @T@" in p for p in procs), line
    for line in launches(dry("burst")):
        assert "[fast]" in line and "OMP_WAIT_POLICY=passive" in line and "--burst 2.5,6,6" in line


def test_heat_and_tiers_bind_every_process_to_its_own_cores():
    for block in ("heat", "tiers"):
        for line in launches(dry(block)):
            cpus = [set(range(int(a), int(b) + 1)) for a, b in re.findall(r"cpus (\d+)-(\d+)", line)]
            for i, x in enumerate(cpus):
                for y in cpus[i + 1:]:
                    assert not x & y, line
