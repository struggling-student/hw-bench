"""The two-mode campaign: one case list in roles, resolved per node, its driver, block scripts and submission."""
import ast
import importlib.util
import json
import math
import os
import re
import shutil
import subprocess
import sys
from collections import Counter
from pathlib import Path

import pytest

from hwbench import bandwidth_search, groups, roles, two_modes
from hwbench.topology import discover

ROOT = Path(__file__).resolve().parents[1]
FIXTURES = ROOT / "tests" / "fixtures" / "topology"
DRIVER = ROOT / "scripts" / "run_two_modes.py"
CAMPAIGN = ROOT / "scripts" / "two_modes_campaign.sh"
SUBMIT = ROOT / "scripts" / "submit_two_modes.sh"
SBATCH = ROOT / "slurm" / "two_modes.sbatch"
MODES = ("snc4", "quadrant")
#: The variables that let a block run: an exclusive allocation, or SSH on a drained node.
GATE_VARIABLES = ("SLURM_JOB_ID", "HW_BENCH_EXCLUSIVE", "HW_BENCH_DRAINED_SSH")
GIB = 2**30
#: bash 3.2 on a Mac is /bin/bash; elsewhere any bash.
BASH = "/bin/bash" if Path("/bin/bash").exists() else shutil.which("bash")


@pytest.fixture(scope="module", params=MODES)
def topo(request):
    return discover(FIXTURES / request.param / "node", FIXTURES / request.param / "cpu")


@pytest.fixture(scope="module")
def both():
    return {m: discover(FIXTURES / m / "node", FIXTURES / m / "cpu") for m in MODES}


def load_driver():
    spec = importlib.util.spec_from_file_location("run_two_modes", DRIVER)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


# --------------------------------------------------------------------------- the case list
def test_same_case_names_and_blocks_on_both_nodes(both):
    names = {m: [c["name"] for c in two_modes.cases(t)] for m, t in both.items()}
    assert names["snc4"] == names["quadrant"]
    assert len(set(names["snc4"])) == len(names["snc4"]), "case names are unique"
    assert list(two_modes.blocks()) == list(two_modes.BLOCK_ORDER)
    assert [n for b in two_modes.blocks().values() for n in b] == names["snc4"]
    for mode, t in both.items():
        for c in two_modes.cases(t):
            assert c["block"] in two_modes.BLOCK_ORDER and re.fullmatch(r"[a-z0-9_]+", c["name"])
            assert c["name"].startswith((c["question"].lower() + "_", c["block"] + "_")), c["name"]
            if c["block"] in two_modes.GAP_BLOCKS and c["question"] != two_modes.ANCHOR:
                assert c["name"].startswith(c["block"] + "_"), c["name"]


def test_specification_has_no_node_numbers():
    for spec in two_modes.specs():
        for group in spec["groups"]:
            assert "nodes" not in group and set(group["mem_role"].split("+")) <= set(roles.ROLES)
    source = (ROOT / "src/hwbench/two_modes.py").read_text()
    code = source.split('"""', 2)[2]  # after the module docstring, which explains why literals are wrong
    assert not re.search(r"(membind|interleave|preferred)=\d", code)


def _expected_nodes(topo, member):
    """The member's nodes from its roles: a domain's, a whole socket's (seen from its first domain), or, for a
    node-wide member ("s0+s1"), each socket's in turn."""
    homes = [member["domain"]]
    if re.fullmatch(r"s\d+(\+s\d+)*", member["domain"]):
        homes = [two_modes.domain_id(topo, int(s[1:]), 0) for s in member["domain"].split("+")]
    return list(dict.fromkeys(n for home in homes for n in roles.role_nodes(topo, home, member["mem_role"])))


def test_every_member_resolves_through_roles(topo):
    cpu_node = {cpu: n["node"] for n in topo["numa_nodes"] for cpu in n["cpus"]}
    for c in two_modes.cases(topo):
        for m in c["members"]:
            assert m["nodes"] == _expected_nodes(topo, m), (c["name"], m["name"])
            if m["policy"] == "local":  # the OS default: the nodes are those of the member's CPUs
                assert m["nodes"] == sorted({cpu_node[cpu] for cpu in m["cpus"]}), c["name"]
            assert m["policy"] in groups.POLICIES and m["kind"] in groups.KINDS
            assert m["init"] == c["pattern"] and m["thp"] in groups.THP_MODES
            groups.build_command(m, "hardware", two_modes.SECONDS)  # every member is a valid command


def test_snc4_roles_resolve_to_the_right_nodes(both):
    snc4, quadrant = both["snc4"], both["quadrant"]
    assert roles.memory_nodes(snc4, "s0d2", "local_hbm") == [10]
    cases = {c["name"]: c for c in two_modes.cases(snc4)}
    q1 = cases["q1_read_hbm_k14_d4_random"]["members"]
    assert [(m["domain"], m["nodes"]) for m in q1] == [("s0d0", [8]), ("s0d1", [9]), ("s0d2", [10]), ("s0d3", [11])]
    assert cases["q4_read_hbm_tile_k14_d1_random"]["members"][0]["nodes"] == [9]
    assert cases["q4_read_hbm_remote_k14_d1_random"]["members"][0]["nodes"] == [12]
    assert cases["q4_read_hbm_interleave_k56_s0_thpon_random"]["members"][0]["nodes"] == [8, 9, 10, 11]
    assert cases["q6_latency_local_ddr_n13"]["members"][1]["cpus"] == list(range(1, 14))
    qcases = {c["name"]: c for c in two_modes.cases(quadrant)}
    assert [(m["domain"], m["nodes"]) for m in qcases["q1_read_hbm_k14_d4_random"]["members"]] == [
        ("s0v0", [2]), ("s0v1", [2]), ("s0v2", [2]), ("s0v3", [2])]
    # Same CPU ids and process structure on both nodes.
    for name, c in cases.items():
        if c["members"] and qcases[name]["members"]:
            assert [m["cpus"] for m in c["members"]] == [m["cpus"] for m in qcases[name]["members"]], name


def _domain_cpus(topo):
    if topo["numa_mode"] == "snc4":
        return [d["cpus"] for d in topo["domains"]]
    return [v["cpus"] for s in (0, 1) for v in roles.virtual_domains(topo, s)]


def test_member_cpus_are_disjoint_and_inside_the_scope(topo):
    sockets = [set(s["logical_cpus"]) for s in topo["sockets"]]
    domains = [set(d) for d in _domain_cpus(topo)]
    for c in two_modes.cases(topo):
        cpus = [cpu for m in c["members"] for cpu in m["cpus"]]
        assert len(cpus) == len(set(cpus)), c["name"]
        if not c["members"]:
            continue
        assert len(cpus) == c["total_cores"], c["name"]
        used = set(cpus)
        if c["scope"] == "domain":
            assert any(used <= d for d in domains), c["name"]
        elif c["scope"] == "socket":
            assert any(used <= s for s in sockets) and not any(used <= d for d in domains), c["name"]
        else:
            assert c["scope"] == "two_sockets" and all(used & s for s in sockets), c["name"]
        assert c["domains_active"] == sum(bool(used & d) for d in domains), c["name"]


def test_cases_are_skipped_only_for_the_design_reasons(both):
    assert not [c for c in two_modes.cases(both["snc4"]) if "skip" in c]
    skipped = [c for c in two_modes.cases(both["quadrant"]) if "skip" in c]
    assert skipped and all(c["skip"] in two_modes.SKIP_REASONS for c in skipped)
    gap = {c["name"] for c in skipped if c["block"] in two_modes.GAP_BLOCKS}
    assert gap == {n for b in two_modes.GAP_BLOCKS for n in two_modes.blocks()[b]}  # the anchors too
    assert all(c["skip"] == two_modes.SKIP_SNC4_GAP for c in skipped if c["name"] in gap)
    tile = {s["name"] for s in two_modes.specs() if any(g["mem_role"].startswith("tile_") for g in s["groups"])}
    assert {c["name"] for c in skipped} - gap == tile
    names = {c["name"] for c in two_modes.cases(both["quadrant"])}
    for c in skipped:
        if c["name"] in gap:  # the Quadrant counterpart is listed outside the case list
            assert c["counterpart"] == c["name"] and "same_as" not in c and not c["members"]
            continue
        assert c["counterpart"] in names and c["counterpart"] != c["name"] and c["note"] or c["block"] == "smoke"
    # Q8 runs on Quadrant as a control.
    q8 = [c for c in two_modes.cases(both["quadrant"]) if c["question"] == "Q8" and c["block"] == "q7q8"]
    assert len(q8) == 8 and all(two_modes.launchable(c) and "control" in c["note"] for c in q8)


def _identity(case):
    """What a launch runs: every member's command (numactl binding, CPUs, kind, bytes, init, THP, chunk) and
    the counter session.  firsttouch_own and membind give the same command, so they are the same case."""

    return (case["event_set"], tuple(sorted(tuple(groups.build_command(m, "hw", two_modes.SECONDS))
                                            for m in case["members"])))


