"""Concurrent worker groups: commands, strict residency, matched windows, and the kernel flags."""
import json
import re
from pathlib import Path

import pytest

from hwbench.groups import (
    CHASE_BATCH,
    build_command,
    member_environment,
    parse_numa_maps,
    run_group,
    summarize_group,
)

ROOT = Path(__file__).resolve().parents[1]
SOURCE = (ROOT / "benchmarks" / "hardware.cpp").read_text()
GIB = 2**30
MIB = 2**20


def member(name="s0d0_hbm", kind="read", cpus=range(0, 14), nodes=(8,), policy="membind", **extra):
    m = dict(name=name, domain=name.split("_")[0], cpu_role="domain", mem_role="local_hbm", kind=kind,
             cpus=list(cpus), nodes=list(nodes), policy=policy, init="default", thp="default",
             bytes=2 * GIB, chunk_bytes=4 * MIB)
    m.update(extra)
    return m


# --------------------------------------------------------------------------- commands
def test_membind_read_matches_the_november_command():
    command = build_command(member(), "/b/hardware", 2, 6)
    assert command == ["numactl", "--physcpubind=" + ",".join(map(str, range(14))), "--membind=8",
                       "/b/hardware", "--kind", "read", "--bytes", str(2 * GIB),
                       "--read-chunk-bytes", str(4 * MIB), "--seconds", "2", "--repetitions", "6"]


@pytest.mark.parametrize("policy,flag", [("membind", "--membind=8,9,10,11"),
                                         ("interleave", "--interleave=8,9,10,11"),
                                         ("firsttouch_own", "--membind=8,9,10,11"),
                                         ("firsttouch_bind", "--membind=8,9,10,11"),
                                         ("preferred_spill", "--preferred=8")])
def test_policies(policy, flag):
    command = build_command(member(nodes=(8, 9, 10, 11), policy=policy), "hw", 2)
    assert command[2] == flag


def test_preferred_takes_one_node():
    assert build_command(member(policy="preferred"), "hw", 2)[2] == "--preferred=8"
    with pytest.raises(ValueError, match="exactly one node"):
        build_command(member(policy="preferred", nodes=(8, 9)), "hw", 2)
    with pytest.raises(ValueError, match="policy"):
        build_command(member(policy="bind"), "hw", 2)


def test_local_policy_has_no_memory_flag():
    """``local``: the OS default placement, numactl only pins the CPUs; the nodes are for the residency check."""

    command = build_command(member(policy="local", nodes=(0, 1, 2, 3), cpus=range(56)), "/b/hardware", 2, 6)
    assert command[:3] == ["numactl", "--physcpubind=" + ",".join(map(str, range(56))), "/b/hardware"]
    assert not [arg for arg in command if arg.startswith(("--membind", "--interleave", "--preferred"))]
    with pytest.raises(ValueError, match="needs CPUs and memory nodes"):
        build_command(member(policy="local", nodes=()), "hw", 2)


def test_preferred_spill_prefers_the_first_node_and_needs_a_spill_set():
    command = build_command(member(policy="preferred_spill", nodes=(8, 9, 10, 11, 0)), "hw", 2)
    assert command[2] == "--preferred=8" and command[3] == "hw"
    assert build_command(member(policy="preferred_spill", nodes=(9, 8)), "hw", 2)[2] == "--preferred=9"
    with pytest.raises(ValueError, match="preferred_spill needs the preferred node and at least one spill node"):
        build_command(member(policy="preferred_spill", nodes=(8,)), "hw", 2)


@pytest.mark.parametrize("kind", ["triad", "triad_nt", "copy", "copy_nt"])
def test_stream_kinds_use_the_general_chunk(kind):
    command = build_command(member(kind=kind, chunk_bytes=3 * MIB), "hw", 2)
    i = command.index("--chunk-bytes")
    assert command[i + 1] == str(3 * MIB) and "--read-chunk-bytes" not in command
    assert command[command.index("--kind") + 1] == kind


