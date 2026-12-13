"""Roles resolved from the discovered topology on the SNC4 and Quadrant fixtures: memory nodes, core sets,
the role table every record carries, and the mode check."""

import copy
from pathlib import Path

import pytest

from hwbench import roles
from hwbench.roles import (
    ModeMismatch,
    check_mode,
    cores,
    memory_nodes,
    role_table,
    virtual_domains,
)
from hwbench.topology import discover

FIXTURES = Path(__file__).resolve().parent / "fixtures/topology"


@pytest.fixture(scope="module")
def snc4() -> dict:
    return discover(FIXTURES / "snc4/node", FIXTURES / "snc4/cpu")


@pytest.fixture(scope="module")
def quadrant() -> dict:
    return discover(FIXTURES / "quadrant/node", FIXTURES / "quadrant/cpu")


def span(lo: int, hi: int) -> list[int]:
    return list(range(lo, hi + 1))


# ---------------------------------------------------------------- memory roles
def snc4_expected(k: int) -> dict:
    """Roles of SNC4 domain k (0-7): DDR k, HBM 8+k, tile = next domain of the socket, tile<n> = the domain n
    further on the same socket, remote = same index, local_both = the domain's DDR and HBM nodes."""

    socket, index = divmod(k, 4)
    tile = [socket * 4 + (index + n) % 4 for n in (0, 1, 2, 3)]
    remote = (1 - socket) * 4 + index
    return {
        "cpus": span(14 * k, 14 * k + 13),
        "local_hbm": [8 + k], "local_ddr": [k],
        "tile_hbm": [8 + tile[1]], "tile_ddr": [tile[1]],
        "remote_hbm": [8 + remote], "remote_ddr": [remote],
        "socket_hbm": span(8 + 4 * socket, 11 + 4 * socket), "socket_ddr": span(4 * socket, 3 + 4 * socket),
        **{f"tile{n}_hbm": [8 + tile[n]] for n in (1, 2, 3)},
        **{f"tile{n}_ddr": [tile[n]] for n in (1, 2, 3)},
        "local_both": [k, 8 + k],
    }


def test_snc4_role_table(snc4):
    assert role_table(snc4) == {f"s{k // 4}d{k % 4}": snc4_expected(k) for k in range(8)}
    assert snc4["role_map"] == role_table(snc4)


def test_role_table_keeps_the_original_roles_first(snc4, quadrant):
    """Records carry the role map: the roles added for the gap blocks come after the original eight."""

    original = ["local_hbm", "local_ddr", "tile_hbm", "tile_ddr", "remote_hbm", "remote_ddr", "socket_hbm", "socket_ddr"]
    assert list(roles.ROLES[:8]) == original
    assert list(roles.ROLES[8:]) == ["tile1_hbm", "tile2_hbm", "tile3_hbm", "tile1_ddr", "tile2_ddr", "tile3_ddr",
                                     "local_both"]
    for topo in (snc4, quadrant):
        for row in role_table(topo).values():
            assert list(row) == ["cpus", *roles.ROLES]


NO_TILES = {f"tile{n}_{tier}": None for tier in ("hbm", "ddr") for n in (1, 2, 3)}


def test_quadrant_role_table(quadrant):
    assert role_table(quadrant) == {
        "s0d0": {"cpus": span(0, 55), "local_hbm": [2], "local_ddr": [0], "tile_hbm": None, "tile_ddr": None,
                 "remote_hbm": [3], "remote_ddr": [1], "socket_hbm": [2], "socket_ddr": [0], **NO_TILES,
                 "local_both": [0, 2]},
        "s1d0": {"cpus": span(56, 111), "local_hbm": [3], "local_ddr": [1], "tile_hbm": None, "tile_ddr": None,
                 "remote_hbm": [2], "remote_ddr": [0], "socket_hbm": [3], "socket_ddr": [1], **NO_TILES,
                 "local_both": [1, 3]},
    }
    assert quadrant["role_map"] == role_table(quadrant)


def test_local_hbm_of_snc4_domain_s0d2_is_node_10_not_2(snc4, quadrant):
    """The bug node literals cause: node 2 is HBM under Quadrant but socket-0 DDR domain 2 under SNC4."""

    assert memory_nodes(snc4, "s0d2", "local_hbm") == [10]
    assert memory_nodes(snc4, "s0d2", "local_ddr") == [2]
    assert memory_nodes(quadrant, "s0d0", "local_hbm") == [2]


@pytest.mark.parametrize("role", roles.ROLES)
def test_every_role_resolves_on_both_fixtures(snc4, quadrant, role):
    for d in snc4["domains"]:
        assert memory_nodes(snc4, d["id"], role) == snc4_expected(d["cpu_node"])[role]
    for d in quadrant["domains"]:
        if role.startswith("tile"):
            with pytest.raises(ValueError, match="needs SNC4 domains; numa_mode is quadrant"):
                memory_nodes(quadrant, d["id"], role)
        else:
            assert memory_nodes(quadrant, d["id"], role) == role_table(quadrant)[d["id"]][role]