SAME_AS = {
    **{f"q1_{kind}_hbm_k{k:02d}_d1_random": f"q3_{kind}_hbm_k{k:02d}_d1_spread_random"
       for kind in ("read", "triad") for k in (4, 10, 14)},
    **{f"q1_{kind}_hbm_k14_d4_random": f"q3_{kind}_hbm_k14_d4_spread_random" for kind in ("read", "triad")},
    "q1_read_ddr_k14_d4_random": "q3_read_ddr_k14_d4_spread_random",
    **{f"q2_{kind}_hbm_k14_d{d}_random": f"q3_{kind}_hbm_k14_d{d}_spread_random"
       for kind in ("read", "triad") for d in (1, 2, 3, 4)},
    **{f"q5_{kind}_hbm_k14_s0_random": f"q3_{kind}_hbm_k14_d4_spread_random" for kind in ("read", "triad")},
    **{f"q3_{kind}_hbm_t56_packed_random": f"q3_{kind}_hbm_k14_d4_spread_random" for kind in ("read", "triad")},
    "q4_read_hbm_local_k14_d1_random": "q3_read_hbm_k14_d1_spread_random",
    "q4_read_hbm_firsttouch_k56_s0_random": "q3_read_hbm_k14_d4_spread_random",
}
#: SNC4 only (under Quadrant the gap blocks are n/a, and a case that is not launched for a reason is not same_as).
SAME_AS_SNC4 = {
    "gtile_read_hbm_s0d0_tile1_k14_random": "q4_read_hbm_tile_k14_d1_random",
    "gtile_latency_tile1_hbm_n00": "q6_latency_tile_hbm_n00",
    "gtile_latency_tile1_ddr_n00": "q6_latency_tile_ddr_n00",
}


def test_same_as_cases_repeat_a_launched_case_of_an_earlier_block_exactly(topo):
    cases = {c["name"]: c for c in two_modes.cases(topo)}
    expected = dict(SAME_AS, **(SAME_AS_SNC4 if topo["numa_mode"] == "snc4" else {}))
    assert {c["name"]: c["same_as"] for c in cases.values() if "same_as" in c} == expected
    order = two_modes.BLOCK_ORDER
    for name, target in expected.items():
        assert two_modes.launchable(cases[target]), name
        assert _identity(cases[name]) == _identity(cases[target]), name
        assert order.index(cases[target]["block"]) <= order.index(cases[name]["block"]), name


#: The deliberate same-day controls (``control_of``): the gddr diagnostic repeats the two cases it questions.
CONTROLS = {"gddr_read_ddr_c00_k04_d1_random": "q1_read_ddr_k04_d1_random",
            "gddr_read_ddr_c01_k04_chase00ddr": "q6_latency_local_ddr_n04",
            **two_modes.SWEEP_CONTROLS}


def test_no_launched_case_repeats_another_except_the_drift_anchor(topo):
    """Launched cases of the analysed blocks are pairwise different launches; only the anchor and the declared
    controls (``control_of``, each identical to the case it names) repeat one.

    The smoke blocks are machinery checks (the analysis excludes them), so their cases may repeat others.
    """

    cases = {c["name"]: c for c in two_modes.cases(topo)}
    declared = {n: c["control_of"] for n, c in cases.items() if c.get("control_of")}
    assert declared == CONTROLS
    for name, target in declared.items():
        if two_modes.launchable(cases[name]):
            assert _identity(cases[name]) == _identity(cases[target]), name
            assert two_modes.BLOCK_ORDER.index(cases[target]["block"]) < two_modes.BLOCK_ORDER.index(cases[name]["block"])
    seen = {}
    for c in cases.values():
        if (not two_modes.launchable(c) or c["block"] in two_modes.SMOKE_BLOCKS or c["question"] == two_modes.ANCHOR
                or c.get("control_of")):
            continue
        key = _identity(c)
        assert key not in seen, (c["name"], seen.get(key))
        seen[key] = c["name"]


def test_every_block_starts_with_the_same_drift_anchor(topo):
    cases = {c["name"]: c for c in two_modes.cases(topo)}
    anchors = []
    for block in two_modes.BLOCK_ORDER:
        name = f"anchor_{block}_read_hbm_k14_d4_random"
        assert two_modes.blocks()[block][0] == name
        anchor = cases[name]
        assert anchor["question"] == two_modes.ANCHOR and anchor["block"] == block
        if block in two_modes.GAP_BLOCKS and topo["numa_mode"] == "quadrant":
            assert anchor["skip"] == two_modes.SKIP_SNC4_GAP and not two_modes.block_launch_order(topo, block)
            continue
        assert two_modes.launchable(anchor)
        assert name in {n for _, n in two_modes.block_launch_order(topo, block)}
        anchors.append(_identity(anchor))
    assert len(set(anchors)) == 1
    socket0 = cases["q3_read_hbm_k14_d4_spread_random"]
    assert anchors[0] == _identity(socket0) and socket0["total_cores"] == 56
    assert [c["name"] for c in cases.values() if c["question"] == two_modes.ANCHOR] == [
        f"anchor_{b}_read_hbm_k14_d4_random" for b in two_modes.BLOCK_ORDER]


def test_working_sets_fit_the_hbm_nodes(topo):
    hbm = {n["node"]: n["memory_bytes"] for n in topo["numa_nodes"] if n["memory_tier"] == "hbm"}
    for c in two_modes.cases(topo):
        for node, nbytes in two_modes.hbm_bytes_per_node(c, topo).items():
            assert nbytes <= two_modes.HBM_NODE_BUDGET <= 0.8 * hbm[node], (c["name"], node, nbytes)


def test_design_shape(both):
    snc4 = {c["name"]: c for c in two_modes.cases(both["snc4"])}
    blocks = two_modes.blocks()
    assert len([n for n in blocks["q1"] if n.startswith("q1_")]) == 3 * 2 * 7
    assert len(blocks["q3a"]) == 1 + 24 + 6 and len(blocks["q3b"]) == 1 + 24 + 6 + 3  # 1: the drift anchor
    assert len(blocks["q6"]) == 1 + 18 and len(blocks["q7q8"]) == 1 + 6 + 8 and len(blocks["q4"]) == 1 + 8
    packed = snc4["q3_read_hbm_t16_packed_random"]
    assert [m["cpus"] for m in packed["members"]] == [list(range(14)), [14, 15]]
    assert snc4["q4_read_hbm_interleave_k14_d1_thpoff_random"]["members"][0]["thp"] == "off"
    assert all(snc4[n]["pattern"] == "random" for n in snc4 if not n.startswith("q7_"))
    assert {snc4[n]["pattern"] for n in blocks["q7q8"] if n.startswith("q7_")} == {"const", "zero"}
    assert all(snc4[n]["event_set"] == "boxes" for n in blocks["q7q8"] if n.startswith("q8_"))
    for c in snc4.values():
        if c["block"] in two_modes.GAP_BLOCKS[1:]:  # their own sizes (test_gap_block_cases_resolve_on_snc4)
            continue
        for m in c["members"]:
            if m["kind"] in ("read", "triad", "copy") and c["question"] not in ("Q4", "Q6", "Q9", "Q10", "Q11"):
                assert m["bytes"] == two_modes.DOMAIN_BYTES, c["name"]


# --------------------------------------------------------------------------- SNC4 gap blocks
GAP_CASES = {
    "gsmoke": ["gsmoke_read_hbm_tile2_k14_d1_random", "gsmoke_read_hbm_ft56_s0_random",
               "gsmoke_read_ddr_local56_s0_random", "gsmoke_read_both_k14_d1_random",
               "gsmoke_read_hbm_spill20_k14_d1_random"],
    "gtile": ([f"gtile_read_hbm_s0d{i}_tile{n}_k14_random" for i in range(4) for n in (1, 2, 3)]
              + [f"gtile_latency_tile{n}_{tier}_n00" for n in (1, 2, 3) for tier in ("hbm", "ddr")]
              + [f"gtile_read_hbm_k14_d4_tile{n}_random" for n in (1, 2)]
              + [f"gtile_read_hbm_s1d{i}_local_k14_random" for i in range(4)]),
    "gplace": ["gplace_read_both_k14_d1_random", "gplace_read_hbm_interleave_hd_k14_d1_random",
               "gplace_read_hbm_spill12_k14_d1_random", "gplace_read_hbm_spill20_k14_d1_random",
               "gplace_read_hbm_spill28_k14_d1_random", "gplace_read_hbm_two20_k14_d1_random",
               "gplace_read_hbm_ft56_s0_random", "gplace_read_hbm_one56_s0_random",
               "gplace_read_ddr_local56_s0_random", "gplace_read_hbm_ft112_random",
               "gplace_read_hbm_ft56_48g_s0_random"],
    "ghybrid": ["ghybrid_read_h12_k14_d1_random", "ghybrid_read_h13_k14_d1_random"]
               + [f"ghybrid_read_h{h:02d}_k14_d4_random" for h in (7, 10, 12, 13)]
               + [f"ghybrid_read_ddr_k{k:02d}_d1_random" for k in (3, 5, 6)] + ["ghybrid_read_ddr_k04_d1_thpoff_random"],
    "gddr": ["gddr_read_ddr_c00_k04_d1_random", "gddr_read_ddr_c01_k04_d1_random", "gddr_read_ddr_c10_k04_d1_random",
             "gddr_read_ddr_c01_k04_chase00ddr", "gddr_read_ddr_c00_k04_chase04ddr", "gddr_read_ddr_c01_k04_chase00hbm",
             "gddr_read_ddr_c00_k04_chase14ddr"],
    "gsweep": ([f"gsweep_read_ddr_s0d0_c{c:02d}_k01" for c in range(14)]
               + [f"gsweep_read_ddr_s0d0_c{c:02d}_k03" for c in range(12)]
               + [f"gsweep_read_ddr_s0d0_c{c:02d}_k04" for c in range(11)]
               + ["gsweep_read_ddr_s0d0_c00_k04_s2", "gsweep_read_ddr_s0d0_c01_k04_s2", "gsweep_read_ddr_s0d0_c00_k04_s4"]
               + [f"gsweep_read_ddr_{d}_c{c:02d}_k04" for d in ("s0d1", "s1d0") for c in (0, 1)]),
    "gfill": [f"gfill_latency_local_{tier}_n55" for tier in ("hbm", "ddr")]
             + ["gfill_read_hbm_remote_k14_d4_random", "gfill_read_ddr_remote_k14_d4_random",
                "gfill_read_hbm_remote_k04_d4_random", "gfill_read_hbm_interleave_k112_thpon_random",
                "gfill_read_hbm_interleave_k112_thpoff_random", "gfill_read_h42_striped_d4_random",
                "gfill_read_h42_contiguous_d4_random", "gfill_read_h84_striped_d8_random"],
}
#: Launches per gap block on SNC4: (cases launched incl. the anchor) x launches per case.
GAP_LAUNCHES = {"gsmoke": 6 * 1, "gtile": (1 + 11 + 4 + 2 + 4) * 3, "gplace": (1 + 11) * 3, "ghybrid": (1 + 6 + 4) * 3,
                 "gddr": (1 + 7) * 3, "gsweep": (1 + 14 + 12 + 11 + 3 + 4) * 3, "gfill": (1 + 2 + 3 + 2 + 3) * 3}