@pytest.mark.parametrize("init", ["random", "const", "zero"])
@pytest.mark.parametrize("thp", ["on", "off"])
def test_init_and_thp_are_passed(init, thp):
    command = build_command(member(kind="triad", init=init, thp=thp), "hw", 2)
    assert command[command.index("--init") + 1] == init
    assert command[command.index("--thp") + 1] == thp


def test_defaults_are_left_off_and_unchunked_means_legacy():
    command = build_command(member(kind="triad", chunk_bytes=0), "hw", 2)
    assert not {"--init", "--thp", "--chunk-bytes", "--read-chunk-bytes"} & set(command)


def test_latency_member():
    m = member(name="s0d0_chase", kind="latency", cpus=[13], bytes=GIB, init="random", thp="off")
    command = build_command(m, "hw", 2)
    assert command[command.index("--chase-batch") + 1] == str(CHASE_BATCH)
    assert "--init" not in command and "--chunk-bytes" not in command  # a chase has no data pattern
    assert command[command.index("--thp") + 1] == "off"
    with pytest.raises(ValueError, match="one CPU"):
        build_command(member(kind="latency", cpus=[0, 1]), "hw", 2)


@pytest.mark.parametrize("bad", [dict(kind="gemm"), dict(init="ones"), dict(thp="always"),
                                 dict(chunk_bytes=1000), dict(cpus=[]), dict(nodes=[]), dict(bytes=0)])
def test_invalid_members_rejected(bad):
    with pytest.raises(ValueError):
        build_command(member(**bad), "hw", 2)


def test_environment_pins_one_thread_per_cpu_and_drops_foreign_perf_controls(tmp_path):
    env = member_environment(member(cpus=[14, 15, 16]), 2, 4, tmp_path,
                             base=dict(PATH="/bin", HWBENCH_PERF_CTL="x", HWBENCH_PERF_ACK="y"))
    assert env["OMP_NUM_THREADS"] == "3" and env["OMP_PLACES"] == "{14},{15},{16}"
    assert (env["HWBENCH_PARTICIPANT"], env["HWBENCH_PARTICIPANTS"]) == ("2", "4")
    assert env["HWBENCH_SYNC_DIR"] == str(tmp_path)
    assert "HWBENCH_PERF_CTL" not in env and "HWBENCH_PERF_ACK" not in env


def test_parse_numa_maps_counts_anonymous_pages_only():
    text = ("7f00 bind:8 anon=100 dirty=100 N8=60 N9=40 kernelpagesize_kB=4\n"
            "7f10 bind:8 file=/usr/lib/libc.so mapped=10 N0=10 kernelpagesize_kB=4\n"
            "7f20 bind:8 anon=5 dirty=5 N8=5 kernelpagesize_kB=4\n")
    assert parse_numa_maps(text) == {"8": 65, "9": 40}


# --------------------------------------------------------------------------- summary
def window(i, start_shift=0, end_shift=0, planned_shift=0, **fields):
    base = i * 3_000_000_000
    return dict(planned_start_ns=base + planned_shift, start_ns=base + start_shift,
                end_ns=base + 2_000_000_000 + end_shift, elapsed_seconds=2.0, **fields)


def stream_result(gbs, windows=6, working_set=4 * GIB):
    return dict(valid=True, working_set_bytes=working_set, init="random", thp="default", anon_huge_kb=0,
                samples=[window(i, modeled_bytes=int(gbs * 2e9), loads=0) for i in range(windows)])


def chase_result(ns, windows=6):
    loads = int(2e9 / ns)
    return dict(valid=True, working_set_bytes=GIB, samples=[window(i, modeled_bytes=0, loads=loads)
                                                           for i in range(windows)])


def group_record(rates=(150, 140, 130, 120)):
    members = [member(name=f"s0d{d}_hbm", cpus=range(14 * d, 14 * d + 14), nodes=(8 + d,)) for d in range(4)]
    case = dict(name="q2_s0_4dom", question="Q2", block="b1", pattern="random", scope="socket",
                domains_active=4, members=members)
    return dict(schema_version=1, case=case, launch=1,
                results=[stream_result(r) for r in rates],
                resident_pages=[{str(m["nodes"][0]): 500_000} for m in members])


