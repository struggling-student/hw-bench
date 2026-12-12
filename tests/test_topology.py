"""Topology discovery from sysfs alone: the captured SNC4 tree, the reconstructed Quadrant tree, and the
mode check of the CLI."""

import ast
import importlib.util
import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

import pytest

from hwbench import bandwidth_search, claims, topology
from hwbench.topology import _expand_cpu_list, _numa_mode, discover

ROOT = Path(__file__).resolve().parents[1]
FIXTURES = ROOT / "tests/fixtures/topology"
QUADRANT_RECORD = ROOT / "data/raw/nocap/flat-nocap_e6-20261209T121515Z/system/topology.json"


def roots(mode: str) -> tuple[Path, Path]:
    return FIXTURES / mode / "node", FIXTURES / mode / "cpu"


def fixture(mode: str) -> dict:
    return discover(*roots(mode))


def test_expand_cpu_list() -> None:
    assert _expand_cpu_list("0-2,8,10-11") == [0, 1, 2, 8, 10, 11]


@pytest.mark.parametrize("mode", ["snc4", "quadrant"])
def test_numa_mode_is_detected_from_sysfs(mode):
    t = fixture(mode)
    assert (t["memory_mode"], t["numa_mode"]) == ("flat", mode)
    assert (t["socket_count"], t["physical_cores"], t["logical_cpus"], t["threads_per_core"]) == (2, 112, 112, 1)
    assert [s["physical_cores"] for s in t["sockets"]] == [56, 56]
    assert [s["logical_cpus"] for s in t["sockets"]] == [list(range(56)), list(range(56, 112))]
    # A fixture is not the machine running the tests.
    assert t["hostname"] is None and t["cpu_model"] is None and t["architecture"] is None


def test_discovery_needs_no_lscpu(monkeypatch):
    def missing(*args, **kwargs):
        raise FileNotFoundError("lscpu")

    monkeypatch.setattr(topology.subprocess, "run", missing)
    assert fixture("snc4")["numa_mode"] == "snc4"


def test_quadrant_fixture_reproduces_the_recorded_topology():
    """The reconstructed tree gives what discover() wrote on the Quadrant node, so the old keys keep their meaning."""

    t, recorded = fixture("quadrant"), json.loads(QUADRANT_RECORD.read_text())
    assert t["numa_nodes"] == recorded["numa_nodes"]
    assert t["sockets"] == recorded["sockets"]
    for key in ("schema_version", "memory_mode", "socket_count", "physical_cores", "logical_cpus",
                "threads_per_core", "mapping_method"):
        assert t[key] == recorded[key], key