def test_gap_blocks_follow_the_campaign_and_are_snc4_only(both):
    assert two_modes.BLOCK_ORDER[:9] == ("smoke", "q3a", "q3b", "q1", "q2q5", "q4", "q6", "q7q8", "q9")
    assert two_modes.BLOCK_ORDER[9:] == two_modes.GAP_BLOCKS == ("gsmoke", "gtile", "gplace", "ghybrid", "gddr",
                                                                 "gsweep", "gfill")
    assert two_modes.OPTIONAL_BLOCKS == ("q9",) and two_modes.SMOKE_BLOCKS == ("smoke", "gsmoke")
    assert two_modes.launches("gsmoke") == 1 and all(two_modes.launches(b) == 3 for b in GAP_CASES if b != "gsmoke")
    assert two_modes.SKIP_SNC4_GAP == ("n/a in quadrant: SNC4 gap block (Quadrant counterpart listed in "
                                       "analysis/two_modes/quadrant_reference.csv)")
    for block, names in GAP_CASES.items():
        assert two_modes.blocks()[block] == [f"anchor_{block}_read_hbm_k14_d4_random", *names]
        assert len(two_modes.block_launch_order(both["snc4"], block)) == GAP_LAUNCHES[block], block
        assert two_modes.block_launch_order(both["quadrant"], block) == [], block
        assert two_modes.block_estimate_seconds(both["snc4"], block) < 45 * 60, block
        for c in two_modes.block_cases(both["snc4"], block):
            assert c["note"] and c["question"] in ("anchor", "Q1b", "Q1c", "Q1d", "Q1e", "Q4b", "Q6b", "Q9b", "Q10", "Q11",
                                                       "Q12"), c["name"]


def _members(case):
    return [(m["domain"], m["kind"], m["cpus"], m["nodes"], m["policy"], m["bytes"]) for m in case["members"]]


def test_gap_block_cases_resolve_on_snc4(both):
    topo = both["snc4"]
    c = {c["name"]: c for c in two_modes.cases(topo)}
    d0, s0 = list(range(14)), list(range(56))
    two = 2 * GIB
    assert _members(c["gsmoke_read_hbm_tile2_k14_d1_random"]) == [("s0d0", "read", d0, [10], "membind", two)]
    assert _members(c["gtile_read_hbm_s0d2_tile3_k14_random"]) == [("s0d2", "read", list(range(28, 42)), [9],
                                                                    "membind", two)]
    assert _members(c["gtile_latency_tile2_hbm_n00"]) == [("s0d0", "latency", [0], [10], "membind", GIB)]
    assert _members(c["gtile_latency_tile3_ddr_n00"]) == [("s0d0", "latency", [0], [3], "membind", GIB)]
    assert [m["nodes"] for m in c["gtile_read_hbm_k14_d4_tile2_random"]["members"]] == [[10], [11], [8], [9]]
    assert _members(c["gtile_read_hbm_s1d1_local_k14_random"]) == [("s1d1", "read", list(range(70, 84)), [13],
                                                                     "membind", two)]
    assert _members(c["gplace_read_both_k14_d1_random"]) == [("s0d0", "read", d0, [0, 8], "membind", two)]
    assert _members(c["gplace_read_hbm_interleave_hd_k14_d1_random"]) == [("s0d0", "read", d0, [0, 8], "interleave",
                                                                            two)]
    for size in (12, 20, 28):
        assert _members(c[f"gplace_read_hbm_spill{size}_k14_d1_random"]) == [
            ("s0d0", "read", d0, [8, 9, 10, 11, 0], "preferred_spill", size * GIB)]
    assert _members(c["gsmoke_read_hbm_spill20_k14_d1_random"]) == _members(c["gplace_read_hbm_spill20_k14_d1_random"])
    assert _members(c["gplace_read_hbm_two20_k14_d1_random"]) == [("s0d0", "read", d0, [8, 9], "membind", 20 * GIB)]
    assert _members(c["gplace_read_hbm_ft56_s0_random"]) == [("s0", "read", s0, [8, 9, 10, 11], "firsttouch_bind",
                                                              8 * GIB)]
    assert _members(c["gplace_read_hbm_ft56_48g_s0_random"]) == [("s0", "read", s0, [8, 9, 10, 11],
                                                                  "firsttouch_bind", 48 * GIB)]
    assert _members(c["gplace_read_hbm_one56_s0_random"]) == [("s0", "read", s0, [8], "membind", 8 * GIB)]
    assert _members(c["gplace_read_ddr_local56_s0_random"]) == [("s0", "read", s0, [0, 1, 2, 3], "local", 8 * GIB)]
    ft112 = c["gplace_read_hbm_ft112_random"]
    assert _members(ft112) == [("s0+s1", "read", list(range(112)), list(range(8, 16)), "firsttouch_bind", 16 * GIB)]
    assert ft112["members"][0]["cpu_role"] == "node"
    assert (ft112["scope"], ft112["domains_active"], ft112["cores_per_domain"], ft112["total_cores"]) == (
        "two_sockets", 8, 14, 112)
    one56 = c["gplace_read_hbm_one56_s0_random"]
    assert (one56["scope"], one56["domains_active"], one56["cores_per_domain"]) == ("socket", 4, 14)
    for name in ("gsmoke_read_hbm_ft56_s0_random", "gsmoke_read_ddr_local56_s0_random", "gsmoke_read_both_k14_d1_random"):
        assert _members(c[name]) == _members(c[name.replace("gsmoke_", "gplace_")]), name
    share = two_modes.DOMAIN_BYTES // 14 // 4096 * 4096  # per core, as q9
    for h in (12, 13):
        assert _members(c[f"ghybrid_read_h{h}_k14_d1_random"]) == [
            ("s0d0", "read", list(range(h)), [8], "membind", h * share),
            ("s0d0", "read", list(range(h, 14)), [0], "membind", (14 - h) * share)]
    hybrid = c["ghybrid_read_h07_k14_d4_random"]["members"]
    assert [(m["domain"], m["nodes"], len(m["cpus"])) for m in hybrid] == [
        (f"s0d{i}", [node], k) for i in range(4) for node, k in ((8 + i, 7), (i, 7))]
    assert c["ghybrid_read_h13_k14_d4_random"]["cores_per_domain"] == 14
    assert c["ghybrid_read_h13_k14_d4_random"]["domains_active"] == 4
    reads = {0: [0, 1, 2, 3], 1: [1, 2, 3, 4], 10: [10, 11, 12, 13]}
    for offset, cpus in reads.items():
        assert _members(c[f"gddr_read_ddr_c{offset:02d}_k04_d1_random"]) == [("s0d0", "read", cpus, [0], "membind", two)]
    chase = {"gddr_read_ddr_c01_k04_chase00ddr": ("s0d0", [0], [0]), "gddr_read_ddr_c00_k04_chase04ddr": ("s0d0", [4], [0]),
             "gddr_read_ddr_c01_k04_chase00hbm": ("s0d0", [0], [8]), "gddr_read_ddr_c00_k04_chase14ddr": ("s0d1", [14], [1])}
    for name, (domain, cpus, nodes) in chase.items():
        members = _members(c[name])
        assert ("s0d0", "read", reads[int(name[15:17])], [0], "membind", two) in members, name
        assert (domain, "latency", cpus, nodes, "membind", GIB) in members, name
        assert len(members) == 2 and c[name]["total_cores"] == 5, name
    sweep = {"gsweep_read_ddr_s0d0_c07_k01": ("s0d0", [7], [0]), "gsweep_read_ddr_s0d0_c11_k03": ("s0d0", [11, 12, 13], [0]),
             "gsweep_read_ddr_s0d0_c10_k04": ("s0d0", [10, 11, 12, 13], [0]),
             "gsweep_read_ddr_s0d0_c01_k04_s2": ("s0d0", [1, 3, 5, 7], [0]),
             "gsweep_read_ddr_s0d0_c00_k04_s4": ("s0d0", [0, 4, 8, 12], [0]),
             "gsweep_read_ddr_s0d1_c01_k04": ("s0d1", [15, 16, 17, 18], [1]),
             "gsweep_read_ddr_s1d0_c00_k04": ("s1d0", [56, 57, 58, 59], [4])}
    for name, (domain, cpus, nodes) in sweep.items():
        assert _members(c[name]) == [(domain, "read", cpus, nodes, "membind", two)], name
    with pytest.raises(ValueError):
        two_modes._group(None, 4, "local_ddr", stride=2)