def test_accepts_matched_windows_and_sums_useful_bytes():
    record = group_record()
    record["results"][0]["samples"][0]["modeled_bytes"] *= 10  # the discarded window never counts
    s = summarize_group(record)
    assert s["gbs"] == pytest.approx(540) and s["windows"] == 5 and s["result"] == "gbs"
    assert [m["gbs"] for m in s["members"]] == pytest.approx([150, 140, 130, 120])
    assert s["domain_gbs"] == pytest.approx({"s0d0": 150, "s0d1": 140, "s0d2": 130, "s0d3": 120})
    assert s["socket_gbs"] == pytest.approx({"s0": 540})
    assert s["question"] == "Q2" and s["labels"]["gbs"] == "measured"
    assert s["members"][0]["init"] == "random"


def test_enclosing_window_not_intersection():
    record = group_record()
    for sample in record["results"][3]["samples"]:
        sample["end_ns"] += 20_000_000
    assert summarize_group(record)["gbs"] == pytest.approx(540 * 2 / 2.02)


def test_median_and_range_over_windows():
    record = group_record()
    record["results"][0]["samples"][3]["modeled_bytes"] = int(250 * 2e9)
    s = summarize_group(record)
    assert (s["gbs"], s["low"], s["high"]) == pytest.approx((540, 540, 640))


def test_rejects_insufficient_overlap():
    record = group_record()
    record["results"][2]["samples"][4]["start_ns"] += 150_000_000
    with pytest.raises(ValueError, match="overlap"):
        summarize_group(record)


def test_rejects_unequal_planned_start():
    record = group_record()
    record["results"][1]["samples"][2]["planned_start_ns"] += 1
    with pytest.raises(ValueError, match="planned"):
        summarize_group(record)


def test_rejects_a_single_page_on_a_wrong_node():
    record = group_record()
    record["resident_pages"][2] = {"10": 500_000, "11": 1}
    with pytest.raises(ValueError, match=r"s0d2_hbm: 1 of 500001 anonymous pages outside nodes \[10\] \(N11=1\)"):
        summarize_group(record)


def test_interleaved_pages_inside_the_allowed_set_pass():
    record = group_record()
    record["case"]["members"][0]["nodes"] = [8, 9, 10, 11]
    record["case"]["members"][0]["policy"] = "interleave"
    record["resident_pages"][0] = {"8": 10, "9": 10, "10": 10, "11": 10}
    summarize_group(record)


def test_rejects_missing_residency():
    record = group_record()
    record["resident_pages"][1] = {}
    with pytest.raises(ValueError, match="no anonymous pages"):
        summarize_group(record)
    record["resident_pages"] = record["resident_pages"][:3]
    with pytest.raises(ValueError, match="resident-page"):
        summarize_group(record)


def test_rejects_too_few_windows():
    record = group_record()
    for result in record["results"]:
        result["samples"] = result["samples"][:5]
    with pytest.raises(ValueError, match="five steady"):
        summarize_group(record)


def test_rejects_invalid_or_missing_participant():
    record = group_record()
    record["results"][1]["valid"] = False
    with pytest.raises(ValueError, match="Invalid"):
        summarize_group(record)
    record = group_record()
    record["results"].pop()
    with pytest.raises(ValueError, match="incomplete"):
        summarize_group(record)


def test_rejects_too_little_work():
    record = group_record(rates=(150, 140, 130, 0.5))
    with pytest.raises(ValueError, match="twice"):
        summarize_group(record)


def loaded_latency_record(neighbours=13):
    chase = member(name="s0d0_chase", kind="latency", cpus=[13], bytes=GIB)
    stream = member(name="s0d0_stream", kind="read", cpus=range(neighbours))
    case = dict(name="q6_loaded_n13", question="Q6", members=[chase, stream])
    return dict(case=case, launch=2, results=[chase_result(250.0), stream_result(170)],
                resident_pages=[{"8": 262_144}, {"8": 524_288}])