def test_tile_wraps_around_the_socket(snc4):
    assert memory_nodes(snc4, "s0d3", "tile_hbm") == [8]
    assert memory_nodes(snc4, "s1d3", "tile_ddr") == [4]


def test_tile_offsets_stay_on_the_socket(snc4):
    """tile<n>: the domain with index (index + n) mod 4 of the same socket; tile_* is tile1_*."""

    assert [memory_nodes(snc4, "s0d0", f"tile{n}_hbm") for n in (1, 2, 3)] == [[9], [10], [11]]
    assert [memory_nodes(snc4, "s0d2", f"tile{n}_ddr") for n in (1, 2, 3)] == [[3], [0], [1]]
    assert [memory_nodes(snc4, "s1d3", f"tile{n}_hbm") for n in (1, 2, 3)] == [[12], [13], [14]]
    for d in snc4["domains"]:
        for tier in ("hbm", "ddr"):
            assert memory_nodes(snc4, d["id"], f"tile1_{tier}") == memory_nodes(snc4, d["id"], f"tile_{tier}")
            seen = {memory_nodes(snc4, d["id"], f"tile{n}_{tier}")[0] for n in (1, 2, 3)}
            seen.add(memory_nodes(snc4, d["id"], f"local_{tier}")[0])
            assert seen == set(memory_nodes(snc4, d["id"], f"socket_{tier}")), d["id"]


@pytest.mark.parametrize("role", ["tile0_hbm", "tile4_hbm", "tile12_ddr", "tilex_hbm", "local_all", "tile_both"])
def test_malformed_tile_and_both_roles_are_unknown(snc4, role):
    with pytest.raises(ValueError, match="unknown role"):
        memory_nodes(snc4, "s0d0", role)


def test_local_both_is_the_domains_ddr_and_hbm(snc4, quadrant):
    assert memory_nodes(snc4, "s0d0", "local_both") == [0, 8]
    assert memory_nodes(snc4, "s1d2", "local_both") == [6, 14]
    assert memory_nodes(quadrant, "s0v3", "local_both") == [0, 2]
    flat_cache = copy.deepcopy(snc4)
    for d in flat_cache["domains"]:
        d["hbm_node"] = None
    with pytest.raises(ValueError, match="no HBM node for local_both"):
        memory_nodes(flat_cache, "s0d0", "local_both")


def test_unknown_role_and_domain_are_errors(snc4, quadrant):
    with pytest.raises(ValueError, match="unknown role 'near_hbm'"):
        memory_nodes(snc4, "s0d0", "near_hbm")
    with pytest.raises(ValueError, match="no domain 's0d1' under quadrant"):
        memory_nodes(quadrant, "s0d1", "local_hbm")


def test_quadrant_virtual_domains_use_the_socket_memory(quadrant):
    assert memory_nodes(quadrant, "s0v2", "local_hbm") == [2]
    assert memory_nodes(quadrant, "s1v3", "remote_ddr") == [0]
    with pytest.raises(ValueError, match="needs SNC4"):
        memory_nodes(quadrant, "s0v2", "tile_hbm")


def test_role_nodes_joins_roles_in_the_listed_order(snc4, quadrant):
    """A member's nodes may name several roles joined by '+': listed order, no repeats (preferred node first)."""

    assert roles.role_nodes(snc4, "s0d0", "local_hbm+socket_hbm+local_ddr") == [8, 9, 10, 11, 0]
    assert roles.role_nodes(snc4, "s0d2", "local_hbm+tile1_hbm") == [10, 11]
    assert roles.role_nodes(snc4, "s1d1", "tile1_hbm+local_hbm") == [14, 13]
    for d in snc4["domains"]:
        for role in roles.ROLES:
            assert roles.role_nodes(snc4, d["id"], role) == memory_nodes(snc4, d["id"], role)
    assert roles.role_nodes(quadrant, "s0v1", "local_hbm+local_ddr") == [2, 0]
    with pytest.raises(ValueError, match="needs SNC4"):
        roles.role_nodes(quadrant, "s0v1", "local_hbm+tile1_hbm")
    for bad in ("local_hbm+", "+local_hbm", "local_hbm++local_ddr", "local_hbm+near_ddr"):
        with pytest.raises(ValueError, match="unknown role"):
            roles.role_nodes(snc4, "s0d0", bad)


# ---------------------------------------------------------------- virtual domains
def test_virtual_domains_are_the_snc4_domains_of_the_same_hardware(snc4, quadrant):
    for socket in (0, 1):
        blocks = virtual_domains(quadrant, socket)
        assert [v["id"] for v in blocks] == [f"s{socket}v{i}" for i in range(4)]
        assert [v["cpus"] for v in blocks] == [d["cpus"] for d in snc4["domains"] if d["socket"] == socket]
        assert {(v["ddr_node"], v["hbm_node"]) for v in blocks} == {(socket, 2 + socket)}
    assert virtual_domains(quadrant, "s1") == virtual_domains(quadrant, 1)