def test_gfill_cases_mirror_their_quadrant_counterparts(both):
    topo = both["snc4"]
    c = {c["name"]: c for c in two_modes.cases(topo)}
    two = 2 * GIB
    for tier, first in (("hbm", 8), ("ddr", 0)):
        chase, *readers = _members(c[f"gfill_latency_local_{tier}_n55"])
        assert chase == ("s0d0", "latency", [0], [first], "membind", GIB)
        assert [m[2] for m in readers] == [list(range(1, 14)), *(list(range(14 * i, 14 * i + 14)) for i in (1, 2, 3))]
        assert [m[3] for m in readers] == [[first + i] for i in range(4)] and sum(len(m[2]) for m in readers) == 55
    for tier, first in (("hbm", 12), ("ddr", 4)):
        assert _members(c[f"gfill_read_{tier}_remote_k14_d4_random"]) == [
            (f"s0d{i}", "read", list(range(14 * i, 14 * i + 14)), [first + i], "membind", two) for i in range(4)]
    assert [m["cpus"] for m in c["gfill_read_hbm_remote_k04_d4_random"]["members"]] == [
        list(range(14 * i, 14 * i + 4)) for i in range(4)]
    for thp in ("on", "off"):
        case = c[f"gfill_read_hbm_interleave_k112_thp{thp}_random"]
        assert _members(case) == [("s0+s1", "read", list(range(112)), list(range(8, 16)), "interleave", 16 * GIB)]
        assert case["members"][0]["thp"] == thp and case["scope"] == "two_sockets"

    def tier_cpus(name, tier):
        return sorted(cpu for m in c[name]["members"] if m["mem_role"] == f"local_{tier}" for cpu in m["cpus"])

    # The striped split runs on exactly the CPUs of the Quadrant search's s0/s01_striped_h42.
    quadrant = {case["name"]: case for case in bandwidth_search.matrix(both["quadrant"])}
    for name, reference in (("gfill_read_h42_striped_d4_random", "s0_striped_h42"),
                            ("gfill_read_h84_striped_d8_random", "s01_striped_h42")):
        for tier in ("hbm", "ddr"):
            assert tier_cpus(name, tier) == sorted(cpu for m in quadrant[reference]["members"] if m["tier"] == tier
                                                   for cpu in m["cpus"]), (name, tier)
    counts = lambda name: [len(m["cpus"]) for m in c[name]["members"]]  # noqa: E731
    assert counts("gfill_read_h42_striped_d4_random") == counts("gfill_read_h42_contiguous_d4_random") == [
        11, 3, 10, 4, 11, 3, 10, 4]
    assert tier_cpus("gfill_read_h42_contiguous_d4_random", "ddr") == [11, 12, 13, 24, 25, 26, 27, 39, 40, 41, 52, 53, 54, 55]
    for bad in (dict(picks=[0, 0]), dict(picks=[0]), dict(picks=[0, 1], offset=1), dict(picks=[0, 1], stride=2)):
        with pytest.raises(ValueError, match="picks are"):
            two_modes._group(0, 2, "local_ddr", **bad)


def test_gap_block_commands(both):
    """The numactl placement each new mechanism launches with (fixture ids)."""

    c = {c["name"]: c for c in two_modes.cases(both["snc4"])}

    def placement(name):
        (command,) = [groups.build_command(m, "hw", two_modes.SECONDS) for m in c[name]["members"]]
        return command[1:command.index("hw")]

    assert placement("gplace_read_hbm_spill28_k14_d1_random") == ["--physcpubind=" + ",".join(map(str, range(14))),
                                                                  "--preferred=8"]
    assert placement("gplace_read_ddr_local56_s0_random") == ["--physcpubind=" + ",".join(map(str, range(56)))]
    assert placement("gplace_read_hbm_ft56_s0_random")[1] == "--membind=8,9,10,11"
    assert placement("gplace_read_hbm_ft112_random")[1] == "--membind=" + ",".join(map(str, range(8, 16)))
    assert placement("gplace_read_both_k14_d1_random")[1] == "--membind=0,8"
    assert placement("gplace_read_hbm_interleave_hd_k14_d1_random")[1] == "--interleave=0,8"
    assert placement("gplace_read_hbm_two20_k14_d1_random")[1] == "--membind=8,9"
    assert placement("gplace_read_hbm_one56_s0_random")[1] == "--membind=8"


def test_node_wide_and_local_groups_are_checked(both):
    snc4 = both["snc4"]
    node_wide = two_modes._spec("x_read_node", "Q10", "gplace", [two_modes._group(
        None, 112, "socket_hbm", socket=None, policy="firsttouch_bind", cpu_role="node")])
    assert two_modes._resolve(snc4, node_wide)["members"][0]["domain"] == "s0+s1"
    with pytest.raises(ValueError, match="node-wide group takes whole sockets"):
        two_modes._resolve(snc4, two_modes._spec("x", "Q10", "gplace", [two_modes._group(0, 14, "local_hbm", socket=None)]))
    with pytest.raises(ValueError, match="111 cores do not split evenly over 2 sockets"):
        two_modes._resolve(snc4, two_modes._spec("x", "Q10", "gplace", [two_modes._group(None, 111, "socket_hbm",
                                                                                          socket=None)]))
    # local: no memory flag, so its nodes must be the nodes of its CPUs.
    wrong = two_modes._spec("x", "Q10", "gplace", [two_modes._group(None, 56, "socket_hbm", policy="local",
                                                                    cpu_role="socket")])
    with pytest.raises(ValueError, match=r"local placement: nodes \[8, 9, 10, 11\] are not the nodes of its CPUs \[0, 1, 2, 3\]"):
        two_modes._resolve(snc4, wrong)
    partial = two_modes._spec("x", "Q10", "gplace", [two_modes._group(0, 14, "local_ddr", policy="local")])
    assert two_modes._resolve(snc4, partial)["members"][0]["nodes"] == [0]


def test_spill_is_not_counted_against_the_hbm_budget(both):
    c = {c["name"]: c for c in two_modes.cases(both["snc4"])}
    assert two_modes.hbm_bytes_per_node(c["gplace_read_hbm_spill28_k14_d1_random"], both["snc4"]) == {}
    assert two_modes.hbm_bytes_per_node(c["gplace_read_hbm_ft56_48g_s0_random"], both["snc4"]) == {
        n: 12 * GIB for n in (8, 9, 10, 11)}
    assert two_modes.hbm_bytes_per_node(c["gplace_read_both_k14_d1_random"], both["snc4"]) == {8: GIB}


# --------------------------------------------------------------------------- launch order and estimates
def test_every_launch_appears_once_in_the_rotated_order(topo):
    for block in two_modes.BLOCK_ORDER:
        names = [c["name"] for c in two_modes.block_cases(topo, block) if two_modes.launchable(c)]
        order = two_modes.block_launch_order(topo, block)
        count = two_modes.launches(block)
        assert Counter(order) == Counter((launch, n) for launch in range(1, count + 1) for n in names)
        launch_seq = [launch for launch, _ in order]
        assert launch_seq == sorted(launch_seq)
    order = two_modes.launch_order(list("abcdef"), 3)
    assert [n for _, n in order] == list("abcdef") + list("bafedc") + list("efabcd")


def test_block_estimates_under_an_hour_and_time_limits_under_a_day(topo):
    for block in two_modes.BLOCK_ORDER:
        est = two_modes.block_estimate_seconds(topo, block)
        if block in two_modes.GAP_BLOCKS and topo["numa_mode"] == "quadrant":
            assert est == two_modes.SETUP_S, block  # nothing launched
            continue
        assert two_modes.SETUP_S < est < 60 * 60, block
        hours = int(two_modes.time_limit(est).split(":")[0])
        assert hours < 24
    assert two_modes.time_limit(600) == "00:45:00"
    with pytest.raises(ValueError):
        two_modes.time_limit(10 * 3600)


# --------------------------------------------------------------------------- per-box counters
def test_box_events_replace_the_merged_cas_events():
    pmus = [f"uncore_type_14_{i}" for i in range(32)] + [f"uncore_imc_{i}" for i in range(8)] + [
        "uncore_imc_free_running_0", "uncore_cha_0", "power", "cpu"]
    events = two_modes.box_events(pmus, two_modes_base())
    assert not set(two_modes.BOX_TOTALS) & set(events)
    assert sum(name.startswith("hbm_") for name in events) == 64 and sum(name.startswith("ddr_") for name in events) == 16
    assert events["hbm_rd_b31"] == "uncore_type_14_31/event=0x05,umask=0xcf,name=hbm_rd_b31/"
    assert events["ddr_wr_i07"] == "uncore_imc_7/event=0x05,umask=0xf0,name=ddr_wr_i07/"
    assert {"energy_pkg_j", "cha_clockticks", "pcu_thermal_limit_cycles"} <= set(events)
    with pytest.raises(ValueError):
        two_modes.box_events(["uncore_imc_0"], two_modes_base())


def two_modes_base():
    from hwbench import uncore

    return uncore.BASE_EVENTS


def test_box_totals_are_rebuilt_per_socket():
    parsed = dict(counts={"0": {"hbm_rd_b00": [1.0, 2.0], "hbm_rd_b01": [3.0, None], "ddr_rd_i00": [5.0, 6.0]}},
                  run_ns={"0": {"hbm_rd_b00": [10.0, 10.0], "hbm_rd_b01": [9.0, 10.0]}})
    two_modes.add_box_totals(parsed)
    assert parsed["counts"]["0"]["hbm_cas_rd"] == [4.0, None]
    assert parsed["counts"]["0"]["ddr_cas_rd"] == [5.0, 6.0]
    assert parsed["run_ns"]["0"]["hbm_cas_rd"] == [9.0, 10.0]


# --------------------------------------------------------------------------- driver
def run_driver(*args, env=None):
    return subprocess.run([sys.executable, str(DRIVER), *args], capture_output=True, text=True, env=env, cwd=ROOT)