def test_chase_latency_is_the_result_with_the_streamers_beside_it():
    s = summarize_group(loaded_latency_record())
    assert s["result"] == "latency_ns"
    assert s["latency_ns"] == pytest.approx(250, rel=1e-6)
    assert s["gbs"] == pytest.approx(170) and s["chasers"] == 1 and s["streamers"] == 1
    chase, stream = s["members"]
    assert "gbs" not in chase and chase["ns_per_load"] == pytest.approx(250, rel=1e-6)
    assert stream["gbs"] == pytest.approx(170)
    assert s["domain_gbs"] == pytest.approx({"s0d0": 170})


def test_idle_chase_alone():
    record = loaded_latency_record()
    record["case"]["members"] = record["case"]["members"][:1]
    record["results"] = record["results"][:1]
    record["resident_pages"] = record["resident_pages"][:1]
    s = summarize_group(record)
    assert s["result"] == "latency_ns" and "gbs" not in s and s["latency_ns"] == pytest.approx(250, rel=1e-6)


def test_chase_without_loads_rejected():
    record = loaded_latency_record()
    record["results"][0]["samples"][3]["loads"] = 0
    with pytest.raises(ValueError, match="no loads"):
        summarize_group(record)


def test_turbostat_telemetry_gives_power_and_energy_per_byte():
    record = group_record()
    offset = 0  # CLOCK_REALTIME - CLOCK_MONOTONIC
    rows = []
    for i in range(6):
        for k in range(1, 20):
            t = (i * 3_000_000_000 + k * 100_000_000) / 1e9
            for package, watts in ((0, 350.0), (1, 110.0)):
                rows.append(dict(t_end=t, package=package, cpu=package * 56, bzy_mhz=2000.0, pkg_w=watts,
                                 ram_w=10.0, uncore_mhz=1600.0, pkg_c=60.0))
    record["turbostat"] = dict(interval_s=0.1, offset_ns=offset, rows=rows)
    s = summarize_group(record)
    assert s["ts_pkg_power_w_s0"] == pytest.approx(350) and s["ts_uncore_ghz_s0"] == pytest.approx(1.6)
    assert s["pj_per_useful_byte"] == pytest.approx(460 / 540 * 1e3)
    assert s["labels"]["pj_per_useful_byte"] == "derived"


# --------------------------------------------------------------------------- run_group
class FakeProcess:
    """Stands in for a hardware.cpp participant: marks itself ready, prints its JSON."""

    next_pid = 1000

    def __init__(self, command, env, outputs, **_):
        self.command, self.env = command, env
        FakeProcess.next_pid += 1
        self.pid = FakeProcess.next_pid
        index = int(env["HWBENCH_PARTICIPANT"])
        self.output = outputs[index]
        sync = Path(env["HWBENCH_SYNC_DIR"])
        sync.mkdir(parents=True, exist_ok=True)
        (sync / f"rep0-ready{index}").write_text("1")
        self.returncode = None

    def poll(self):
        return self.returncode

    def communicate(self, timeout=None):
        self.returncode = 0 if self.output is not None and json.loads(self.output)["valid"] else 1
        return (self.output or ""), ("boom" if self.output is None else "")

    def kill(self):
        self.returncode = -9


def fake_run(tmp_path, record, pages_by_index, **kwargs):
    outputs = [json.dumps(r) for r in record["results"]]
    spawned = []

    def popen(command, env, **kw):
        spawned.append(FakeProcess(command, env, outputs, **kw))
        return spawned[-1]

    def numa_maps(pid):
        index = [p.pid for p in spawned].index(pid)
        return "".join(f"7f{index:02x} bind:8 anon={c} N{n}={c} kernelpagesize_kB=4\n"
                       for n, c in pages_by_index[index].items())

    out = run_group(record["case"], 1, tmp_path, "/b/hardware", 2, popen=popen, read_numa_maps=numa_maps,
                    sleep=lambda s: None, **kwargs)
    return out, spawned