def test_snc4_domains_pair_hbm_8_plus_k_with_ddr_k():
    t = fixture("snc4")
    assert len(t["numa_nodes"]) == 16
    assert [d["id"] for d in t["domains"]] == [f"s{s}d{i}" for s in (0, 1) for i in range(4)]
    for k, d in enumerate(t["domains"]):
        assert (d["cpu_node"], d["ddr_node"], d["hbm_node"]) == (k, k, 8 + k)
        assert d["cpus"] == list(range(14 * k, 14 * k + 14))
        assert (d["socket"], d["index"]) == (k // 4, k % 4)
    s0, s1 = t["sockets"]
    assert (s0["cpu_nodes"], s0["ddr_nodes"], s0["hbm_nodes"]) == ([0, 1, 2, 3], [0, 1, 2, 3], [8, 9, 10, 11])
    assert (s1["cpu_nodes"], s1["ddr_nodes"], s1["hbm_nodes"]) == ([4, 5, 6, 7], [4, 5, 6, 7], [12, 13, 14, 15])
    tiers = {n["node"]: (n["memory_tier"], n["memory_gib"]) for n in t["numa_nodes"]}
    assert all(tiers[n] == ("hbm", 16.0) for n in range(8, 16))
    assert all(tiers[n][0] == "ddr" for n in range(8))
    assert {n["node"]: n.get("local_cpu_node") for n in t["numa_nodes"] if n["memory_tier"] == "hbm"} == {
        8 + k: k for k in range(8)}


def test_snc4_slit_is_recorded():
    slit = fixture("snc4")["slit"]
    assert len(slit) == 16 and all(len(row) == 16 for row in slit)
    assert slit[0][:8] == [10, 12, 12, 12, 21, 21, 21, 21]
    assert slit[0][8:] == [13, 14, 14, 14, 23, 23, 23, 23]
    assert slit[15] == [23, 23, 23, 23, 14, 14, 14, 13, 23, 23, 23, 23, 14, 14, 14, 10]


def test_quadrant_has_one_domain_per_socket_with_hbm_2_and_3():
    t = fixture("quadrant")
    assert [(d["id"], d["cpu_node"], d["ddr_node"], d["hbm_node"]) for d in t["domains"]] == [
        ("s0d0", 0, 0, 2), ("s1d0", 1, 1, 3)]
    assert [d["cpus"] for d in t["domains"]] == [list(range(56)), list(range(56, 112))]
    assert t["slit"] == [[10, 21, 13, 23], [21, 10, 23, 13], [13, 23, 10, 23], [23, 13, 23, 10]]
    assert set(t["role_map"]) == {"s0d0", "s1d0"}


def copy_fixture(mode: str, tmp_path: Path) -> tuple[Path, Path]:
    shutil.copytree(FIXTURES / mode, tmp_path / mode)
    return tmp_path / mode / "node", tmp_path / mode / "cpu"


def test_equidistant_hbm_nodes_are_an_error(tmp_path):
    node, cpu = copy_fixture("quadrant", tmp_path)
    (node / "node0/distance").write_text("10 21 13 13\n")
    with pytest.raises(ValueError, match=r"CPU node 0: HBM nodes \[2, 3\] tie"):
        discover(node, cpu)


def test_cache_mode_has_no_hbm_roles(tmp_path):
    node, cpu = copy_fixture("quadrant", tmp_path)
    for n in (2, 3):
        shutil.rmtree(node / f"node{n}")
    for n, row in ((0, "10 21"), (1, "21 10")):
        (node / f"node{n}/distance").write_text(row + "\n")
    t = discover(node, cpu)
    assert (t["memory_mode"], t["numa_mode"]) == ("cache", "cache")
    assert [d["hbm_node"] for d in t["domains"]] == [None, None]
    assert t["role_map"]["s0d0"]["local_ddr"] == [0] and t["role_map"]["s0d0"]["local_hbm"] is None


def test_numa_mode_of_uneven_sockets_is_unknown():
    assert _numa_mode("flat", [{"cpu_nodes": [0]}, {"cpu_nodes": [1, 2]}]) == "unknown"
    assert _numa_mode("flat", [{"cpu_nodes": [0, 1]}, {"cpu_nodes": [2, 3]}]) == "unknown"


def test_missing_cpu_topology_is_an_error_for_a_fixture(tmp_path):
    with pytest.raises(ValueError, match="physical_package_id"):
        discover(roots("quadrant")[0], tmp_path)


# ---------------------------------------------------------------- CLI
def cli(mode: str, *extra: str) -> list[str]:
    node, cpu = roots(mode)
    return ["--root", str(node), "--cpu-root", str(cpu), *extra]


@pytest.mark.parametrize("mode", ["snc4", "quadrant"])
def test_cli_writes_the_topology_when_the_mode_matches(mode, tmp_path):
    out = tmp_path / "t" / "topology.json"
    assert topology.main(cli(mode, "--expect-mode", "flat", "--expect-numa-mode", mode, "--output", str(out))) == 0
    written = json.loads(out.read_text())
    assert written["numa_mode"] == mode and written["role_map"] == fixture(mode)["role_map"]


@pytest.mark.parametrize("mode, other", [("snc4", "quadrant"), ("quadrant", "snc4")])
def test_cli_mode_mismatch_exits_2_with_one_line(mode, other, tmp_path, capsys):
    out = tmp_path / "topology.json"
    assert topology.main(cli(mode, "--expect-mode", "flat", "--expect-numa-mode", other, "--output", str(out))) == 2
    err = capsys.readouterr().err
    assert err.count("\n") == 1 and f"expected flat/{other}" in err and f"numa mode {mode}" in err
    assert not out.exists()


def test_cli_mismatch_exit_code_from_the_shell(tmp_path):
    args = cli("snc4", "--expect-mode", "flat", "--expect-numa-mode", "quadrant", "--output", str(tmp_path / "t.json"))
    completed = subprocess.run(
        [sys.executable, "-m", "hwbench.topology", *args],
        capture_output=True, text=True, cwd=ROOT, env={**os.environ, "PYTHONPATH": str(ROOT / "src")},
    )
    assert completed.returncode == 2
    message = completed.stderr.strip()
    assert message.startswith("mode mismatch") and "\n" not in message


def test_cli_keeps_the_old_expect_mode_check(tmp_path):
    with pytest.raises(SystemExit, match="expected cache mode, detected flat"):
        topology.main(cli("quadrant", "--expect-mode", "cache", "--output", str(tmp_path / "t.json")))
    assert topology.main(cli("quadrant", "--expect-mode", "flat", "--output", str(tmp_path / "t.json"))) == 0


# ---------------------------------------------------------------- callers of discover()
def nocap_check():
    spec = importlib.util.spec_from_file_location("nocap_check", ROOT / "scripts/nocap_check.py")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def test_nocap_check_accepts_quadrant_and_refuses_snc4():
    check = nocap_check().check_topology
    out = check(fixture("quadrant"))
    assert (out["S0_DDR"], out["S0_HBM"], out["S1_DDR"], out["S1_HBM"]) == (0, 2, 1, 3)
    with pytest.raises(ValueError, match="16 NUMA nodes, not 4"):
        check(fixture("snc4"))


def test_bandwidth_search_is_quadrant_only():
    members = bandwidth_search.placements(fixture("quadrant"), [0], 28)
    assert [(m["tier"], m["nodes"]) for m in members] == [("hbm", [2]), ("ddr", [0])]
    with pytest.raises(ValueError, match="one NUMA node per socket/tier"):
        bandwidth_search.placements(fixture("snc4"), [0], 28)


def test_hmat_claims_skip_snc4_records(tmp_path):
    flat = tmp_path / "data/raw/flat"
    for name, mode in (("a-snc4", "snc4"), ("b-quadrant", "quadrant")):
        system = flat / name / "system"
        system.mkdir(parents=True)
        t = fixture(mode)
        (system / "topology.json").write_text(json.dumps(t))
        access = {str(n["node"]): {"read_latency": 100 + n["node"], "read_bandwidth": 1000 * (1 + n["node"])}
                  for n in t["numa_nodes"]}
        (system / "platform.json").write_text(json.dumps({"hmat_access": access}))
    assert claims.hmat_latency_ns(tmp_path) == {"ddr": 100.0, "hbm": 102.0}
    assert claims.hmat_gbs(tmp_path) == {"ddr": 1.0, "hbm": 3.0}


# ---------------------------------------------------------------- no node literals
@pytest.mark.parametrize("module", ["roles.py", "topology.py"])
def test_no_hard_coded_node_numbers(module):
    """Integer literals other than 0 and 1 live only in named module constants (core counts, units, exit
    codes) or keyword arguments such as ``indent=2``: node numbers always come from the topology."""

    source = (ROOT / "src/hwbench" / module).read_text()
    tree = ast.parse(source)
    allowed: set[int] = set()
    for node in tree.body:
        if isinstance(node, ast.Assign) and all(isinstance(t, ast.Name) and t.id.isupper() for t in node.targets):
            allowed.update(id(c) for c in ast.walk(node.value))
    for node in ast.walk(tree):
        if isinstance(node, ast.keyword):
            allowed.update(id(c) for c in ast.walk(node.value))
    literals = [
        (c.lineno, c.value) for c in ast.walk(tree)
        if isinstance(c, ast.Constant) and type(c.value) is int and c.value not in (0, 1) and id(c) not in allowed
    ]
    assert literals == []