@pytest.mark.parametrize("mode", MODES)
def test_dry_run_of_every_block(mode):
    for block in two_modes.BLOCK_ORDER:
        done = run_driver("--dry-run", "--fixture", mode, "--block", block)
        assert done.returncode == 0, done.stderr
        last = done.stdout.strip().splitlines()[-1]
        minutes = float(re.search(r"= ~([\d.]+) min", last).group(1))
        assert minutes < 60, last
        assert f"{block} ({mode}):" in last and "sbatch --time" in last
        if block in two_modes.GAP_BLOCKS and mode == "quadrant":
            assert f"{block} (quadrant): 0 launches" in last and "cpus " not in done.stdout
            continue
        assert "cpus " in done.stdout and "nodes " in done.stdout


def test_dry_run_from_a_topology_file(tmp_path, both):
    path = tmp_path / "topology.json"
    path.write_text(json.dumps(both["snc4"]))
    done = run_driver("--dry-run", "--topology", str(path), "--block", "q4")
    assert done.returncode == 0 and "q4_read_hbm_tile_k14_d1_random" in done.stdout
    done = run_driver("--dry-run", "--topology", str(path), "--block", "q4", "--expect-mode", "quadrant")
    assert done.returncode == 2


@pytest.mark.parametrize("env", [{}, {"SLURM_JOB_ID": "1"}, {"HW_BENCH_EXCLUSIVE": "1"},
                                 {"SLURM_JOB_ID": "1", "HW_BENCH_EXCLUSIVE": "0"},
                                 {"SLURM_JOB_ID": "1", "HW_BENCH_DRAINED_SSH": "1"}, {"HW_BENCH_DRAINED_SSH": "0"}])
def test_driver_refuses_outside_the_exclusive_allocation(tmp_path, env):
    base = {k: v for k, v in os.environ.items() if k not in GATE_VARIABLES}
    done = run_driver("--block", "smoke", "--output", str(tmp_path / "c"), "--binary", "hardware",
                      "--expect-mode", "snc4", env=dict(base, **env))
    assert done.returncode == 2 and "exclusive allocation" in done.stderr
    assert not (tmp_path / "c").exists()


@pytest.mark.parametrize("mode", MODES)
def test_synthetic_records_pass_the_group_summary(tmp_path, mode):
    done = run_driver("--synthetic", str(tmp_path), "--fixture", mode, "--block", "all")
    assert done.returncode == 0, done.stderr
    topo = discover(FIXTURES / mode / "node", FIXTURES / mode / "cpu")
    for block in two_modes.BLOCK_ORDER:
        out = tmp_path / f"{mode}-twomodes_{block}-synthetic"
        meta = json.loads((out / "campaign.json").read_text())
        assert meta["synthetic"] is True and meta["mode"]["numa_mode"] == mode
        records = sorted((out / "records").glob("*.json"))
        assert sorted(p.stem for p in records) == sorted(meta["expected_records"])
        assert len(records) == len(two_modes.block_launch_order(topo, block))
        for path in records:
            record = json.loads(path.read_text())
            assert record["synthetic"] is True and record["block"] == block
            for key in ("schema_version", "campaign_id", "launch", "order_index", "mode", "node", "role_map", "case",
                        "resident_pages", "results", "uncore", "turbostat", "tools_missing", "summary"):
                assert key in record, key
            summary = groups.summarize_group(record)
            assert summary["windows"] == groups.STEADY_WINDOWS
            assert set(record["summary"]["labels"].values()) == {"modelled"}
            if summary["result"] == "gbs":
                assert summary["gbs"] > 0 and "pkg_power_w_s0" in summary and "ts_bzy_mhz_s0" in summary
                assert "pcu_power_limit_frac_s0" in summary and "uncore_ghz_s0" in summary
            else:
                assert summary["latency_ns"] > 0


def test_synthetic_model_depends_on_mode_and_power(both):
    driver = load_driver()
    model = {}
    for mode, topo in both.items():
        cases = {c["name"]: c for c in two_modes.cases(topo)}
        model[mode] = {n: driver.model_launch(topo, cases[n]) for n in cases if cases[n]["members"]}
    for mode in both:
        full, low = model[mode]["q3_read_hbm_k14_d4_spread_random"], model[mode]["q3_read_hbm_k04_d4_spread_random"]
        assert full["clip"][0] == 1.0 and low["clip"][0] == 0.0
        assert full["uncore_ghz"][0] < low["uncore_ghz"][0] == driver.MODEL["uncore_ghz"][1]
        assert max(full["power"].values()) <= driver.MODEL["pl1_w"]
    gbs = lambda mode, name: sum(model[mode][name]["rate"])  # noqa: E731
    assert 500 < gbs("quadrant", "q3_read_hbm_k14_d4_spread_random") < 650
    assert 200 < gbs("quadrant", "q1_read_hbm_k14_d1_random") < 250
    assert gbs("snc4", "q3_read_hbm_k04_d4_spread_random") > gbs("quadrant", "q3_read_hbm_k04_d4_spread_random")
    assert gbs("snc4", "q1_read_ddr_k14_d1_random") < gbs("quadrant", "q1_read_ddr_k14_d1_random")
    local = gbs("snc4", "q4_read_hbm_local_k14_d1_random")
    assert gbs("snc4", "q4_read_hbm_tile_k14_d1_random") < local and gbs("snc4", "q4_read_hbm_remote_k14_d1_random") < local / 2
    cases = {c["name"]: c for c in two_modes.cases(both["snc4"])}
    record = driver.synthetic_record(both["snc4"], cases["q3_read_hbm_k14_d4_spread_random"], 1, 0, {})
    assert driver.steady_thermal_cycles(record) == 0.0