def test_run_group_writes_an_accepted_record(tmp_path):
    synthetic = group_record()
    pages = [{str(m["nodes"][0]): 1000} for m in synthetic["case"]["members"]]
    record, spawned = fake_run(tmp_path, synthetic, pages,
                               record_fields=dict(campaign_id="c1", block="b1", tools_missing=["perf"]))
    path = tmp_path / "records" / "q2_s0_4dom_r1.json"
    stored = json.loads(path.read_text())
    assert stored == json.loads(json.dumps(record))
    assert stored["campaign_id"] == "c1" and stored["tools_missing"] == ["perf"]
    assert stored["summary"]["gbs"] == pytest.approx(540) and "rejected" not in stored
    assert stored["resident_pages"] == pages and stored["returncodes"] == [0, 0, 0, 0]
    assert stored["uncore"] is None and stored["turbostat"] is None
    assert [p.env["HWBENCH_PARTICIPANT"] for p in spawned] == ["0", "1", "2", "3"]
    assert spawned[1].command[:3] == ["numactl", "--physcpubind=" + ",".join(map(str, range(14, 28))),
                                      "--membind=9"]
    with pytest.raises(RuntimeError, match="overwrite"):
        fake_run(tmp_path, synthetic, pages)


def test_run_group_keeps_a_rejected_record_with_its_reason(tmp_path):
    synthetic = group_record()
    pages = [{str(m["nodes"][0]): 1000} for m in synthetic["case"]["members"]]
    pages[3]["12"] = 1  # one page on the other socket's HBM
    record, _ = fake_run(tmp_path, synthetic, pages)
    stored = json.loads((tmp_path / "records" / "q2_s0_4dom_r1.json").read_text())
    assert "summary" not in stored and "N12=1" in stored["rejected"] and stored["results"]


def test_run_group_keeps_an_invalid_checksum_as_a_rejection(tmp_path):
    synthetic = group_record()
    synthetic["results"][2]["valid"] = False
    pages = [{str(m["nodes"][0]): 1000} for m in synthetic["case"]["members"]]
    record, _ = fake_run(tmp_path, synthetic, pages)
    assert record["returncodes"][2] == 1 and record["rejected"].startswith("Invalid")


def test_run_group_participant_without_output_is_an_error_record(tmp_path):
    synthetic = group_record()
    outputs = [json.dumps(r) for r in synthetic["results"]]
    outputs[1] = None

    def popen(command, env, **kw):
        return FakeProcess(command, env, outputs)

    with pytest.raises(RuntimeError, match="Participant failed"):
        run_group(synthetic["case"], 1, tmp_path, "hw", 2, popen=popen,
                  read_numa_maps=lambda pid: "7f anon=1 N8=1\n", sleep=lambda s: None)
    stored = json.loads((tmp_path / "records" / "q2_s0_4dom_r1.json").read_text())
    assert "boom" in stored["error"]


class FakeSession:
    def __init__(self, log):
        self.log, self.events = log, []

    def start(self):
        self.events.append("start")
        self.log.write_text("raw")

    def environment(self):
        return dict(HWBENCH_PERF_CTL="/tmp/ctl", HWBENCH_PERF_ACK="/tmp/ack")

    def stop(self):
        self.events.append("stop")
        return "raw counters"

    def result(self, text):
        return dict(text=text)


def test_run_group_counters_session_goes_to_participant_zero(tmp_path):
    synthetic = loaded_latency_record()
    session = FakeSession(tmp_path / "perf.csv")
    record, spawned = fake_run(tmp_path, synthetic, [{"8": 10}, {"8": 10}], counters_session=session)
    assert session.events == ["start", "stop"] and record["uncore"] == {"text": "raw counters"}
    assert spawned[0].env["HWBENCH_PERF_CTL"] == "/tmp/ctl" and "HWBENCH_PERF_CTL" not in spawned[1].env
    assert (tmp_path / "records" / "q6_loaded_n13_r1.perf.csv.gz").exists() and not session.log.exists()
    assert record["summary"]["result"] == "latency_ns"