def test_virtual_domains_are_quadrant_only(snc4):
    with pytest.raises(ValueError, match="Quadrant only; numa_mode is snc4"):
        virtual_domains(snc4, 0)


# ---------------------------------------------------------------- cores
@pytest.mark.parametrize("mode", ["snc4", "quadrant"])
def test_spread_16_on_socket_0(mode, snc4, quadrant):
    topo = snc4 if mode == "snc4" else quadrant
    assert cores(topo, "s0", 16, "spread") == span(0, 3) + span(14, 17) + span(28, 31) + span(42, 45)
    assert cores(topo, "s1", 8, "spread") == [56, 57, 70, 71, 84, 85, 98, 99]
    assert cores(topo, "s0", 56, "spread") == span(0, 55)


def test_packed(snc4, quadrant):
    assert cores(snc4, "s0d1", 4, "packed") == span(14, 17)
    assert cores(snc4, "s1d3", 14) == span(98, 111)
    assert cores(snc4, "s1", 20, "packed") == span(56, 75)
    assert cores(quadrant, "s0d0", 4, "packed") == span(0, 3)
    assert cores(quadrant, "s1", 56, "packed") == span(56, 111)
    assert cores(quadrant, "s0v1", 4, "packed") == span(14, 17)


def test_spread_on_the_one_quadrant_domain_is_the_socket_spread(quadrant):
    assert cores(quadrant, "s0d0", 8, "spread") == cores(quadrant, "s0", 8, "spread")


@pytest.mark.parametrize("scope, k, layout, message", [
    ("s0", 6, "spread", "divisible by 4"),
    ("s0", 57, "packed", "57 cores requested, s0 has 56"),
    ("s0", 60, "spread", "60 cores requested"),
    ("s0d1", 15, "packed", "15 cores requested, s0d1 has 14"),
    ("s0d1", 4, "spread", "one SNC4 domain, use packed"),
    ("s0", 0, "packed", "positive integer"),
    ("s0", 4, "striped", "unknown layout"),
    ("s2", 4, "packed", "no socket 2"),
    ("socket0", 4, "packed", "is not 's<N>'"),
    ("s0v1", 4, "packed", "Quadrant only"),
])
def test_impossible_core_requests_on_snc4(snc4, scope, k, layout, message):
    with pytest.raises(ValueError, match=message):
        cores(snc4, scope, k, layout)


def test_impossible_core_requests_on_quadrant(quadrant):
    with pytest.raises(ValueError, match="one block, use packed"):
        cores(quadrant, "s0v1", 4, "spread")
    with pytest.raises(ValueError, match="15 cores requested, s0v1 has 14"):
        cores(quadrant, "s0v1", 15)
    with pytest.raises(ValueError, match="no domain 's0d2'"):
        cores(quadrant, "s0d2", 4)


# ---------------------------------------------------------------- mode check
def test_check_mode_passes_on_the_matching_node(snc4, quadrant):
    check_mode(snc4, "snc4")
    check_mode(quadrant, "quadrant")


@pytest.mark.parametrize("change, found", [
    (lambda t: None, "numa mode {other}"),
    (lambda t: t.update(memory_mode="cache", numa_mode="cache"), "memory mode cache"),
    (lambda t: t.update(threads_per_core=2), "2 threads per core"),
    (lambda t: t["sockets"][1].update(physical_cores=48), "physical cores per socket [56, 48]"),
])
@pytest.mark.parametrize("mode", ["snc4", "quadrant"])
def test_check_mode_refuses(snc4, quadrant, mode, change, found):
    topo = copy.deepcopy(snc4 if mode == "snc4" else quadrant)
    change(topo)
    other = "quadrant" if mode == "snc4" else "snc4"
    expected = other if found.startswith("numa") else mode
    with pytest.raises(ModeMismatch) as raised:
        check_mode(topo, expected)
    message = str(raised.value)
    assert isinstance(raised.value, SystemExit) and "\n" not in message
    assert message.startswith("mode mismatch on this node: expected flat/" + expected)
    assert found.format(other=mode) in message


def test_check_mode_rejects_an_unknown_expectation(snc4):
    with pytest.raises(ValueError, match="one of quadrant, snc4"):
        check_mode(snc4, "snc2")


def test_roles_do_not_mutate_the_topology(snc4, quadrant):
    for topo in (snc4, quadrant):
        before = copy.deepcopy(topo)
        role_table(topo)
        cores(topo, "s0", 16, "spread")
        check_mode(topo, topo["numa_mode"])
        assert topo == before