def test_synthetic_model_places_the_new_policies(both):
    """local and firsttouch_bind: every thread on its own tile's node; preferred_spill: the preferred node up to
    its capacity, the rest on the next allowed node (all modelled)."""

    driver = load_driver()
    topo = both["snc4"]
    cases = {c["name"]: c for c in two_modes.cases(topo)}
    gbs = lambda name: sum(driver.model_launch(topo, cases[name])["rate"])  # noqa: E731
    anchor = gbs("anchor_gplace_read_hbm_k14_d4_random")
    assert gbs("gplace_read_hbm_ft56_s0_random") == pytest.approx(anchor, rel=0.02)
    assert gbs("gplace_read_ddr_local56_s0_random") < 0.6 * anchor
    assert gbs("gplace_read_hbm_one56_s0_random") < 0.5 * anchor
    assert gbs("gplace_read_hbm_ft112_random") > 1.8 * anchor
    wide = driver.model_launch(topo, cases["gplace_read_hbm_ft112_random"])
    assert set(wide["power"]) == {0, 1} and wide["clip"][0] == wide["clip"][1] > 0
    assert gbs("gplace_read_hbm_spill28_k14_d1_random") < gbs("gplace_read_hbm_spill12_k14_d1_random")
    pages = {}
    for size in (12, 20, 28):
        record = driver.synthetic_record(topo, cases[f"gplace_read_hbm_spill{size}_k14_d1_random"], 1, 0, {})
        (pages[size],) = record["resident_pages"]
        assert groups.summarize_group(record)["members"][0]["policy"] == "preferred_spill"
    assert set(pages[12]) == {"8"} and set(pages[20]) == set(pages[28]) == {"8", "9"}
    assert pages[28]["8"] == pages[20]["8"] < 16 * GIB // 4096 < pages[28]["8"] + pages[28]["9"]
    local = driver.synthetic_record(topo, cases["gplace_read_ddr_local56_s0_random"], 1, 0, {})
    assert local["resident_pages"] == [{str(n): 8 * GIB // 4096 // 4 for n in range(4)}]


def test_synthetic_box_records_have_the_real_per_box_shape(both):
    """The real path: BoxSession events named hbm_rd_bNN ... parsed by uncore.parse into counts[socket], totals rebuilt."""
    from hwbench import uncore

    driver = load_driver()
    pmus = [f"uncore_type_14_{i}" for i in range(32)] + [f"uncore_imc_{i}" for i in range(8)]
    events = two_modes.box_events(pmus, uncore.BASE_EVENTS)
    # One interval of the CSV perf writes with --per-socket -x, for the box events: parse keys it as the real session.
    printed = {v: k for k, v in uncore.PRINTED.items()}
    names = [printed.get(n, uncore._printed_name(e)) for n, e in events.items()]  # what perf prints per event
    lines = ["Events disabled", "Events enabled"]
    for t in ("0.1", "0.2", "0.3"):
        lines += [f"{t},S{s},56,{i + 1},,{name},100000000,100.00" for s in (0, 1) for i, name in enumerate(names)]
    lines.insert(-2 * len(names), "Events disabled")
    real = two_modes.add_box_totals(uncore.parse("\n".join(lines), events))
    assert set(real["counts"]) == {"0", "1"} and "hbm_rd_b31" in real["counts"]["0"] and "hbm_cas_rd" in real["counts"]["0"]
    for mode, topo in both.items():
        cases = {c["name"]: c for c in two_modes.cases(topo)}
        for d in range(4):
            record = driver.synthetic_record(topo, cases[f"q8_read_hbm_k14_dom{d}_boxes_random"], 1, 0, {})
            counts = record["uncore"]["counts"]
            assert set(counts) == set(real["counts"]) and set(counts["0"]) == set(real["counts"]["0"])
            boxes = [counts["0"][f"hbm_rd_b{b:02d}"][0] for b in range(32)]
            assert sum(boxes) == pytest.approx(counts["0"]["hbm_cas_rd"][0])
            busy = [b for b, v in enumerate(boxes) if v > 0]
            assert busy == (list(range(8 * d, 8 * d + 8)) if mode == "snc4" else list(range(32)))
        base = driver.synthetic_record(topo, cases["q1_read_hbm_k14_d1_random"], 1, 0, {})
        assert not any(two_modes.BOX_COLUMN.match(k) for k in base["uncore"]["counts"]["0"])


def test_tools_probe_runs_only_sudo_list():
    driver = load_driver()
    calls = []

    def fake(command, **kwargs):
        calls.append(command)
        return subprocess.CompletedProcess(command, 1, "", "not allowed")

    probe = driver.probe_tools(run=fake)
    assert set(probe) == {"perf", "turbostat", "ipmitool"}
    assert all(c[:3] == ["sudo", "-n", "-l"] for c in calls)
    assert not any(p["usable"] for p in probe.values())


def test_foreign_job_check():
    driver = load_driver()
    seen = []

    def squeue(command, **kwargs):
        seen.append(command)
        return subprocess.CompletedProcess(command, 0, "77 RUNNING\n78 PENDING\n", "")

    assert driver.foreign_jobs("n", "77", run=squeue) == ["78 PENDING"]
    assert "%u" not in " ".join(seen[0])  # no user names in the logs
    failing = subprocess.CompletedProcess([], 1, "", "boom")
    with pytest.raises(RuntimeError):
        driver.foreign_jobs("n", "77", run=lambda *a, **k: failing, tries=1)


def test_node_code_parses_as_python_3_9():
    for rel in ("src/hwbench/two_modes.py", "scripts/run_two_modes.py", "src/hwbench/roles.py",
                "src/hwbench/topology.py", "src/hwbench/groups.py", "src/hwbench/uncore.py", "src/hwbench/turbostat.py"):
        source = (ROOT / rel).read_text()
        tree = ast.parse(source, feature_version=(3, 9))
        assert "from __future__ import annotations" in source, rel
        assert not any(isinstance(node, ast.Match) for node in ast.walk(tree) if hasattr(ast, "Match")), rel


# --------------------------------------------------------------------------- shell
@pytest.mark.parametrize("mode", MODES)
def test_block_wrapper_dry_run_in_plain_bash(mode):
    done = subprocess.run([BASH, str(CAMPAIGN), "--dry-run", str(ROOT), "-", mode, "q4"], capture_output=True,
                          text=True, env=dict(os.environ, TWO_MODES_PYTHON=sys.executable))
    assert done.returncode == 0, done.stderr
    assert "q4_read_hbm_local_k14_d1_random" in done.stdout and "thermal stop at min(77" in done.stdout


def test_drained_reads_the_node_state():
    driver = load_driver()

    def scontrol(state, code=0):
        return lambda *a, **k: subprocess.CompletedProcess(a, code, f"NodeName=n\n   State={state} Weight=1\n" if state else "", "x")

    assert driver.drained("n", run=scontrol("IDLE+DRAIN")) and driver.drained("n", run=scontrol("DOWN+DRAIN"))
    assert not driver.drained("n", run=scontrol("IDLE")) and not driver.drained("n", run=scontrol("DOWN"))
    with pytest.raises(RuntimeError, match="scontrol failed"):
        driver.drained("n", run=scontrol("IDLE", code=1), tries=1)
    assert driver.launch_method({"SLURM_JOB_ID": "7", "HW_BENCH_EXCLUSIVE": "1"}) == "slurm_exclusive"
    assert driver.launch_method({"HW_BENCH_DRAINED_SSH": "1"}) == "ssh_drained"


def test_block_wrapper_refuses_bad_arguments_and_outside_slurm(tmp_path):
    env = {k: v for k, v in os.environ.items() if k not in GATE_VARIABLES}
    for args in (["cache", "q4"], ["snc4", "q10"]):
        done = subprocess.run([BASH, str(CAMPAIGN), str(ROOT), str(tmp_path), *args], capture_output=True, text=True,
                              env=env)
        assert done.returncode == 2
    done = subprocess.run([BASH, str(CAMPAIGN), str(ROOT), str(tmp_path / "c"), "snc4", "smoke"],
                          capture_output=True, text=True, env=env)
    assert done.returncode == 2 and "exclusive allocation" in done.stderr and not (tmp_path / "c").exists()


def fake_node(tmp_path, state):
    """A PATH with a Slurm that reports this machine in ``state`` with no jobs, and an idle hostname."""

    fake = tmp_path / "bin"
    fake.mkdir()
    for name, body in {"hostname": "echo fakenode", "squeue": "exit 0", "sleep": "exit 0",
                       "scontrol": f"echo 'NodeName=fakenode CPULoad=0.01'; echo '   State={state} ThreadsPerCore=1'"}.items():
        (fake / name).write_text(f"#!/bin/bash\n{body}\n")
        (fake / name).chmod(0o755)
    env = {k: v for k, v in os.environ.items() if k not in GATE_VARIABLES}
    return dict(env, PATH=f"{fake}:{env['PATH']}", HW_BENCH_TWO_MODES_NODE="fakenode", TWO_MODES_PYTHON=sys.executable)


@pytest.mark.skipif(not Path("/proc/loadavg").exists(), reason="the idle check reads /proc/loadavg")
def test_ssh_wrapper_needs_a_drained_node(tmp_path):
    env = dict(fake_node(tmp_path, "IDLE"), HW_BENCH_DRAINED_SSH="1")
    done = subprocess.run([BASH, str(CAMPAIGN), str(ROOT), str(tmp_path / "c"), "snc4", "gfill"], capture_output=True,
                          text=True, env=env)
    assert done.returncode == 2 and "is not drained in Slurm (State=IDLE)" in done.stdout


def test_ssh_wrapper_checks_the_drain_before_anything_else():
    text = CAMPAIGN.read_text()
    order = [text.index(s) for s in ('if [[ "${LAUNCH}" == ssh_drained ]]; then check_drained; fi',
                                     "for _ in $(seq 1 120)", "\ncheck_alone own\n", "node_state start\nSTARTED=1")]
    assert order == sorted(order)
    assert 'elif [[ -z "${JOB}" && "${HW_BENCH_DRAINED_SSH:-}" == 1 ]]' in text


def test_block_wrapper_has_the_stop_rules():
    text = CAMPAIGN.read_text()
    for needle in ("THERMAL_STOP_C=77", "THERMAL_MARGIN_C=5", "EXPECTED_TJMAX_C=82", "check_alone own",
                   "--expect-numa-mode", "build_benchmarks.sh", "node_state start", "node_state end",
                   "TjMax unreadable", "$1 < 0.5", "ABORT_THERMAL"):
        assert needle in text, needle
    assert "sudo" not in text.replace("sudo is used only", "")


def test_sbatch_directives_and_no_node_name():
    text = SBATCH.read_text()
    directives = {line.split(None, 1)[1].strip() for line in text.splitlines() if line.startswith("#SBATCH ")}
    assert {"--exclusive", "--mem=0", "--cpus-per-task=112", "--nodes=1", "--ntasks=1"} <= directives
    assert not any(d.startswith(("--nodelist", "-w", "--exclude")) for d in directives)
    assert "hbm1" not in text and '"$(hostname -s)" == "${HW_BENCH_TWO_MODES_NODE}"' in text
    assert "export HW_BENCH_EXCLUSIVE=1" in text


def submit(*args, **env):
    base = {k: v for k, v in os.environ.items() if not k.startswith("HW_BENCH_")}
    base.update(HW_BENCH_LOGIN_ALIAS="alias", HW_BENCH_REMOTE_ROOT="/stage", HW_BENCH_RESULTS_ROOT="/results",
                HW_BENCH_SLURM_ACCOUNT="acct", HW_BENCH_QUADRANT_NODE="nodeq", HW_BENCH_SNC4_NODE="nodes",
                HW_BENCH_PYTHON=sys.executable)
    base.update(env)
    return subprocess.run([BASH, str(SUBMIT), *args], capture_output=True, text=True, env=base)


def test_submit_prints_the_commands_with_the_gate_dependency():
    done = submit("--print", "snc4", "smoke", HW_BENCH_SNC4_AFTER_JOB="4242")
    assert done.returncode == 0, done.stderr
    lines = done.stdout.splitlines()
    assert lines[0] == "ssh -O check alias"
    job = next(line for line in lines if "sbatch --parsable" in line)
    assert "--dependency=afterany:4242" in job and "--nodelist=nodes" in job and "--exclusive --mem=0" in job
    assert "HW_BENCH_EXPECT_MODE=snc4" in job and "slurm/two_modes.sbatch" in job
    assert re.search(r"/stage/snc4-twomodes_smoke-\d{8}T\d{6}Z", job)
    assert any("squeue" in line and "--me" in line for line in lines)
    q = submit("--print", "quadrant", "q3a", HW_BENCH_SNC4_AFTER_JOB="4242")
    job = next(line for line in q.stdout.splitlines() if "sbatch --parsable" in line)
    assert q.returncode == 0 and "--dependency" not in job and "--nodelist=nodeq" in job
    cleared = submit("--print", "snc4", "q1", HW_BENCH_SNC4_GATE_CLEARED="1")
    assert cleared.returncode == 0 and "--dependency" not in cleared.stdout


@pytest.mark.parametrize("args,env,message", [
    (("--print", "cache", "smoke"), {}, "usage"),
    (("--print", "snc4", "q10"), {"HW_BENCH_SNC4_AFTER_JOB": "1"}, "unknown block"),
    (("--print", "snc4", "smoke"), {}, "refusing the SNC4 node"),
    (("--print", "snc4", "smoke"), {"HW_BENCH_SNC4_AFTER_JOB": "abc"}, "not a job id"),
    (("--print", "quadrant", "smoke"), {"HW_BENCH_SNC4_NODE": "nodeq"}, "same node"),
])
def test_submit_refuses(args, env, message):
    done = submit(*args, **env)
    assert done.returncode == 2 and message in done.stderr
    assert "ssh" not in done.stdout


def test_submit_script_rules():
    text = SUBMIT.read_text()
    assert 'run ssh -O check "${HW_BENCH_LOGIN_ALIAS}"' in text
    code = [line for line in text.splitlines() if not line.lstrip().startswith("#")]
    assert not any(line.lstrip().startswith(("source ", ". ")) for line in code)
    assert "--dependency=afterany:${GATE}" in text and "HW_BENCH_SNC4_GATE_CLEARED" in text
    for exclude in (".git", ".venv", "data", "figures", "notebooks", "build", "__pycache__"):
        assert f"--exclude={exclude} " in text
    assert not re.search(r"hbm\d\d|\b\d{6,}\b", text)  # no node name, no job id


def test_submit_over_ssh_starts_the_block_detached_and_submits_no_job():
    done = submit("--print", "--ssh", "snc4", "gfill", HW_BENCH_SNC4_GATE_CLEARED="1")
    assert done.returncode == 0, done.stderr
    assert "sbatch" not in done.stdout and "launch=ssh_drained" in done.stdout
    start = next(line for line in done.stdout.splitlines() if "nohup" in line)
    assert start.startswith("ssh alias 'ssh -o BatchMode=yes nodes ")
    for part in ("HW_BENCH_DRAINED_SSH=1", "HW_BENCH_TWO_MODES_NODE=nodes", "HW_BENCH_EXPECT_MODE=snc4", "setsid", "ssh.out"):
        assert part in start, part
    waits = submit("--print", "--ssh", "snc4", "gfill", HW_BENCH_SNC4_AFTER_JOB="42")
    assert waits.returncode == 2 and "cannot wait for a job" in waits.stderr
    assert submit("--ssl", "snc4", "gfill").returncode == 2


def test_env_example_names_the_two_mode_variables_without_values():
    text = (ROOT / "configs" / "cresco8.env.example").read_text()
    for name in ("HW_BENCH_QUADRANT_NODE", "HW_BENCH_SNC4_NODE", "HW_BENCH_SNC4_AFTER_JOB"):
        assert f'export {name}=""' in text


def test_fetch_scrubs_and_checks():
    text = (ROOT / "scripts" / "fetch_two_modes.sh").read_text()
    assert "data/raw/two_modes/${CAMPAIGN}" in text and "ssh -O check" in text
    assert 'scrub_raw.py" "${dir}"' in text and 'scrub_raw.py" --check "${dir}"' in text
    assert 'sanitize "${DEST}"' in text and "<stage-root>" in text and "<results-root>" in text


def _script_blocks():
    """The block list each shell script accepts or lists."""

    def case_list(path):
        text = path.read_text()
        match = re.search(r'case "\$\{BLOCK\}" in\n\s*([a-z0-9| ]+)\) ;;', text)
        return [b.strip() for b in match.group(1).split("|")]

    fetch = (ROOT / "scripts" / "fetch_two_modes.sh").read_text()
    dry = (ROOT / "scripts" / "two_modes_dry_run.sh").read_text()
    return {
        "two_modes_campaign.sh": case_list(CAMPAIGN),
        "submit_two_modes.sh": case_list(SUBMIT),
        "fetch_two_modes.sh": re.search(r"twomodes_\(([a-z0-9|]+)\)-", fetch).group(1).split("|"),
        "two_modes_dry_run.sh": (re.search(r'^BLOCKS="([^"]+)"', dry, re.M).group(1).split()
                                 + re.search(r'^GAP_BLOCKS="([^"]+)"', dry, re.M).group(1).split()),
    }


def test_every_script_knows_every_block_in_order():
    for script, listed in _script_blocks().items():
        assert listed == list(two_modes.BLOCK_ORDER), script
    for script in (CAMPAIGN, SUBMIT):  # the usage lines name them too
        assert "|".join(two_modes.BLOCK_ORDER) in script.read_text().replace(" ", ""), script.name


def test_gap_blocks_are_refused_on_the_quadrant_node(tmp_path):
    env = {k: v for k, v in os.environ.items() if k not in GATE_VARIABLES}
    for block in two_modes.GAP_BLOCKS:
        done = subprocess.run([BASH, str(CAMPAIGN), str(ROOT), str(tmp_path / "c"), "quadrant", block],
                              capture_output=True, text=True, env=env)
        assert done.returncode == 2 and f"block {block} is SNC4 only" in done.stderr and not (tmp_path / "c").exists()
        refused = submit("--print", "quadrant", block)
        assert refused.returncode == 2 and f"block {block} is SNC4 only" in refused.stderr and "ssh" not in refused.stdout
    # The dry run still lists them under Quadrant: every case n/a, nothing launched.
    done = subprocess.run([BASH, str(CAMPAIGN), "--dry-run", str(ROOT), "-", "quadrant", "gplace"], capture_output=True,
                          text=True, env=dict(os.environ, TWO_MODES_PYTHON=sys.executable))
    assert done.returncode == 0 and "gplace (quadrant): 0 launches" in done.stdout
    assert done.stdout.count(two_modes.SKIP_SNC4_GAP) == len(two_modes.blocks()["gplace"])


def test_submit_prints_a_gap_block_for_the_snc4_node():
    done = submit("--print", "snc4", "gtile", HW_BENCH_SNC4_GATE_CLEARED="1")
    assert done.returncode == 0, done.stderr
    job = next(line for line in done.stdout.splitlines() if "sbatch --parsable" in line)
    limit = two_modes.time_limit(math.ceil(two_modes.block_estimate_seconds(discover(FIXTURES / "snc4" / "node",
                                                                                     FIXTURES / "snc4" / "cpu"), "gtile")))
    assert f"--time={limit}" in job and "--job-name=hw-twomodes-snc4-gtile" in job
    assert "HW_BENCH_TWO_MODES_BLOCK=gtile" in job and re.search(r"/stage/snc4-twomodes_gtile-\d{8}T\d{6}Z", job)


#: sha256 of the dry run of the campaign's blocks (smoke ... q9, both nodes, and their summary) as committed before
#: the gap blocks: the gap blocks append to docs/two_modes_dry_run.txt and never change a launch of those blocks.
CAMPAIGN_DRY_RUN_SHA256 = "451b716ca9d9c6c8144b3bc8eafc2a75e960f3edb05740aed42136954dd7acb4"
GAP_DRY_RUN_HEADER = "################ snc4 node, SNC4 gap blocks\n"


def test_the_campaign_blocks_dry_run_is_unchanged_by_the_gap_blocks():
    import hashlib

    text = (ROOT / "docs" / "two_modes_dry_run.txt").read_text()
    campaign, gap = text.split("\n" + GAP_DRY_RUN_HEADER)
    assert hashlib.sha256(campaign.encode()).hexdigest() == CAMPAIGN_DRY_RUN_SHA256
    for mode in MODES:
        for block in two_modes.GAP_BLOCKS:
            assert f"== block {block}, mode {mode} " in gap and f"\n{block} ({mode}): " in gap
    assert "== block smoke" not in gap


def _python39():
    for candidate in ("python3.9", "/usr/bin/python3"):
        path = shutil.which(candidate)
        if path:
            done = subprocess.run([path, "-c", "import sys; print(sys.version_info[:2] == (3, 9))"],
                                  capture_output=True, text=True)
            if done.stdout.strip() == "True":
                return path
    return None


@pytest.mark.skipif(_python39() is None, reason="no Python 3.9 interpreter here")
def test_the_node_side_runs_under_python_3_9(tmp_path):
    """The cluster runs Python 3.9: the whole dry run and a synthetic gap block under a real 3.9 interpreter."""

    py = _python39()
    done = subprocess.run([BASH, str(ROOT / "scripts" / "two_modes_dry_run.sh")], capture_output=True, text=True,
                          env=dict(os.environ, TWO_MODES_PYTHON=py))
    assert done.returncode == 0, done.stderr
    assert done.stdout == (ROOT / "docs" / "two_modes_dry_run.txt").read_text()
    for block in ("gsmoke", "gplace"):
        made = subprocess.run([py, str(DRIVER), "--synthetic", str(tmp_path), "--fixture", "snc4", "--block", block],
                              capture_output=True, text=True, cwd=ROOT)
        assert made.returncode == 0, made.stderr


def test_committed_dry_run_is_current():
    done = subprocess.run([BASH, str(ROOT / "scripts" / "two_modes_dry_run.sh")], capture_output=True, text=True,
                          env=dict(os.environ, TWO_MODES_PYTHON=sys.executable))
    assert done.returncode == 0, done.stderr
    assert done.stdout == (ROOT / "docs" / "two_modes_dry_run.txt").read_text(), (
        "regenerate with scripts/two_modes_dry_run.sh > docs/two_modes_dry_run.txt")


# --------------------------------------------------------------------------- the block loop, without a node
@pytest.fixture()
def block_env(monkeypatch, tmp_path, both):
    """run_block with the SNC4 fixture as the node, no privileged tools, and a fake group runner."""

    driver = load_driver()
    topo = both["snc4"]
    calls = []
    behaviour = {"reject": lambda name: False, "after": lambda out, name: None}

    def fake_run_group(case, launch, out_dir, binary, seconds, counters_session=None, *, turbostat_session=None,
                       repetitions=6, record_fields=None):
        assert counters_session is None and turbostat_session is None  # perf and turbostat missing here
        record = driver.synthetic_record(topo, case, launch, record_fields["order_index"], record_fields)
        record["synthetic"] = False
        if behaviour["reject"](case["name"]):
            record.pop("summary")
            record["rejected"] = "member s0d0: 1 of 10 anonymous pages outside nodes [8]"
        driver.write(out_dir / "records" / f"{case['name']}_r{launch}.json", record)
        calls.append(f"{case['name']}_r{launch}")
        behaviour["after"](out_dir, case["name"])
        return record

    monkeypatch.setattr(driver, "discover", lambda: topo)
    monkeypatch.setattr(os, "sched_getaffinity", lambda pid: set(range(112)), raising=False)
    monkeypatch.setattr(driver, "probe_tools", lambda: {t: dict(usable=False) for t in driver.TOOLS})
    monkeypatch.setattr(driver, "foreign_jobs", lambda host, own: [])
    monkeypatch.setattr(driver.groups, "run_group", fake_run_group)
    monkeypatch.setattr(driver.signal, "signal", lambda *a: None)
    monkeypatch.setenv("SLURM_JOB_ID", "77")

    def run(block, mode="snc4"):
        out = tmp_path / f"{mode}-twomodes_{block}-20261214T000000Z"
        binary = out / "build" / "hardware"
        binary.parent.mkdir(parents=True, exist_ok=True)
        binary.touch()
        args = driver.argparse.Namespace(output=out, binary=binary, block=block, expect_mode=mode)
        return driver.run_block(args), out

    return driver, run, calls, behaviour


def test_block_runs_every_launch_and_records_the_gaps(block_env):
    driver, run, calls, _ = block_env
    code, out = run("q4")
    meta = json.loads((out / "campaign.json").read_text())
    assert code == 0 and calls == meta["expected_records"] and len(calls) == 3 * 7  # 8 cases - 2 same_as + anchor
    assert {"perf", "turbostat", "ipmitool", "uncore_freq_sysfs"} <= set(meta["tools_missing"])
    record = json.loads((out / "records" / f"{calls[0]}.json").read_text())
    assert record["block"] == "q4" and record["order_index"] == 0 and record["mode"]["numa_mode"] == "snc4"
    assert record["tools_missing"] == meta["tools_missing"] and record["role_map"]["s0d2"]["local_hbm"] == [10]
    assert set(meta["source_sha256"]) >= {"benchmarks/hardware.cpp", "src/hwbench/two_modes.py"}
    assert meta["binary"] == "build/hardware" and str(out.parent) not in (out / "campaign.json").read_text()
    assert run("q4")[0] == 2  # a campaign directory is never reused


def test_block_refuses_the_wrong_mode(block_env):
    _, run, calls, _ = block_env
    code, out = run("q4", mode="quadrant")
    assert code == 2 and not calls and not (out / "campaign.json").exists()


def test_third_rejection_stops_a_block_and_the_first_stops_smoke(block_env):
    _, run, calls, behaviour = block_env
    behaviour["reject"] = lambda name: True
    code, out = run("q4")
    assert code == 1 and len(calls) == 3 and "3 failed or rejected" in (out / "STOPPED").read_text()
    calls.clear()
    code, out = run("smoke")
    assert code == 1 and len(calls) == 1 and (out / "STOPPED").exists()


def test_the_first_rejection_stops_the_gap_smoke_block(block_env):
    _, run, calls, behaviour = block_env
    behaviour["reject"] = lambda name: True
    code, out = run("gsmoke")
    meta = json.loads((out / "campaign.json").read_text())
    assert code == 1 and len(calls) == 1 and (out / "STOPPED").exists()
    assert meta["stop_rules"]["max_failed_launches"] == 1 and meta["launches"] == 1
    calls.clear()
    behaviour["reject"] = lambda name: False
    code, out = run("gplace")
    meta = json.loads((out / "campaign.json").read_text())
    assert code == 0 and len(calls) == 36 and meta["stop_rules"]["max_failed_launches"] == 3


def test_thermal_abort_file_stops_the_block(block_env):
    _, run, calls, behaviour = block_env
    behaviour["after"] = lambda out, name: (out / "ABORT_THERMAL").write_text("package at 77 C\n")
    code, out = run("q6")
    assert code == 3 and len(calls) == 1 and not (out / "STOPPED").exists()


def test_foreign_job_stops_the_block(block_env, monkeypatch):
    driver, run, calls, _ = block_env
    monkeypatch.setattr(driver, "foreign_jobs", lambda host, own: ["78 someone RUNNING"])
    code, out = run("q4")
    assert code == 1 and not calls and "foreign Slurm job" in (out / "STOPPED").read_text()


def test_ssh_block_records_its_launch_method_and_stops_when_the_drain_is_lifted(block_env, monkeypatch):
    driver, run, calls, behaviour = block_env
    monkeypatch.delenv("SLURM_JOB_ID")
    monkeypatch.setattr(driver, "drained", lambda host: len(calls) < 2)
    code, out = run("gfill")
    meta = json.loads((out / "campaign.json").read_text())
    assert code == 1 and len(calls) == 2 and "no longer drained" in (out / "STOPPED").read_text()
    assert (meta["launch_method"], meta["slurm_job_id"]) == ("ssh_drained", None) and "drained" in meta["stop_rules"]


# --- fetch: cluster paths and the login alias never reach the repo -------------------------------------

FETCH_ENV = {
    "HW_BENCH_REMOTE_ROOT": "/fake/home/u/stage/",
    "HW_BENCH_RESULTS_ROOT": "/fake/scratch/u/results",
    "HW_BENCH_REMOTE_HOME": "/fake/home/u",
    "HW_BENCH_LOGIN_ALIAS": "gatehost",
}


def sanitize(directory, **extra):
    env = {**os.environ, **FETCH_ENV, "HW_BENCH_PYTHON": sys.executable, **extra}
    return subprocess.run(["/bin/bash", str(ROOT / "scripts/fetch_two_modes.sh"), "--sanitize", str(directory)],
                          capture_output=True, text=True, env=env)


def fake_campaign(tmp_path):
    camp = tmp_path / "snc4-twomodes_smoke-20261214T090000Z"
    (camp / "system").mkdir(parents=True)
    (camp / "run.log").write_text(
        "stage /fake/home/u/stage/scripts/x.sh\n"
        "output /fake/scratch/u/results/snc4-twomodes_smoke-20261214T090000Z/run.log\n"
        "venv /fake/home/u/.venv/bin/python\n"
        "node gatehost-hbm13 is alone\n")
    (camp / "slurm-1.out").write_text("cd /fake/home/u/stage && ./x\n")
    blob = b"\x1f\x8b\x08\x00\x00" + b"/fake/home/u/stage" + b"\x00" * 8
    (camp / "system" / "perf.csv.gz").write_bytes(blob)
    return camp, blob


def test_fetch_replaces_cluster_paths_with_placeholders(tmp_path):
    camp, blob = fake_campaign(tmp_path)
    done = sanitize(camp)
    assert done.returncode == 0, done.stderr
    log = (camp / "run.log").read_text()
    assert "stage <stage-root>/scripts/x.sh" in log
    assert "output <results-root>/snc4-twomodes_smoke" in log
    assert "venv <remote-home>/.venv/bin/python" in log  # the home, after the longer stage prefix
    assert "gatehost-hbm13" in log  # a compute node's name is not the login alias
    assert (camp / "slurm-1.out").read_text() == "cd <stage-root> && ./x\n"
    assert (camp / "system" / "perf.csv.gz").read_bytes() == blob  # binary telemetry untouched
    assert "/fake/" not in "".join(p.read_text() for p in camp.rglob("*") if p.is_file() and p.suffix != ".gz")
    assert sanitize(camp).returncode == 0  # idempotent


def test_a_tuned_profile_named_like_the_alias_becomes_a_placeholder(tmp_path):
    camp, _ = fake_campaign(tmp_path)
    state = camp / "system" / "node_state_start" / "node_state.txt"
    state.parent.mkdir()
    state.write_text("/etc/tuned/active_profile: gatehost\nCurrent active profile: gatehost\nother: throughput\n")
    assert sanitize(camp).returncode == 0
    assert state.read_text() == ("/etc/tuned/active_profile: <site-profile>\nCurrent active profile: <site-profile>\n"
                                 "other: throughput\n")
    state.write_text("profile of gatehost\n")  # anywhere else the alias still fails the fetch
    assert sanitize(camp).returncode == 1


@pytest.mark.parametrize("line", ["ssh gatehost true\n", "host=gatehost\n", "via gatehost.\n"])
def test_fetch_fails_while_the_login_alias_remains(tmp_path, line):
    camp, _ = fake_campaign(tmp_path)
    (camp / "system" / "site.txt").write_text(line)
    done = sanitize(camp)
    assert done.returncode == 1 and "site.txt" in done.stderr



def test_launch_estimates_match_the_measured_smoke_launches(both):
    """The wall-time model against the first measured launches (snc4-twomodes_smoke-20261213T165447Z).

    End of the last window to end of the last window on the node's CLOCK_MONOTONIC: every 14-core or
    56-core stream launch took 15.6 s; the chase and the launch after it took 18.1 and 18.4 s (the
    chase's ring set-up and its collection, about 5.3 s together). The smoke gate holds the estimate
    within 25% of each.
    """

    cases = {c["name"]: c for c in two_modes.block_cases(both["snc4"], "smoke")}
    for name in ("anchor_smoke_read_hbm_k14_d4_random", "smoke_read_hbm_k14_d1_random",
                 "smoke_read_hbm_tile_k14_d1_random", "smoke_read_hbm_interleave_k14_d1_random",
                 "smoke_read_hbm_k14_d1_boxes_random"):
        assert abs(two_modes.estimate_seconds(cases[name]) / 15.6 - 1) <= 0.25, name
    chase = two_modes.estimate_seconds(cases["smoke_latency_local_hbm_n00"])
    assert abs(chase / 18.1 - 1) <= 0.25
    stream = two_modes.estimate_seconds(cases["smoke_read_hbm_k14_d1_random"])
    assert 4.0 <= chase - stream <= 6.5