# --------------------------------------------------------------------------- hardware.cpp
def test_kernel_parses_the_new_flags():
    for flag in ("--init", "--thp", "--chunk-bytes", "--chase-batch"):
        assert f'arg == "{flag}"' in SOURCE
    for value in ("default", "random", "const", "zero"):
        assert f'init_name == "{value}"' in SOURCE
    for value in ("default", "on", "off"):
        assert f'thp_name == "{value}"' in SOURCE
    assert "MADV_NOHUGEPAGE" in SOURCE and "MADV_HUGEPAGE" in SOURCE
    # The random pattern is stream_gap.c's: the same hash of the index, uniform in [1, 2).
    gap = (ROOT / "benchmarks" / "streamgap" / "stream_gap.c").read_text()
    for constant in ("0x9e3779b97f4a7c15", "0xbf58476d1ce4e5b9", "0x94d049bb133111eb"):
        assert constant in SOURCE.lower() and constant in gap.lower()
    assert "splitmix(i * 4 + which) >> 11) * (1.0 / 9007199254740992.0)" in SOURCE


def test_kernel_defaults_keep_the_old_behaviour():
    assert 'std::string init_name = "default", thp_name = "default";' in SOURCE
    assert "long chase_batch = 65536;" in SOURCE
    # The default pattern is the old arithmetic one, and the old allocation path is kept.
    assert "return which == 2 ? 2 - (i % 13) * .001 : 1 + (i % 17) * .001;" in SOURCE
    assert "if (thp != THP_DEFAULT)" in SOURCE and "} else if (align > 64)\n    madvise(p, bytes, MADV_HUGEPAGE);" in SOURCE
    # Unchunked Triad/Copy keep their full-pass byte accounting.
    assert "(readk || stream_chunk_elements) ? moved : (stream || copyk || sweep) ? bytes * loops : 0" in SOURCE


OLD_TOP_FIELDS = ["benchmark", "kernel", "dtype", "implementation", "threads", "working_set_bytes",
                  "per_thread_bytes", "read_chunk_bytes", "hugepages", "k", "chains", "counters", "seed",
                  "samples", "uncore_disable_ns", "checksum", "valid"]
OLD_SAMPLE_FIELDS = ["elapsed_seconds", "start_ns", "end_ns", "planned_start_ns", "operations",
                     "modeled_bytes", "loads", "cycles", "amx_busy_cycles", "counter_scale", "counter_threads",
                     "instructions", "ref_cycles", "dram_read_lines", "dram_write_lines"]
NEW_TOP_FIELDS = ["init", "thp", "chunk_bytes", "chase_batch", "thp_madvise_failures", "anon_huge_kb"]


def emitted_fields(source):
    """JSON keys in the order the source prints them (literal keys and the counter emitter's)."""
    return [a or b for a, b in re.findall(r'\\"(\w+)\\":|emit\("(\w+)"', source)]


def test_json_keeps_every_old_field_in_order_and_appends_the_new_ones():
    # The pre-change kernel printed exactly OLD_TOP_FIELDS[:14] + OLD_SAMPLE_FIELDS + OLD_TOP_FIELDS[14:].
    # Now the chase's ns_per_load follows the old sample fields and the new header fields follow "valid".
    assert emitted_fields(SOURCE) == (OLD_TOP_FIELDS[:14] + OLD_SAMPLE_FIELDS + ["ns_per_load"]
                                      + OLD_TOP_FIELDS[14:] + NEW_TOP_FIELDS)


def test_interleave_residency_must_be_spread_over_its_nodes():
    from hwbench.groups import residency_violation

    even = {"8": 250, "9": 250, "10": 250, "11": 250}
    assert residency_violation(even, [8, 9, 10, 11], "interleave") is None
    # Every page on an allowed node, but nearly all on one: not an interleave.
    lopsided = {"8": 970, "9": 10, "10": 10, "11": 10}
    assert "not spread" in residency_violation(lopsided, [8, 9, 10, 11], "interleave")
    # The same pages under membind to the set are accepted: only interleave asks for the spread.
    assert residency_violation(lopsided, [8, 9, 10, 11], "membind") is None


@pytest.mark.parametrize("policy", ["firsttouch_bind", "local"])
def test_first_touch_policies_must_be_spread_over_their_nodes(policy):
    """firsttouch_bind and local: one process whose threads first-touch their pages on their own tile, so the
    pages lie on the listed nodes and are spread over them like an interleave."""

    from hwbench.groups import residency_violation

    even = {"8": 250, "9": 260, "10": 240, "11": 250}
    assert residency_violation(even, [8, 9, 10, 11], policy) is None
    lopsided = {"8": 970, "9": 10, "10": 10, "11": 10}
    assert residency_violation(lopsided, [8, 9, 10, 11], policy) == (
        f"{policy} not spread: N9=10, N10=10, N11=10 of 1000 pages, below half an even share over [8, 9, 10, 11]")
    missing = {"8": 500, "9": 500}
    assert "N10=0, N11=0" in residency_violation(missing, [8, 9, 10, 11], policy)
    outside = {"8": 250, "9": 250, "10": 250, "11": 249, "0": 1}
    assert residency_violation(outside, [8, 9, 10, 11], policy) == (
        "1 of 1000 anonymous pages outside nodes [8, 9, 10, 11] (N0=1)")
    # One node (a single domain): every page on it, no spread to ask for.
    assert residency_violation({"0": 1000}, [0], policy) is None
    assert "outside nodes [0]" in residency_violation({"0": 999, "8": 1}, [0], policy)


def test_preferred_spill_keeps_any_split_inside_its_nodes():
    from hwbench.groups import residency_violation

    nodes = [8, 9, 10, 11, 0]
    assert residency_violation({"8": 1000}, nodes, "preferred_spill") is None  # it all fitted
    assert residency_violation({"8": 3900, "9": 1100}, nodes, "preferred_spill") is None  # spilled to a tile
    assert residency_violation({"8": 3900, "0": 1100}, nodes, "preferred_spill") is None  # spilled to local DDR
    assert residency_violation({"8": 3900, "12": 1100}, nodes, "preferred_spill") == (
        "1100 of 5000 anonymous pages outside nodes [8, 9, 10, 11, 0] (N12=1100)")


def test_membind_over_a_domains_ddr_and_hbm_accepts_either():
    """local_both: the kernel may put every page on the DDR node (the CPUs' own node); only the set is checked."""

    from hwbench.groups import residency_violation

    assert residency_violation({"0": 1000}, [0, 8], "membind") is None
    assert residency_violation({"0": 500, "8": 500}, [0, 8], "membind") is None
    assert "outside nodes [0, 8]" in residency_violation({"0": 999, "1": 1}, [0, 8], "membind")


def test_a_firsttouch_bind_launch_whose_pages_stayed_on_one_node_is_rejected():
    record = group_record(rates=(500,))
    one = member(name="s0_read_socket_hbm", cpus=range(56), nodes=(8, 9, 10, 11), policy="firsttouch_bind",
                 bytes=8 * GIB)
    record["case"]["members"] = [one]
    record["resident_pages"] = [{"8": 2_000_000, "9": 10}]
    with pytest.raises(ValueError, match=r"member s0_read_socket_hbm: firsttouch_bind not spread: N9=10, N10=0, N11=0"):
        summarize_group(record)
    record["resident_pages"] = [{"8": 500_000, "9": 500_000, "10": 500_000, "11": 500_000}]
    summary = summarize_group(record)
    assert summary["members"][0]["policy"] == "firsttouch_bind" and summary["gbs"] == pytest.approx(500, rel=0.01)


def test_a_node_wide_member_counts_in_no_single_socket():
    """One process over both sockets ("s0+s1"): its rate is not split per socket, so socket_gbs leaves it out."""

    record = group_record(rates=(700, 100))
    wide = member(name="s0+s1_read_socket_hbm", cpus=range(112), nodes=range(8, 16), policy="firsttouch_bind",
                  domain="s0+s1", bytes=16 * GIB)
    record["case"]["members"] = [wide, record["case"]["members"][1]]
    record["resident_pages"] = [{str(n): 100 for n in range(8, 16)}, {"9": 500_000}]
    summary = summarize_group(record)
    assert set(summary["domain_gbs"]) == {"s0+s1", "s0d1"}
    assert summary["socket_gbs"] == {"s0": pytest.approx(100, rel=0.01)}
