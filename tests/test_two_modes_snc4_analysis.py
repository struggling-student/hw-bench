"""SNC4-only analysis against the Quadrant reference: confounds and verdicts, the comparison table, page
residency, audit and drift, the gap-question tables, the prediction table (P1a-P8, G1-G15), the figures and the
palette of notebook 08. Synthetic inputs throughout."""

import importlib.util
import json
import math
import re
import subprocess
import sys
from pathlib import Path

import pytest

pd = pytest.importorskip("pandas")

from hwbench import two_modes_analysis as tm  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]
PALETTE = {"hbm": "#822433", "ddr": "#2F6F9F", "hybrid": "#C89B14", "quadrant": "#7F7F7F", "range": "#D9D9D9"}

DOMAIN = dict(kind="read", mem_role="local_hbm", total_cores=14, domains_active=1, domain_set="s0.0",
              pattern="random", policy="membind", thp="default", sockets="0", tier="hbm")
SOCKET = dict(kind="read", mem_role="local_hbm", total_cores=56, domains_active=4, domain_set="s0.0,s0.1,s0.2,s0.3",
              pattern="random", policy="membind", thp="default", sockets="0", tier="hbm")


def row(name, question="Q3", mode="snc4", gbs=100.0, launches=3, **kw):
    base = {c: None for c in ["mode", "name", *tm.DESCRIPTORS, "same_as", "campaigns", "launches", "rankable",
                              "synthetic", "gbs", "low", "high", "latency_ns", "latency_low", "latency_high",
                              "gbs_per_core", "per_domain_gbs", "domain_gbs", "socket_gbs", "member_gbs",
                              *tm.TELEMETRY, *tm.PAGE_COLUMNS, "labels"]}
    base.update(mode=mode, name=name, question=question, launches=launches, rankable=launches >= 3, result="gbs",
                gbs=gbs, low=gbs * 0.99 if gbs else None, high=gbs * 1.01 if gbs else None, block="b")
    base.update(kw)
    return base


def frame(*rows):
    return pd.DataFrame(list(rows))


def reference(**rows):
    out = []
    for name, values in rows.items():
        out.append(dict(dict(snc4_case=name, quadrant_value=None, quadrant_min=None, quadrant_max=None,
                             match_quality="close", quadrant_campaign="flat-x", date="2026-11-01",
                             launch_method="slurm_exclusive", protocol_differences="", cross_campaign_spread_pct=None,
                             quadrant_pcu_power_clip_pct=None, quadrant_uncore_ghz=None, quadrant_package_w=None,
                             n_launches=3, kind="read", tier="hbm", total_cores=14, needed_quadrant_run=""), **values))
    return pd.DataFrame(out)


# --------------------------------------------------------------------------- confounds and verdicts
def test_confound_bounds_follow_node_state_launch_pattern_and_layout():
    nov = dict(date="2026-11-01", launch_method="slurm_exclusive", protocol_differences="", kind="read", tier="hbm")
    texts, bound = tm.reference_confounds(nov, dict(pcu_clip=1.0, total_cores=56, kind="read"))
    assert bound == 0.0 and any("hbm14" in t for t in texts)  # the chip is always listed, never quantified
    dec = dict(nov, date="2026-12-09")
    assert tm.reference_confounds(dec, dict(pcu_clip=1.0))[1] == tm.CONFOUND_BOUNDS["december_state_clipped"]
    assert tm.reference_confounds(dec, dict(pcu_clip=0.0, total_cores=14))[1] == \
        tm.CONFOUND_BOUNDS["december_state_unclipped"]
    ssh = dict(nov, date="2026-10-11", launch_method="ssh")
    assert tm.reference_confounds(ssh, dict(pcu_clip=0.9))[1] == tm.CONFOUND_BOUNDS["ssh_clipped"]
    assert tm.reference_confounds(ssh, dict(pcu_clip=0.0, total_cores=14))[1] == 0.0
    spread = dict(nov, cross_campaign_spread_pct="9.7", protocol_differences="data pattern: SNC4 random vs x")
    assert tm.reference_confounds(spread, dict(kind="read"))[1] == pytest.approx(0.097)
    pattern = dict(nov, protocol_differences="data pattern: SNC4 random vs x")
    assert tm.reference_confounds(pattern, dict(kind="triad"))[1] == tm.CONFOUND_BOUNDS["pattern_write"]
    cores = dict(nov, protocol_differences="core count: SNC4 7 vs Quadrant 8")
    assert tm.reference_confounds(cores, {})[1] == pytest.approx(1 / 7)
    for text in ("CPU ids/layout: SNC4 0-11;14-25 vs Quadrant 0-23", "KERNEL VARIANT (not the same binary loop)"):
        assert math.isinf(tm.reference_confounds(dict(nov, protocol_differences=text), {})[1])


def test_compare_verdict_applies_threshold_then_confounds():
    assert tm.compare_verdict(1.04, 0.2) == tm.VERDICT_SAME
    assert tm.compare_verdict(1.08, 0.097) == tm.VERDICT_CONFOUNDED
    assert tm.compare_verdict(1.21, 0.097) == "SNC4 higher"
    assert tm.compare_verdict(0.80, 0.0) == "SNC4 lower"
    assert tm.compare_verdict(0.80, math.inf) == tm.VERDICT_CONFOUNDED
    assert tm.compare_verdict(1.30, 0.0, launches=1) == tm.VERDICT_FEW
    assert tm.compare_verdict(float("nan"), 0.0) == tm.VERDICT_NO_REFERENCE


def test_reference_comparison_joins_by_name_and_alias_and_labels_missing():
    cases = frame(
        row("q3_read_hbm_k14_d4_spread_random", gbs=700.0, pcu_clip=1.0, **SOCKET),
        row("q1_read_hbm_k14_d4_random", question="Q1", gbs=700.0, same_as="q3_read_hbm_k14_d4_spread_random", **SOCKET),
        row("q3_read_hbm_k14_d1_spread_random", gbs=220.0, pcu_clip=0.0, **DOMAIN),
        row("q3_read_hbm_k06_d1_spread_random", gbs=110.0, **DOMAIN),
        row("q6_latency_local_hbm_n00", question="Q6", gbs=None, result="latency_ns", latency_ns=127.0,
            latency_low=126.0, latency_high=128.0, mem_role="local_hbm", tier="hbm", neighbours=0),
        row("quad_only", mode="quadrant", gbs=1.0))
    ref = reference(q3_read_hbm_k14_d4_spread_random=dict(quadrant_value=571.0, cross_campaign_spread_pct=9.7,
                                                          quadrant_pcu_power_clip_pct=99.0),
                    q3_read_hbm_k14_d1_spread_random=dict(quadrant_value=225.0),
                    q3_read_hbm_k06_d1_spread_random=dict(match_quality="none", needed_quadrant_run="run 6 cores"),
                    q6_latency_local_hbm_n00=dict(quadrant_value=139.5, date="2026-10-11"))
    comparison = tm.reference_comparison(cases, ref).set_index("name")
    assert "quad_only" not in comparison.index
    # A difference beyond every bounded confound keeps its direction and size, inside the node confound.
    socket = comparison.loc["q3_read_hbm_k14_d4_spread_random", "verdict"]
    assert socket.startswith("SNC4 higher (× 1.226") and socket.endswith(tm.VERDICT_CONFOUNDED)
    assert comparison.loc["q3_read_hbm_k14_d4_spread_random", "node_confound"] == "unbounded"
    alias = comparison.loc["q1_read_hbm_k14_d4_random"]
    assert alias.quadrant_value == 571.0 and alias.same_as == "q3_read_hbm_k14_d4_spread_random"
    assert comparison.loc["q3_read_hbm_k14_d1_spread_random", "verdict"] == tm.VERDICT_SAME
    missing = comparison.loc["q3_read_hbm_k06_d1_spread_random"]
    assert missing.verdict == tm.VERDICT_NO_REFERENCE and missing.confounds == "run 6 cores"
    latency = comparison.loc["q6_latency_local_hbm_n00"]
    assert latency.metric == "latency_ns" and latency.ratio == pytest.approx(127 / 139.5)
    assert latency.verdict == tm.VERDICT_CONFOUNDED
    joined = tm.with_reference(frame(dict(name="q3_read_hbm_k14_d1_spread_random", gbs=220.0)),
                               tm.reference_comparison(cases, ref))
    assert joined.quadrant_ref.iloc[0] == 225.0 and joined.ref_verdict.iloc[0] == tm.VERDICT_SAME
    assert tm.reference_comparison(pd.DataFrame(), ref).empty


def test_decompose_ratio_reproduces_the_measured_ratio():
    snc4 = dict(gbs=691.4, ctrl_gbs=687.1, uncore_ghz=1.738, ctrl_per_ghz=395.0, pcu_clip=1.0)
    quadrant = dict(value=571.19, ctrl_gbs=568.51, uncore_ghz=1.61, pcu_clip=0.99)
    parts = tm.decompose_ratio(snc4, quadrant)
    assert parts["clock_factor"] == pytest.approx(1.738 / 1.61)
    assert parts["per_ghz_factor"] == pytest.approx(395.0 / (568.51 / 1.61))
    assert parts["bytes_factor"] == pytest.approx((691.4 / 687.1) / (571.19 / 568.51))
    assert parts["product"] * (1 + parts["residual"]) == pytest.approx(691.4 / 571.19)
    assert abs(parts["residual"]) < 0.002  # median per-launch per-GHz against the ratio of medians
    # A description: no share of the difference is attributed to the mode or the node.
    assert not {"mode_share", "node_share", "bytes_share", "shares_note"} & parts.keys()
    exact = tm.decompose_ratio({k: v for k, v in snc4.items() if k != "ctrl_per_ghz"}, quadrant)
    assert exact["residual"] == pytest.approx(0, abs=1e-12)
    assert tm.decompose_ratio(dict(gbs=1.0), quadrant) is None


def test_node_verdict_keeps_direction_and_size():
    assert tm._node_verdict(1.21, 0.097, 3, "clipped").startswith("SNC4 higher (× 1.210")
    unclipped = tm._node_verdict(0.851, 0.016, 3, "unclipped", per_core=0.851)
    assert unclipped == "SNC4 lower (× 0.851; per core 0.851 ×); " + tm.VERDICT_CONFOUNDED
    assert tm._node_verdict(1.02, 0.0, 3, "clipped") == tm.VERDICT_SAME
    assert tm._node_verdict(0.9, 0.2, 3, "clipped", latency=True) == tm.VERDICT_CONFOUNDED


def test_comparison_splits_a_difference_when_both_sides_have_counters():
    cases = frame(row("q3_read_hbm_k14_d4_spread_random", gbs=691.4, pcu_clip=1.0, ctrl_gbs=687.1, uncore_ghz=1.738,
                      ctrl_per_ghz=395.0, **SOCKET),
                  row("q3_triad_hbm_k14_d4_spread_random", gbs=725.3, pcu_clip=1.0, ctrl_gbs=720.4, uncore_ghz=1.52,
                      ctrl_per_ghz=473.2, **{**SOCKET, "kind": "triad"}),
                  row("q3_read_hbm_k04_d1_spread_random", gbs=74.3, pcu_clip=0.0, **{**DOMAIN, "total_cores": 4}))
    ref = reference(q3_read_hbm_k14_d4_spread_random=dict(quadrant_value=571.19, quadrant_controller_gbs=568.51,
                                                          quadrant_uncore_ghz=1.61, quadrant_pcu_power_clip_pct=98.8,
                                                          cross_campaign_spread_pct=9.7),
                    q3_triad_hbm_k14_d4_spread_random=dict(quadrant_value=554.21, kind="triad"),
                    q3_read_hbm_k04_d1_spread_random=dict(quadrant_value=65.7, total_cores=4))
    counters = {"q3_triad_hbm_k14_d4_spread_random": dict(value=553.1, ctrl_gbs=547.2, uncore_ghz=1.4716, pcu_clip=1.0,
                                                          campaign="flat-ustreams-x")}
    comparison = tm.reference_comparison(cases, ref, counters).set_index("name")
    read = comparison.loc["q3_read_hbm_k14_d4_spread_random"]
    assert read.regime == "clipped" and read.verdict.startswith("SNC4 higher (× 1.210")
    triad = comparison.loc["q3_triad_hbm_k14_d4_spread_random"]
    assert triad.decomposition_reference == "flat-ustreams-x" and triad.ratio == pytest.approx(725.3 / 554.21)
    assert triad.decomposition_ratio == pytest.approx(725.3 / 553.1)
    small = comparison.loc["q3_read_hbm_k04_d1_spread_random"]
    assert small.verdict.endswith(tm.VERDICT_CONFOUNDED) and small.regime == "SNC4 unclipped, Quadrant not recorded"
    assert small.per_core_ratio == pytest.approx(74.3 / 65.7)
    decomposition = tm.decomposition_table(comparison.reset_index(), cases)
    assert list(decomposition.name) == ["q3_read_hbm_k14_d4_spread_random", "q3_triad_hbm_k14_d4_spread_random"]
    assert list(decomposition.socket) == ["0", "0"]
    assert decomposition.quadrant_ctrl_over_useful.iloc[1] == pytest.approx(547.2 / 553.1)
    rows = tm.node_confound_table(decomposition, comparison.reset_index())
    assert "attribution" not in rows and not rows.reading.str.contains("attributed to the mode").any()
    read_rows = rows[rows.name.eq("q3_read_hbm_k14_d4_spread_random")].set_index("factor")
    assert read_rows.loc["uncore clock factor", "reading"] == tm.VERDICT_CONFOUNDED
    assert read_rows.loc["controller GB/s per uncore GHz factor", "reading"] == tm.PER_GHZ_READING
    assert rows[rows.name.eq("q3_read_hbm_k04_d1_spread_random")].factor.tolist() == ["useful GB/s per core"]
    p3f = read_rows.loc[tm.P3F_ROW]
    assert p3f.value == pytest.approx(1.738 - 1.61) and p3f.reading.startswith(tm.VERDICT_CONFOUNDED)
    assert tm.P3F_ROW not in rows[rows.name.eq("q3_triad_hbm_k14_d4_spread_random")].factor.tolist()
    assert decomposition.uncore_diff_ghz.iloc[0] == pytest.approx(1.738 - 1.61)
    pytest.importorskip("plotly")
    fig = tm.decomposition_figure(decomposition, PALETTE)
    assert len(fig.data) == 4 and fig.layout.barmode == "relative"
    assert not any("attributed" in (trace.name or "") for trace in fig.data)
    assert fig.layout.annotations[0].text == "SNC4 socket 0 ÷ Quadrant socket 0"


def test_counter_references_take_the_steady_windows(tmp_path):
    path = tmp_path / "m.csv"
    rows = [dict(campaign_id="c", kernel=k, threads=56, memory_target="hbm", locality="local", socket_scope="single",
                 bandwidth_gbs=g, ctrl_bandwidth_gbs=c, uncore_ghz_s0=u, pcu_power_limit_frac_s0=1.0,
                 pkg_power_w_s0=w, timestamp="2026-10-19T20:56:33+00:00")
            for k, g, c, u, w in (("triad", 590.0, 586.0, 1.58, 377.0), ("triad", 549.0, 543.1, 1.46, 346.3),
                                  ("triad", 553.1, 548.2, 1.47, 349.2), ("triad", 553.4, 547.2, 1.47, 349.0),
                                  ("read", 539.0, 538.5, 1.52, 349.1))]
    pd.DataFrame(rows).to_csv(path, index=False)
    refs = tm.counter_references(tmp_path, {"t": ("c", "triad", 56)}, path)
    assert refs["t"]["windows"] == 3 and refs["t"]["value"] == pytest.approx(553.1)
    assert refs["t"]["ctrl_gbs"] == pytest.approx(547.2) and refs["t"]["date"] == "2026-10-19"
    assert tm.counter_references(tmp_path, {"t": ("c", "triad", 56)}, tmp_path / "absent.csv") == {}


def test_triad_against_read_in_both_modes(tmp_path):
    path = tmp_path / "m.csv"
    base = dict(memory_target="hbm", threads=56, socket_scope="single", locality="local", timestamp="2026-10-20T20:00:00Z")
    rows = [dict(base, campaign_id="both", kernel="read", bandwidth_gbs=555.0, ctrl_bandwidth_gbs=557.0),
            dict(base, campaign_id="both", kernel="triad", bandwidth_gbs=552.7, ctrl_bandwidth_gbs=548.3),
            dict(base, campaign_id="triad-only", kernel="triad", bandwidth_gbs=554.0, ctrl_bandwidth_gbs=None),
            dict(base, campaign_id="both", kernel="read", bandwidth_gbs=999.0, ctrl_bandwidth_gbs=None, threads=14)]
    pd.DataFrame(rows).to_csv(path, index=False)
    pairs = tm.quadrant_triad_read(tmp_path, path)
    assert list(pairs.campaign) == ["both"] and pairs.triad_over_read.iloc[0] == pytest.approx(552.7 / 555.0)
    assert pairs.triad_ctrl_over_useful.iloc[0] == pytest.approx(548.3 / 552.7)
    cases = frame(row("q3_triad_hbm_k14_d4_spread_random", gbs=725.3, ctrl_gbs=720.4, uncore_ghz=1.52, block="q3b",
                      **{**SOCKET, "kind": "triad"}),
                  row("anchor_q3b_read_hbm_k14_d4_random", question="anchor", gbs=698.6, ctrl_gbs=693.7, uncore_ghz=1.72,
                      block="q3b", **SOCKET),
                  row("q3_read_hbm_k14_d4_spread_random", gbs=691.4, ctrl_gbs=687.1, uncore_ghz=1.74, block="q3a", **SOCKET))
    ref = reference(q3_read_hbm_k14_d4_spread_random=dict(quadrant_value=571.19, quadrant_controller_gbs=568.51,
                                                          quadrant_uncore_ghz=1.61),
                    q3_triad_hbm_k14_d4_spread_random=dict(quadrant_value=554.21, kind="triad", quadrant_campaign="thesis"))
    counters = {"q3_triad_hbm_k14_d4_spread_random": dict(value=553.1, ctrl_gbs=547.2, uncore_ghz=1.47, campaign="u",
                                                          date="2026-10-19"),
                "_read": dict(value=539.0, ctrl_gbs=538.5, uncore_ghz=1.52, campaign="u", date="2026-10-19")}
    table = tm.triad_read_table(cases, tm.reference_comparison(cases, ref), pairs, counters)
    assert list(table["mode"]) == ["snc4", "snc4", "quadrant", "quadrant", "quadrant"]
    assert table.triad_over_read.iloc[0] == pytest.approx(725.3 / 698.6)
    assert table.triad_over_read.iloc[2] == pytest.approx(554.21 / 571.19)
    assert math.isnan(table.triad_ctrl_over_useful.iloc[2])  # the reference Triad record has no counters
    assert table.triad_over_read.iloc[3] == pytest.approx(553.1 / 539.0)
    assert table.triad_ctrl_over_useful.iloc[0] == pytest.approx(720.4 / 725.3)
    assert tm.triad_read_table(pd.DataFrame(), pd.DataFrame()).empty


def test_limitation_row_for_package_power_above_pl1():
    runs = pd.DataFrame([dict(mode="snc4", question="Q3", sockets=k, pcu_clip=c, pkg_w=w, pkg_w_s0=s0, pkg_w_s1=s1)
                         for k, c, w, s0, s1 in (("0", 1.0, 362.7, 362.7, 170.0), ("0", 0.95, 364.8, 364.8, 171.0),
                                                 ("0", 0.2, 340.0, 340.0, 160.0), ("1", 0.99, 363.1, 180.0, 363.1),
                                                 ("0,1", 0.99, 725.1, 362.0, 363.1))])
    comparison = pd.DataFrame([dict(quadrant_pcu_clip=0.988, quadrant_pkg_w=362.3, quadrant_campaign="search"),
                               dict(quadrant_pcu_clip=0.0, quadrant_pkg_w=342.9, quadrant_campaign="search")])
    out = tm.limitations_table(runs, comparison)
    first, second = out.iloc[0], out.iloc[1]
    # One-socket launches only, each counted on its streaming socket's package; never the two-package sum.
    assert first.snc4 == "362.7–364.8 W over 3 clipped one-socket launches" and first.quadrant == "362.3–362.3 W (search)"
    assert first.label.startswith("measured") and "No verdict changes" in first.effect
    assert second.snc4 == "package 0 362.0–362.0 W; package 1 363.1–363.1 W over 1 clipped two-socket launches"
    assert tm.limitations_table(pd.DataFrame(), pd.DataFrame()).empty


def test_two_socket_power_figure_has_one_bar_per_package():
    runs = pd.DataFrame([dict(mode="snc4", question="Q5", name=n, pkg_w_s0=a, pkg_w_s1=b)
                         for n, a, b in (("q5_read_hbm_k14_d8_random", 362.0, 363.0),
                                         ("q5_read_hbm_k14_s1_random", 180.0, 363.0))])
    fig = tm.two_socket_power_figure(runs, PALETTE)
    assert [t.name for t in fig.data] == ["package 0", "package 1"] and len(fig.data[0].x) == 2
    assert not tm.two_socket_power_figure(pd.DataFrame(), PALETTE).data


def test_repository_reference_loads_and_every_row_has_a_known_quality():
    ref = tm.load_reference(ROOT)
    assert len(ref) and set(ref.match_quality) <= {"close", "none", "exact"}
    assert ref.quadrant_value.dtype.kind == "f"


# --------------------------------------------------------------------------- residency, audit, drift, node state
def test_page_residency_shares_and_local_node():
    topology = dict(numa_nodes=[dict(node=0, memory_tier="ddr"), dict(node=8, memory_tier="hbm"),
                                dict(node=9, memory_tier="hbm")])
    case = dict(members=[dict(domain="s0d0")])
    role_map = {"s0d0": {"local_hbm": [8]}}
    record = dict(resident_pages=[{"8": 600, "9": 300, "0": 100}])
    out = tm.page_residency(record, case, topology, role_map)
    assert out["hbm_page_share"] == pytest.approx(0.9) and out["local_hbm_page_share"] == pytest.approx(0.6)
    assert out["node_share"] == {"0": 0.1, "8": 0.6, "9": 0.3} and out["pages_gib"] == pytest.approx(1000 * 4096 / 2**30)
    socket_case = dict(members=[dict(domain="s0")])
    assert "local_hbm_page_share" not in tm.page_residency(record, socket_case, topology, role_map)
    assert tm.page_residency({}, case, topology, role_map) == {}


def test_audit_by_block_counts_accepted_rejected_and_not_run():
    audit = pd.DataFrame([
        dict(mode="snc4", campaign="c1", block="q1", record="a_r1.json", case="a", launch=1, synthetic=False,
             accepted=True, reason=""),
        dict(mode="snc4", campaign="c1", block="q1", record="a_r2.json", case="a", launch=2, synthetic=False,
             accepted=False, reason="window overlap 0.9"),
        dict(mode="snc4", campaign="c1", block="q1", record="a_r3.json", case="a", launch=3, synthetic=False,
             accepted=False, reason="not run: block ended early (STOPPED: thermal)")])
    out = tm.audit_by_block(audit).iloc[0]
    assert (out.records, out.accepted, out.rejected, out.not_run) == (3, 1, 1, 1)
    assert "window overlap" in out.reasons
    assert tm.audit_by_block(pd.DataFrame()).empty


def test_block_drift_orders_by_campaign_time_and_flags_beyond_5_percent():
    runs = pd.DataFrame([
        dict(mode="snc4", campaign=f"snc4-twomodes_{b}-20261213T{t}Z", block=b, name=f"anchor_{b}", question="anchor",
             gbs=g, low=g - 1, high=g + 1, pkg_w=363.0, pcu_clip=1.0, uncore_ghz=1.7)
        for b, t, g in (("q3a", "170631", 697.0), ("smoke", "165447", 705.0), ("q3b", "173312", 650.0),
                        ("q3b", "173312", 652.0))])
    drift = tm.block_drift(runs)
    assert list(drift.block) == ["smoke", "q3a", "q3b"]
    assert drift.set_index("block").launches["q3b"] == 2
    assert drift.set_index("block").drift.to_dict() == {"smoke": False, "q3a": False, "q3b": True}
    assert drift.ratio_previous.iloc[1] == pytest.approx(697 / 705)
    assert tm.block_drift(pd.DataFrame()).empty


def test_node_state_parses_the_start_snapshot(tmp_path):
    base = tmp_path / "snc4-x"
    state = base / "system" / "node_state_start"
    state.mkdir(parents=True)
    (base / "campaign.json").write_text(json.dumps(dict(block="q3a", node="n13", started_utc="2026-12-13T17:08:23Z",
                                                        launch_method="slurm_exclusive")))
    (state / "node_state.txt").write_text(
        "distinct (driver governor min max) over all cpus:\n    112 acpi-cpufreq schedutil 800000 1901000\n"
        "/sys/class/dmi/id/bios_version: USE134F-7.10\n")
    (state / "two_modes_state.txt").write_text(
        "cpu0: MSR_PKG_POWER_LIMIT: 0x80878d2000158af0 (locked)\n"
        "cpu0: PKG Limit #1: ENabled (350.000 Watts, 1.000000 sec, clamp ENabled)\n"
        "cpu0: PKG Limit #2: ENabled (420.000 Watts, 0.011719* sec, clamp ENabled)\n"
        "/proc/sys/vm/zone_reclaim_mode: 1\n")
    (state / "perf_idle.csv").write_text("S0,1,35.0,Joules,power/energy-pkg/,250000000,100.00,,\n"
                                         "S0,1,200000000,,cha_clockticks,250000000,100.00,,\n")
    out = tm.node_state_table(tmp_path, ["snc4-x"]).iloc[0]
    assert out.cpufreq == "acpi-cpufreq schedutil" and out.bios == "USE134F-7.10"
    assert out.pl1_pl2.startswith("PL1 ENabled (350.000 Watts") and out.pl1_pl2.endswith("; locked")
    assert out.idle_pkg_w == "140" and out.uncore_ghz_at_rest == "0.80" and out.zone_reclaim_mode == "1"
    assert out.microcode == "not recorded"


def test_check_campaigns_finds_unlisted_smoke_blocks(tmp_path):
    for name, block in (("snc4-twomodes_smoke-1", "smoke"), ("snc4-twomodes_q3a-1", "q3a"), ("snc4-twomodes_gsmoke-1", "gsmoke")):
        (tmp_path / name).mkdir()
        (tmp_path / name / "campaign.json").write_text(json.dumps(dict(block=block)))
        (tmp_path / name / "topology.json").write_text(json.dumps(dict(numa_mode="snc4", memory_mode="flat")))
    manifest = dict(campaigns=dict(snc4=["snc4-twomodes_q3a-1"], quadrant=[]))
    assert tm.check_campaigns(tmp_path, manifest)["campaigns"]["snc4"] == ["snc4-twomodes_gsmoke-1", "snc4-twomodes_smoke-1"]


# --------------------------------------------------------------------------- gap-question tables
def _gap_cases():
    rows = [row("q3_read_hbm_k14_d1_spread_random", gbs=220.0, **DOMAIN),
            row("anchor_gtile_read_hbm_k14_d4_random", question="anchor", gbs=700.0, block="gtile", **SOCKET),
            row("q1_read_ddr_k14_d1_random", question="Q1", gbs=66.0, **{**DOMAIN, "mem_role": "local_ddr", "tier": "ddr"})]
    for i in range(1, 4):
        rows.append(row(f"q8_read_hbm_k14_dom{i}_boxes_random", question="Q8", gbs=218.0 + i,
                        **{**DOMAIN, "domain_set": f"s0.{i}"}))
    for i in range(4):
        rows.append(row(f"gtile_read_hbm_s1d{i}_local_k14_random", question="Q1b", gbs=221.0 - i,
                        **{**DOMAIN, "domain_set": f"s1.{i}", "sockets": "1"}))
        for n in (1, 2, 3):
            rows.append(row(f"gtile_read_hbm_s0d{i}_tile{n}_k14_random", question="Q4b", gbs=160.0 - 10 * n,
                            mem_role=f"tile{n}_hbm", total_cores=14))
    for n in (1, 2):
        rows.append(row(f"gtile_read_hbm_k14_d4_tile{n}_random", question="Q4b", gbs=500.0 - 50 * n, block="gtile"))
    for tier, local in (("hbm", 127.0), ("ddr", 110.0)):
        rows.append(row(f"q6_latency_local_{tier}_n00", question="Q6", gbs=None, result="latency_ns", latency_ns=local,
                        latency_low=local, latency_high=local, mem_role=f"local_{tier}", tier=tier, neighbours=0))
        for n in (1, 2, 3):
            rows.append(row(f"gtile_latency_tile{n}_{tier}_n00", question="Q6b", gbs=None, result="latency_ns",
                            latency_ns=local + 10 + n, latency_low=local, latency_high=local + 20, tier=tier,
                            mem_role=f"tile{n}_{tier}", neighbours=0))
    return frame(*rows)


def test_q1b_q4b_and_q6b_tables():
    cases = _gap_cases()
    q1b = tm.q1b_table(cases).set_index("domain")
    assert list(q1b.index) == ["s0d0", "s0d1", "s0d2", "s0d3", "s1d0", "s1d1", "s1d2", "s1d3"]
    assert q1b.loc["s1d3", "ratio"] == pytest.approx(218 / 220) and q1b.loc["s1d0", "within_5pct"]
    matrix = tm.q4b_matrix(cases)
    assert len(matrix) == 16 and set(matrix[matrix.offset.eq(0)].ratio) == {1.0}
    cell = matrix[(matrix.reader == "s0d3") & (matrix.offset == 1)].iloc[0]
    assert cell.target_tile == 0 and cell.ratio == pytest.approx(150 / 221) and cell.ratio_base == "s0d3 local"
    everyone = tm.q4b_all_table(cases)
    assert list(everyone.ratio) == pytest.approx([450 / 700, 400 / 700])
    q6b = tm.q6b_table(cases)
    assert len(q6b) == 8 and q6b[(q6b.tier == "ddr") & (q6b.offset == 3)].delta_ns.iloc[0] == pytest.approx(13)
    assert tm.q4b_matrix(cases[~cases.name.str.startswith("gtile")]).empty
    assert tm.q1b_table(cases[~cases.name.str.startswith("gtile")]).empty


def test_hybrid_placement_and_capacity_tables():
    cases = _gap_cases()
    hybrid = [row("ghybrid_read_h12_k14_d1_random", question="Q9b", gbs=215.0, block="ghybrid", domains_active=1,
                  hbm_cores=12, ddr_cores=2, member_gbs={"s0d0_read_local_hbm": 195.0, "s0d0_read_local_ddr": 20.0}),
              row("ghybrid_read_h07_k14_d4_random", question="Q9b", gbs=560.0, block="ghybrid", domains_active=4,
                  hbm_cores=28, ddr_cores=28, member_gbs={"s0d0_read_local_hbm": 90.0, "s0d0_read_local_ddr": 50.0})]
    place = [row("anchor_gplace_read_hbm_k14_d4_random", question="anchor", gbs=690.0, block="gplace", **SOCKET),
             row("gplace_read_hbm_ft56_s0_random", question="Q10", gbs=680.0, policy="firsttouch_bind",
                 mem_role="socket_hbm", total_cores=56, hbm_page_share=1.0),
             row("gplace_read_hbm_ft112_random", question="Q10", gbs=1350.0, policy="firsttouch_bind",
                 mem_role="socket_hbm", total_cores=112, hbm_page_share=1.0),
             row("gplace_read_both_k14_d1_random", question="Q10", gbs=66.0, mem_role="local_both", total_cores=14,
                 hbm_page_share=0.0),
             row("gplace_read_hbm_spill20_k14_d1_random", question="Q11", gbs=200.0, hbm_page_share=0.9,
                 local_hbm_page_share=0.75, pages_gib=20.0),
             row("gplace_read_hbm_ft56_48g_s0_random", question="Q11", gbs=670.0, hbm_page_share=1.0)]
    cases = pd.concat([cases, frame(*hybrid, *place)], ignore_index=True)
    table = tm.hybrid_table(cases, None, ("Q9b",)).set_index("name")
    one = table.loc["ghybrid_read_h12_k14_d1_random"]
    assert (one.h, one.hbm_gbs, one.ddr_gbs, one.ratio) == (12, 195.0, 20.0, pytest.approx(215 / 220))
    four = table.loc["ghybrid_read_h07_k14_d4_random"]
    assert four.h == 7 and pd.isna(four.base)  # no anchor in the ghybrid block, no 4-domain HBM-only case
    q10 = tm.placement_table(cases).set_index("name")
    assert q10.loc["gplace_read_hbm_ft56_s0_random", "ratio"] == pytest.approx(680 / 690)
    assert q10.loc["gplace_read_hbm_ft112_random", "ratio"] == pytest.approx(1350 / 1360)
    assert q10.loc["gplace_read_both_k14_d1_random", "ratio"] == pytest.approx(66 / 220)
    q11 = tm.capacity_table(cases).set_index("gib")
    assert q11.loc[20, "other_hbm_share"] == pytest.approx(0.15) and q11.loc[20, "ddr_page_share"] == pytest.approx(0.1)
    assert q11.loc[48, "ratio"] == pytest.approx(670 / 680)
    assert tm.placement_table(_gap_cases()).empty  # no gplace launch yet: no data


# --------------------------------------------------------------------------- predictions
def test_gap_predictions_are_verbatim_in_the_frozen_doc():
    doc = (ROOT / "docs/TWO_MODES.md").read_text()
    for p in tm.GAP_PREDICTIONS:
        line = next(l for l in doc.splitlines() if l.startswith(f"| {p.id} |"))
        cells = [c.strip() for c in line.strip("|").split("|")]
        assert cells[1].replace("**", "") == p.statement and cells[2] == p.range
    assert set(tm.CAMPAIGN_CHECKS) == {p.id for p in (*tm.PREDICTIONS, *tm.GAP_PREDICTIONS)}


def test_campaign_predictions_without_data_are_inconclusive_with_a_reason():
    out = tm.evaluate_campaign_predictions(dict(cases=pd.DataFrame()))
    assert list(out.columns) == tm.CAMPAIGN_PREDICTION_COLUMNS and len(out) == 57
    assert set(out.verdict) == {"inconclusive"} and out.reason.str.contains(tm.NO_DATA).all()


def _tables(cases, ref):
    tables = dict(cases=cases, comparison=tm.reference_comparison(cases, ref))
    tables.update(q1b=tm.q1b_table(cases), q4b=tm.q4b_matrix(cases), q4b_all=tm.q4b_all_table(cases),
                  q6b=tm.q6b_table(cases))
    return tables


def test_cross_mode_predictions_follow_the_confound_rule():
    ref = reference(q3_read_hbm_k14_d4_spread_random=dict(quadrant_value=571.0, cross_campaign_spread_pct=9.7,
                                                          quadrant_pcu_power_clip_pct=99.0, total_cores=56),
                    q3_read_hbm_k14_d1_spread_random=dict(quadrant_value=225.0))
    bounds = {p.id: p.bounds for p in tm.PREDICTIONS}

    ref.loc[0, ["quadrant_controller_gbs", "quadrant_uncore_ghz"]] = [568.5, 1.61]
    ref.loc[1, ["quadrant_controller_gbs", "quadrant_uncore_ghz", "quadrant_pcu_power_clip_pct"]] = [224.0, 2.44, 0.0]

    def run(pid, socket_gbs, domain_gbs=222.0, socket_uncore=1.74, domain_uncore=2.39):
        cases = frame(row("q3_read_hbm_k14_d4_spread_random", gbs=socket_gbs, pcu_clip=1.0, layout="spread",
                          ctrl_gbs=socket_gbs * 0.994, uncore_ghz=socket_uncore, **SOCKET),
                      row("q3_read_hbm_k14_d1_spread_random", gbs=domain_gbs, pcu_clip=0.0, layout="spread",
                          ctrl_gbs=domain_gbs * 0.998, uncore_ghz=domain_uncore, **DOMAIN))
        return tm.CAMPAIGN_CHECKS[pid](cases, _tables(cases, ref), bounds[pid])

    # P2a is rated on the SNC4 frozen range alone; the ratio over Quadrant is never rated.
    out = run("P2a", 705.0)
    assert (out.verdict, out.in_range) == ("failed", False)
    assert out.reason == "SNC4 705 outside the frozen 545–615; the 1.23× over Quadrant is not separable from the node"
    assert out.miss == "705 GB/s is 90 GB/s above 545–615 GB/s"
    assert run("P2a", 590.0).verdict == "held"
    assert run("P2a", 575.0).reason.startswith("SNC4 575 inside the frozen 545–615")  # a 'no difference' too
    assert run("P2a", 620.0).verdict == "failed"
    for text in (run("P2a", 705.0).reason, run("P2a", 575.0).reason):
        assert "points to the mode" not in text and "attributed" not in text
    # A cross-node "no difference" is not separable either: P1a rates only its SNC4 half, from its frozen range.
    out = run("P1a", 700.0, 222.0)
    assert (out.verdict, out.snc4_half) == ("inconclusive", "held") and out.reason.endswith(tm.CROSS_NODE)
    assert out.reason.count("held") == 1
    # Lower beyond 5%: outside the frozen 215–265, so the SNC4 half fails, the per-core ratio given.
    out = run("P1a", 700.0, 180.0)
    assert (out.verdict, out.snc4_half) == ("failed", "failed") and "per core 0.80" in out.measured
    with pytest.raises(tm._Missing, match="Quadrant-only"):
        run("P3a", 700.0)


def test_four_verdict_levels():
    import numpy as np
    assert tm._four_level(tm.HELD, True, "ok", None, "r") == (tm.HELD, "ok")
    assert tm._four_level(tm.HELD, None, "ok", None, "r") == (tm.HELD, "ok")
    verdict, reason = tm._four_level(tm.HELD, np.False_, "ok", "0.777 is 0.027 above 0.550–0.750", "r")
    assert verdict == tm.PARTLY and reason.endswith("frozen range missed: 0.777 is 0.027 above 0.550–0.750")
    assert tm._four_level(tm.FAILED, False, "bad", None, "r") == (tm.FAILED, "bad")
    assert tm._four_level(tm.HELD, False, "ok", None, "1–2")[1].endswith("outside 1–2")
    assert tm._miss(0.777, (0.55, 0.75)) == "0.777 is 0.027 above 0.550–0.750"
    assert tm._miss(0.6, (0.55, 0.75)) is None
    assert set(tm.VERDICT_LEVELS) == {"held", "partly held", "failed", "inconclusive"}


def test_statement_held_with_range_missed_is_partly_held():
    one = row("q3_read_hbm_k14_d1_spread_random", gbs=222.0, layout="spread", cores_per_domain=14, **DOMAIN)
    four = row("q3_read_hbm_k14_d4_spread_random", gbs=691.0, layout="spread", cores_per_domain=14,
               per_domain_gbs=691.0 / 4, **SOCKET)
    out = tm.evaluate_campaign_predictions(dict(cases=frame(one, four), comparison=pd.DataFrame())).set_index("id")
    assert out.loc["P2b", "verdict"] == tm.PARTLY and "0.028 above" in out.loc["P2b", "reason"]


def test_p3d_is_rated_on_the_read_and_reports_the_miss():
    def q3(name, cores, clip, uncore, kind="read", pkg=360.0, d=4):
        return row(name, gbs=10.0 * cores, kind=kind, tier="hbm", sockets="0", pattern="random", total_cores=cores,
                   domains_active=d, layout="packed" if "packed" in name else "spread", pkg_w=pkg, pcu_clip=clip,
                   uncore_ghz=uncore)
    cases = frame(q3("q3_read_hbm_t16_packed_random", 16, 0.01, 2.47, pkg=339.0),
                  q3("q3_read_hbm_t32_packed_random", 32, 0.86, 2.03),
                  q3("q3_read_hbm_k08_d4_spread_random", 32, 0.94, 1.90),
                  q3("q3_read_hbm_k14_d4_spread_random", 56, 1.0, 1.74))
    runs = pd.DataFrame([dict(mode="snc4", name="q3_read_hbm_t32_packed_random", pcu_clip=v) for v in (0.83, 0.86, 0.88)]
                        + [dict(mode="snc4", name="q3_triad_hbm_t32_packed_random", pcu_clip=v) for v in (0.95, 0.96, 0.97)])
    out = tm.CAMPAIGN_CHECKS["P3d"](cases, dict(runs=runs), {p.id: p for p in tm.PREDICTIONS}["P3d"].bounds)
    assert out.verdict == tm.HELD and not out.in_range
    assert "triad packed 32 96% [95%–97%]" in out.measured and "read packed 32 86% [83%–88%]" in out.measured
    assert "4.0% short of 90%" in out.miss


def test_both_mode_predictions_report_the_snc4_half():
    held = tm._untested_quadrant(tm._Outcome("x", "held", True, "ok"))
    failed = tm._untested_quadrant(tm._Outcome("x", "failed", False, "bad"))
    assert (held.verdict, held.snc4_half) == ("inconclusive", "held") and "Quadrant half needs" in held.reason
    assert (failed.verdict, failed.snc4_half) == ("failed", "failed")


def test_gap_predictions_on_handmade_cases():
    cases = _gap_cases()
    tables = _tables(cases, reference())
    bounds = {p.id: p.bounds for p in tm.GAP_PREDICTIONS}
    g1 = tm.CAMPAIGN_CHECKS["G1"](cases, tables, bounds["G1"])
    assert (g1.verdict, g1.in_range) == ("held", True)
    g2 = tm.CAMPAIGN_CHECKS["G2"](cases, tables, bounds["G2"])
    assert g2.verdict == "held" and "max/min 1.154" in g2.measured  # 150 against 130 GB/s by construction
    assert tm._misses({"a": 0.53, "b": 0.6, "c": 0.8}, (0.55, 0.75)) == \
        "a 0.530 is 0.020 below 0.550–0.750; c 0.800 is 0.050 above 0.550–0.750"
    assert tm._misses({"b": 0.6}, (0.55, 0.75)) is None
    g3 = tm.CAMPAIGN_CHECKS["G3"](cases, tables, bounds["G3"])
    assert g3.verdict == "held"
    g4 = tm.CAMPAIGN_CHECKS["G4"](cases, tables, bounds["G4"])
    assert (g4.verdict, g4.in_range) == ("held", True)
    g5 = tm.CAMPAIGN_CHECKS["G5"]
    with pytest.raises(tm._Missing, match="not measured yet"):
        g5(cases, tables, bounds["G5"])


def test_g15_statement_and_range_are_separate():
    anchor = row("anchor_ghybrid_read_hbm_k14_d4_random", question="anchor", gbs=700.0, block="ghybrid", **SOCKET)
    splits = [row(f"ghybrid_read_h{h:02d}_k14_d4_random", question="Q9b", gbs=g, block="ghybrid")
              for h, g in ((7, 640.0), (10, 690.0), (12, 700.0), (13, 702.0))]
    cases = frame(anchor, *splits)
    out = tm.CAMPAIGN_CHECKS["G15"](cases, {}, dict(best=(0.90, 1.05), h7=0.85))
    assert out.verdict == "held" and not out.in_range  # h = 7 is not below 0.85


# --------------------------------------------------------------------------- figures and palette
def test_tint():
    assert tm.tint("#822433", 1) == "#822433" and tm.tint("#822433", 0) == "#FFFFFF"
    assert tm.tint("#000000", 2) == "#000000"


def test_figures_build_with_the_notebook_palette():
    pytest.importorskip("plotly")
    spec = importlib.util.spec_from_file_location("two_modes_notebook", ROOT / "scripts/two_modes_notebook.py")
    notebook = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(notebook)
    assert notebook.PALETTE == PALETTE
    cases = _gap_cases()
    tables = _tables(cases, reference())
    figures = [tm.q1b_figure(tables["q1b"], PALETTE), tm.q4b_figure(tables["q4b"], tables["q4b_all"], PALETTE),
               tm.q6b_figure(tables["q6b"], PALETTE)]
    q3 = frame(*[row(f"q3_read_hbm_k{k:02d}_d{d}_spread_random", gbs=40.0 * k * d, layout="spread", domains_active=d,
                     total_cores=k * d, kind="read", tier="hbm", pkg_w=300.0, pcu_clip=0.5, uncore_ghz=2.0,
                     pj_per_useful_byte=1000.0, pj_per_useful_byte_node=1500.0, quadrant_ref=None,
                     quadrant_uncore_ghz=None, quadrant_pcu_clip=None, quadrant_pkg_w=None)
                 for k in (4, 14) for d in (1, 4)])
    figures += [tm.q3_snc4_figure(q3, PALETTE), tm.q3_energy_figure(q3, PALETTE)]
    for fig in figures:
        colors = re.findall(r"#[0-9A-Fa-f]{6}", fig.to_json())
        assert "#E34948" not in colors  # the old SNC4 red is not part of this palette
    ref_marks = [t for t in figures[3].data if t.name and t.name.startswith("Quadrant")]
    assert not ref_marks  # no reference values: no reference marks


# --------------------------------------------------------------------------- end to end on generated records
@pytest.mark.skipif(not (ROOT / "scripts/run_two_modes.py").exists(), reason="campaign driver not present")
def test_snc4_tables_and_predictions_on_every_generated_block(tmp_path):
    done = subprocess.run([sys.executable, str(ROOT / "scripts/run_two_modes.py"), "--synthetic", str(tmp_path / "s"),
                           "--fixture", "snc4", "--block", "all"], capture_output=True, text=True, timeout=600, cwd=ROOT)
    assert done.returncode == 0, done.stderr[-3000:]
    runs, audit = tm.load_campaigns(ROOT, tm.discover_campaigns(tmp_path / "s"), raw=tmp_path / "s")
    assert audit.accepted.all()
    tables = tm.build_snc4_tables(runs, tm.load_reference(ROOT))
    assert len(tables["q4b"]) == 16 and len(tables["q10"]) >= 10 and len(tables["q11"]) == 5
    assert len(tables["drift"]) == 16 and len(tables["q12"]) == 10 and tables["comparison"].verdict.ne(tm.VERDICT_NO_REFERENCE).any()
    predictions = tm.evaluate_campaign_predictions(tables)
    gap = predictions[predictions.id.str.startswith("G")]
    assert gap.verdict.isin(["held", "partly held", "failed"]).all(), gap[gap.verdict == "inconclusive"].reason.tolist()
    assert predictions.set_index("id").loc["P3a", "verdict"] == "inconclusive"
    remote = tables["snc4_q4"].set_index("name").loc["q4_read_hbm_remote_k14_d1_random"]
    assert remote.energy_scope == "both packages: CPU socket 0, memory socket 1"


def test_energy_scope_names_both_packages_when_cpus_and_memory_differ():
    assert tm.energy_scope([0], [0]) == "socket-0 package"
    assert tm.energy_scope([1], []) == "socket-1 package"
    assert tm.energy_scope([0], [1]) == "both packages: CPU socket 0, memory socket 1"
    assert tm.energy_scope([0], [0, 1]) == "both packages: CPU socket 0, memory sockets 0 and 1"
    assert tm.energy_scope([0, 1], [0, 1]) == "both packages: CPUs on both sockets"
    assert tm.energy_scope([], [1]) == ""


def test_ctrl_useful_table_marks_the_one_domain_interleave():
    runs = pd.DataFrame([dict(mode="snc4", name=n, gbs=g, ctrl_gbs=c) for n, g, c in (
        ("q4_read_hbm_interleave_k14_d1_thpon_random", 191.0, 184.3), ("q4_read_hbm_interleave_k14_d1_thpon_random", 190.0, 183.4),
        ("q8_read_hbm_k14_dom0_boxes_random", 223.0, 222.8))])
    out = tm.ctrl_useful_table(runs).set_index("name")
    one = out.loc["q4_read_hbm_interleave_k14_d1_thpon_random"]
    assert one.launches == 2 and one.ctrl_over_useful_low == pytest.approx(184.3 / 191.0)
    assert "mechanism unknown" in one.reading and "Candidate (estimated)" in one.reading
    assert out.loc["q8_read_hbm_k14_dom0_boxes_random"].reading == ""
    assert tm.ctrl_useful_table(pd.DataFrame()).empty


def test_mechanisms_are_estimated_and_leave_the_verdict_alone():
    comparison = pd.DataFrame([
        dict(name="q6_latency_local_hbm_n00", metric="latency_ns", tier="hbm", mem_role="local_hbm", ratio=127 / 139.5,
             snc4_value=127.0, quadrant_value=139.5, snc4_pcu_clip=0.0, total_cores=1),
        dict(name="q3_read_hbm_k04_d1_spread_random", metric="useful_gbs", tier="hbm", mem_role="local_hbm",
             ratio=74.3 / 65.7, snc4_value=74.3, quadrant_value=65.7, snc4_pcu_clip=0.0, total_cores=4),
        dict(name="q3_read_hbm_k14_d4_spread_random", metric="useful_gbs", tier="hbm", mem_role="local_hbm",
             ratio=1.21, snc4_value=691.0, quadrant_value=571.0, snc4_pcu_clip=1.0, total_cores=56),
        dict(name="q4_read_hbm_remote_k14_d1_random", metric="useful_gbs", tier="hbm", mem_role="remote_hbm",
             ratio=40.4 / 112.3, snc4_value=40.4, quadrant_value=112.3, snc4_pcu_clip=0.0, total_cores=14),
        dict(name="q1_read_ddr_k14_d1_random", metric="useful_gbs", tier="ddr", mem_role="local_ddr", kind="read",
             ratio=67.3 / 211.7, snc4_value=67.3, quadrant_value=211.7, snc4_pcu_clip=0.0, total_cores=14),
        dict(name="q1_read_ddr_k04_d1_random", metric="useful_gbs", tier="ddr", mem_role="local_ddr", kind="read",
             ratio=39.8 / 66.9, snc4_value=39.8, quadrant_value=66.9, snc4_pcu_clip=0.0, total_cores=4)])
    cases = pd.DataFrame([dict(mode="snc4", name=n, tier="ddr", kind="read", domains_active=1, result="gbs", gbs=g)
                          for n, g in (("q1_read_ddr_k14_d1_random", 67.3), ("q1_read_ddr_k04_d1_random", 39.8))])
    out = dict(zip(comparison.name, tm.mechanisms(comparison, cases)))
    assert tm.label_of("mechanism") == "estimated"
    assert out["q6_latency_local_hbm_n00"] == ""  # a latency row is the evidence, not a case to explain
    assert "Little's law gives 1.10 × the rate, measured 1.13 ×" in out["q3_read_hbm_k04_d1_spread_random"]
    assert out["q3_read_hbm_k14_d4_spread_random"] == ""  # clipped: the factor split applies
    remote = out["q4_read_hbm_remote_k14_d1_random"]
    assert "one stack" in remote and "4 stacks" in remote and "UPI routing per SNC domain" in remote and "34–40" in remote
    assert "2 of the socket's 8 DDR channels" in out["q1_read_ddr_k14_d1_random"]
    assert out["q1_read_ddr_k04_d1_random"] == ""  # below its channels' saturation: the Q1c step, no mechanism


def _q1c_cases(rates, thp_off=None):
    ddr = dict(DOMAIN, mem_role="local_ddr", tier="ddr")
    out = [row(tm.Q1C_CASES[k], question="Q1" if k in (1, 2, 4, 7, 10, 14) else "Q1c", gbs=g,
               **dict(ddr, total_cores=k)) for k, g in rates.items()]
    if thp_off is not None:
        out.append(row(tm.Q1C_THP_OFF, question="Q1c", gbs=thp_off, **dict(ddr, total_cores=4, thp="off")))
    return frame(*out)


Q1C_Q1 = {1: 19.4, 2: 37.4, 4: 39.8, 7: 68.2, 10: 67.7, 14: 67.3}


def test_g16_g17_and_the_q1c_table():
    bounds = {p.id: p.bounds for p in tm.GAP_PREDICTIONS}
    g16, g17 = tm.CAMPAIGN_CHECKS["G16"], tm.CAMPAIGN_CHECKS["G17"]
    only_q1 = _q1c_cases(Q1C_Q1)
    with pytest.raises(tm._Missing, match="ghybrid_read_ddr_k03_d1_random: not measured yet"):
        g16(only_q1, {}, bounds["G16"])
    with pytest.raises(tm._Missing, match="not measured yet"):
        g17(only_q1, {}, bounds["G17"])
    table = tm.q1c_table(only_q1).set_index(["k", "thp"])
    assert table.loc[(3, "default"), "status"] == "no data yet" and table.loc[(4, "off"), "status"] == "no data yet"
    lines = (19.4 + 37.4 / 2) / 2 * 116 / 64
    assert table.lines_per_core.iloc[0] == pytest.approx(lines)  # about 34 lines per core
    assert table.loc[(4, "default"), "effective_latency_ns"] == pytest.approx(lines * 64 / (39.8 / 4))
    assert table.loc[(4, "default"), "added_per_core"] == pytest.approx((39.8 - 37.4) / 2)
    assert table.idle_ns.iloc[0] == 116.0 and table.idle_basis.iloc[0].startswith("§3.2's Quadrant")
    # With the SNC4 idle local DDR latency measured (q6), Little's law uses it.
    idle = row(tm.Q1C_IDLE_CASE, question="Q6", gbs=None, latency_ns=104.0, mem_role="local_ddr", neighbours=0,
               kind="chase")
    measured = tm.q1c_table(pd.concat([only_q1, frame(idle)], ignore_index=True)).set_index(["k", "thp"])
    assert measured.idle_ns.iloc[0] == 104.0 and measured.idle_basis.iloc[0].startswith("measured SNC4")
    assert measured.lines_per_core.iloc[0] == pytest.approx(lines * 104 / 116)

    # The frozen prediction: per core drops from k = 2 to 4, then +10 GB/s per core until saturation.
    held = _q1c_cases({**Q1C_Q1, 3: 40.0, 5: 49.8, 6: 59.5}, thp_off=40.5)
    out = g16(held, {}, bounds["G16"])
    assert (out.verdict, out.in_range) == ("held", True) and "to k = 5 +10.0" in out.measured
    partly = g16(_q1c_cases({**Q1C_Q1, 3: 48.0, 5: 49.8, 6: 59.5}), {}, bounds["G16"])
    assert (partly.verdict, partly.in_range) == ("held", False) and partly.miss.startswith("k = 3 48.0 GB/s is 3.0")
    failed = g16(_q1c_cases({**Q1C_Q1, 3: 40.0, 5: 66.0, 6: 67.0}), {}, bounds["G16"])
    # the rule frozen before the data: the step of about 10 GB/s (8–12) is part of the statement
    assert (failed.verdict, failed.in_range) == ("failed", False)
    assert failed.reason == "per-core step +26.2 against about 10 (8–12, set before ghybrid)"
    assert "+26.2 GB/s from k = 4 until saturation, not about 10" in failed.miss
    real = g16(_q1c_cases({**Q1C_Q1, 3: 39.8, 5: 52.4, 6: 64.6}), {}, bounds["G16"])
    assert (real.verdict, real.in_range) == ("failed", True)
    assert real.reason == "per-core step +12.6/+12.2 against about 10 (8–12, set before ghybrid)"
    no_drop = g16(_q1c_cases({**Q1C_Q1, 3: 56.0, 4: 74.0, 5: 84.0, 6: 94.0}), {}, bounds["G16"])
    assert no_drop.verdict == "failed" and "does not drop" in no_drop.reason
    # The step that ends at saturation is capped by it and not counted.
    capped = g16(_q1c_cases({**Q1C_Q1, 3: 40.0, 5: 49.8, 6: 59.5}), {}, bounds["G16"])  # 59.5 → 68.2: capped
    assert capped.verdict == "held" and "to k = 7" not in capped.measured
    out = g17(held, {}, bounds["G17"])
    assert (out.verdict, out.in_range) == ("held", True) and "ratio 1.018" in out.measured
    assert g17(_q1c_cases(Q1C_Q1, thp_off=45.0), {}, bounds["G17"]).verdict == "failed"


def test_hybrid_members_mixed_against_alone():
    ddr = dict(DOMAIN, mem_role="local_ddr", tier="ddr")
    hybrid = dict(DOMAIN, mem_role="hybrid", tier="hybrid", hbm_cores=4, ddr_cores=10)
    cases = frame(row("q9_read_hybrid_h04_k14_d1_random", question="Q9", gbs=97.8, pkg_w=291.0, pcu_clip=0.0,
                      uncore_ghz=2.45, member_gbs={"s0d0_read_local_hbm": 30.7, "s0d0_read_local_ddr": 67.1},
                      **hybrid),
                  row("q3_read_hbm_k04_d1_spread_random", gbs=74.3, **dict(DOMAIN, total_cores=4)),
                  row("q1_read_ddr_k10_d1_random", question="Q1", gbs=67.7, **dict(ddr, total_cores=10)))
    runs = pd.DataFrame([dict(mode="snc4", name="q9_read_hybrid_h04_k14_d1_random",
                              member_gbs={"s0d0_read_local_hbm": v, "s0d0_read_local_ddr": 67.0}) for v in (30.6, 30.8)])
    out = tm.hybrid_members_table(cases, runs).set_index("tier")
    hbm = out.loc["hbm"]
    assert (hbm.h, hbm.cores_per_domain, hbm.alone_name) == (4, 4, "q3_read_hbm_k04_d1_spread_random")
    assert hbm.mixed_gbs == pytest.approx(30.7) and (hbm.mixed_low, hbm.mixed_high) == (30.6, 30.8)
    assert hbm.slowdown == pytest.approx(74.3 / 30.7) and hbm.mixed_per_core == pytest.approx(30.7 / 4)
    assert out.loc["ddr"].cores_per_domain == 10 and out.loc["ddr"].mixed_over_alone == pytest.approx(67.1 / 67.7)
    assert tm.label_of("slowdown") == "derived" and tm.label_of("mixed_gbs") == "measured"
    lonely = tm.hybrid_members_table(cases.iloc[:1]).set_index("tier")
    assert lonely.loc["hbm"].status == "no alone case for 4 hbm cores" and math.isnan(lonely.loc["hbm"].mixed_low)
    fig = tm.hybrid_members_figure(tm.hybrid_members_table(cases, runs), PALETTE)
    assert len(fig.data) == 4 and fig.data[1].text[0] == "2.42 ×"
    assert tm.hybrid_members_table(pd.DataFrame()).empty


def test_p7_no_difference_in_a_cell_fails_the_statement():
    bounds = {p.id: p.bounds for p in tm.PREDICTIONS}["P7"]
    q7 = pd.DataFrame([dict(mode="snc4", name=n, pattern="const", random_over_pattern=r, launches=3)
                       for n, r in (("q7_read_hbm_k14_d4_const", 1 / 1.056), ("q7_read_hbm_k14_d1_const", 1 / 1.004))])
    out = tm.CAMPAIGN_CHECKS["P7"](pd.DataFrame(), dict(q7=q7), bounds)
    assert (out.verdict, out.snc4_half) == ("failed", "failed")
    assert "only in q7_read_hbm_k14_d4_const" in out.reason and "no difference (within 5%" in out.reason
    q7.random_over_pattern = 1 / 1.08
    assert tm.CAMPAIGN_CHECKS["P7"](pd.DataFrame(), dict(q7=q7), bounds).snc4_half == "held"


def test_q4b_classes_pair_tiles_by_xor():
    rows = []
    for i in range(4):
        rows.append(dict(reader=f"s0d{i}", target_tile=i, offset=0, name=f"local{i}", gbs=222.0, ratio=1.0))
        for n in (1, 2, 3):
            j = (i + n) % 4
            gbs = {1: 142.0, 2: 126.0, 3: 121.0}[i ^ j]
            rows.append(dict(reader=f"s0d{i}", target_tile=j, offset=n, name=f"r{i}t{j}", gbs=gbs, ratio=gbs / 222))
    slit = [[10] * 8 + [13 if j == i else 14 for j in range(4)] + [23] * 4 for i in range(4)]
    out = tm.q4b_classes(pd.DataFrame(rows), slit).set_index("pair_class")
    assert list(out.cells) == [4, 4, 4, 4]
    assert out.loc["tiles 0↔1, 2↔3"].gbs_median == 142.0 and out.loc["tiles 0↔3, 1↔2"].gbs_max == 121.0
    assert out.loc["local (diagonal)"].slit == "13" and out.loc["tiles 0↔2, 1↔3"].slit == "14"
    assert tm.q4b_classes(pd.DataFrame()).empty


def test_node_gib_text_and_g7_spill_target():
    assert tm.node_gib_text(dict(node_share={"9": 0.2, "8": 0.8}, pages_gib=20.0)) == "N8 16.00 GiB, N9 4.00 GiB"
    assert tm.node_gib_text({}) == "not recorded"
    bounds = {p.id: p.bounds for p in tm.GAP_PREDICTIONS}["G7"]
    spill = lambda g, gbs, shares: row(f"gplace_read_hbm_spill{g}_k14_d1_random", question="Q11", gbs=gbs,
                                       hbm_page_share=sum(v for k, v in shares.items() if int(k) >= 8),
                                       local_hbm_page_share=shares.get("8", 0.0), node_share=shares, pages_gib=g,
                                       **DOMAIN)
    local = row("q3_read_hbm_k14_d1_spread_random", gbs=222.0, layout="spread", **DOMAIN)
    hbm = frame(local, spill(12, 223.0, {"8": 1.0}), spill(20, 233.0, {"8": 0.8, "9": 0.2}),
                spill(28, 232.0, {"8": 0.57, "9": 0.43}))
    out = tm.CAMPAIGN_CHECKS["G7"](hbm, {}, bounds)
    assert out.verdict == "failed" and "next tile's HBM, not to DDR" in out.reason and "N9 4.00 GiB" in out.measured
    ddr = frame(local, spill(12, 223.0, {"8": 1.0}), spill(20, 200.0, {"8": 0.8, "0": 0.2}),
                spill(28, 170.0, {"8": 0.57, "0": 0.43}))
    out = tm.CAMPAIGN_CHECKS["G7"](ddr, {}, bounds)
    assert (out.verdict, out.in_range) == ("held", True)


def test_socket_matched_halves_of_the_two_socket_read():
    case = row(tm.TWO_SOCKET_READ, gbs=1380.0, pcu_clip=0.99, ctrl_gbs=1372.0, uncore_ghz=1.74, layout=None,
               question="Q5", total_cores=112, domains_active=8, cores_per_domain=14, tier="hbm", mem_role="local_hbm",
               sockets="0,1", socket_gbs={"s0": 693.0, "s1": 688.0}, ctrl_gbs_s0=688.5, ctrl_gbs_s1=683.7,
               uncore_ghz_s0=1.694, uncore_ghz_s1=1.778, pcu_clip_s0=0.996, pcu_clip_s1=0.989)
    cases = frame(case)
    ref = reference(**{tm.TWO_SOCKET_READ: dict(quadrant_value=1162.8, quadrant_controller_gbs=1160.9,
                                               quadrant_uncore_ghz=1.64, quadrant_pcu_power_clip_pct=97.0,
                                               cross_campaign_spread_pct=5.3, total_cores=112)})
    comparison = tm.reference_comparison(cases, ref)
    halves = {("both", k): dict(value=v, ctrl_gbs=c, uncore_ghz=u, pcu_clip=0.98, campaign="quad", case="s01")
              for k, v, c, u in ((0, 577.6, 576.1, 1.635), (1, 585.2, 582.4, 1.647))}
    table = tm.decomposition_table(comparison, cases, halves).set_index("name")
    s0, s1 = table.loc[f"{tm.TWO_SOCKET_READ} · socket 0 half"], table.loc[f"{tm.TWO_SOCKET_READ} · socket 1 half"]
    assert (s0.socket, s1.socket) == ("0", "1") and s0.regime == "clipped"
    assert s0.per_ghz_factor == pytest.approx((688.5 / 1.694) / (576.1 / 1.635))
    assert s1.clock_factor == pytest.approx(1.778 / 1.647)
    assert s1.decomposition_ratio == pytest.approx(688.0 / 585.2)
    assert table.loc[tm.TWO_SOCKET_READ, "socket"] == "0,1"
    assert len(tm.decomposition_table(comparison, cases, None)) == 1


def test_quadrant_socket_counters_read_each_socket_of_the_raw_records(tmp_path, monkeypatch):
    from hwbench import uncore
    base = tmp_path / tm.BANDWIDTH_SEARCH_RAW / "camp" / "records"
    base.mkdir(parents=True)
    assert tm.quadrant_socket_counters(tmp_path, "missing") == {}
    samples = [dict(elapsed_seconds=0.5, start_ns=int(i * 5e8), end_ns=int((i + 1) * 5e8), planned_start_ns=0,
                    modeled_bytes=150e9) for i in range(6)]
    record = dict(case=dict(name="s01", members=[dict(socket=0), dict(socket=1)]), launch=1,
                  results=[dict(valid=True, samples=samples), dict(valid=True, samples=[dict(x, modeled_bytes=145e9)
                                                                                         for x in samples])],
                  uncore=dict(complete=True))
    (base / "s01_r1.json").write_text(json.dumps(record))

    def cas(gbs):  # HBM read CAS over 0.5 s giving `gbs` GB/s
        return dict(ddr_cas_rd=0.0, ddr_cas_wr=0.0, hbm_cas_rd=gbs * 1e9 * 0.5 / uncore.HBM_CAS_BYTES, hbm_cas_wr=0.0,
                    cha_clockticks=1.6e9 * 0.5, pcu_clockticks=1e8, pcu_power_limit_cycles=0.99e8)

    window = dict(counts={0: cas(298.0), 1: cas(288.0)}, seconds=0.5, intervals=5, coverage=1.0)
    monkeypatch.setattr(uncore, "windows", lambda u, r: [window] * len(r["samples"]))
    out = tm.quadrant_socket_counters(tmp_path, "camp", (("both", "s01"),))
    assert set(out) == {("both", 0), ("both", 1)} and out[("both", 0)]["launches"] == 1
    assert out[("both", 0)]["value"] == pytest.approx(300.0) and out[("both", 1)]["value"] == pytest.approx(290.0)
    assert out[("both", 0)]["ctrl_gbs"] == pytest.approx(298.0) and out[("both", 1)]["ctrl_gbs"] == pytest.approx(288.0)
    assert out[("both", 1)]["uncore_ghz"] == pytest.approx(1.6) and out[("both", 1)]["pcu_clip"] == pytest.approx(0.99)


def test_socket_spread_compares_the_two_sockets_of_one_node():
    def socket_case(name, gbs, ctrl, clock, socket, **kw):
        return row(name, gbs=gbs, ctrl_gbs=ctrl, uncore_ghz=clock, pcu_clip=1.0, layout=None, question="Q5",
                   total_cores=56, tier="hbm", mem_role="local_hbm", sockets=str(socket), **kw)
    cases = frame(socket_case("anchor_q2q5_read_hbm_k14_d4_random", 701.7, 697.6, 1.688, 0),
                  socket_case("q5_read_hbm_k14_s1_random", 678.8, 672.9, 1.820, 1, uncore_ghz_s1=1.820, ctrl_gbs_s1=672.9,
                              pcu_clip_s1=0.99),
                  socket_case("q5_read_hbm_k14_d8_random", 1380.5, 1372.7, 1.74, "0,1", socket_gbs={"s0": 693.4, "s1": 688.3},
                              ctrl_gbs_s0=688.5, ctrl_gbs_s1=683.7, uncore_ghz_s0=1.694, uncore_ghz_s1=1.778,
                              pcu_clip_s0=1.0, pcu_clip_s1=0.99))
    quadrant = {("one", 0): dict(value=571.2, ctrl_gbs=568.2, uncore_ghz=1.609, pcu_clip=0.99, campaign="q", case="s0"),
                ("one", 1): dict(value=586.9, ctrl_gbs=584.4, uncore_ghz=1.654, pcu_clip=0.99, campaign="q", case="s1")}
    q1b = pd.DataFrame([dict(domain="s0d0", name="q1_read_hbm_k14_d1_random", gbs=222.3),
                        dict(domain="s1d0", name="gtile_read_hbm_k14_s1d0_random", gbs=223.3)])
    out = tm.socket_spread_table(cases, quadrant, q1b)
    hbm14 = out[out.node.eq("cresco8-hbm14")].iloc[0]
    assert hbm14.gbs_ratio == pytest.approx(586.9 / 571.2) and hbm14.per_ghz_ratio == pytest.approx(1.0, abs=0.002)
    one = out[out.scope.str.startswith("56 cores, one socket") & out.node.eq("cresco8-hbm13")].iloc[0]
    assert one.per_ghz_ratio == pytest.approx((672.9 / 1.820) / (697.6 / 1.688)) and one.regime == "clipped"
    both = out[out.scope.str.contains("both sockets at once") & out.node.eq("cresco8-hbm13")].iloc[0]
    assert (both.s0_gbs, both.s1_gbs) == (693.4, 688.3) and both.uncore_ratio == pytest.approx(1.778 / 1.694)
    domain = out[out.scope.str.contains("one domain")].iloc[0]
    assert domain.gbs_ratio == pytest.approx(223.3 / 222.3) and math.isnan(domain.per_ghz_ratio)
    assert tm.socket_spread_table(pd.DataFrame(), None, None).empty


def test_clipped_verdict_names_the_bound_and_evidence_is_given():
    assert tm._node_verdict(1.21, 0.097, 3, "clipped", spread=9.7) == (
        "SNC4 higher (× 1.210, beyond the 9.7% Quadrant campaign spread); " + tm.VERDICT_CONFOUNDED)
    assert "beyond the 0.4% bounded confounds" in tm._node_verdict(1.157, 0.004, 3, "clipped", spread=0.0)
    comparison = pd.DataFrame([
        dict(name="q3_read_hbm_k14_d4_spread_random", metric="useful_gbs", regime="clipped", ratio=1.21,
             verdict="SNC4 higher (× 1.210, beyond ...); " + tm.VERDICT_CONFOUNDED, quadrant_value=571.0),
        dict(name="q1_read_hbm_k14_d1_random", metric="useful_gbs", regime="unclipped", ratio=0.989,
             verdict=tm.VERDICT_SAME, quadrant_value=224.7),
        dict(name="q3_read_hbm_k04_d1_spread_random", metric="useful_gbs", regime="unclipped", ratio=1.13,
             verdict="SNC4 higher (× 1.130; per core 1.130 ×); " + tm.VERDICT_CONFOUNDED, quadrant_value=65.7)])
    spread = pd.DataFrame([
        dict(node="cresco8-hbm14", kernel="read", scope="56 cores, one socket at a time", regime="clipped",
             gbs_ratio=1.028, s0_ctrl_per_ghz=353.0, s1_ctrl_per_ghz=353.0, s1_gbs=586.9),
        dict(node="cresco8-hbm13", kernel="read", scope="56 cores, one socket at a time (block q2q5)", regime="clipped",
             gbs_ratio=0.967, s0_ctrl_per_ghz=413.0, s1_ctrl_per_ghz=369.6, s1_gbs=678.8),
        dict(node="cresco8-hbm13", kernel="read", scope="14 cores, one domain (d1), local HBM", regime="unclipped",
             gbs_ratio=1.0, s0_ctrl_per_ghz=math.nan, s1_ctrl_per_ghz=math.nan, s1_gbs=220.4)])
    out = tm.node_evidence(comparison, spread)
    assert out.iloc[1] is None and out.iloc[2] is None
    text = out.iloc[0]
    assert "0.981–0.989" in text and "≤ 3.3% on both nodes" in text and "6 × smaller than this case's 21%" in text
    assert "(1.05–1.17 ×, socket-matched)" in text and "1.175" in text and text.endswith("not a separation.")


def test_p3f_says_neither_factor_separates_from_the_node():
    comparison = pd.DataFrame([dict(name="q3_read_hbm_k14_d4_spread_random", snc4_pcu_clip=1.0, quadrant_pcu_clip=0.99,
                                    snc4_uncore_ghz=1.74, quadrant_uncore_ghz=1.61, verdict="SNC4 higher (× 1.210)",
                                    question="Q3", same_as=None, kind="read")])
    bounds = {p.id: p.bounds for p in tm.PREDICTIONS}["P3f"]
    out = tm.CAMPAIGN_CHECKS["P3f"](pd.DataFrame(), dict(comparison=comparison), bounds)
    assert out.verdict == "inconclusive" and "+0.13" in out.measured
    assert "neither can the per-GHz factor be separated from the node" in out.reason


def test_a_reference_with_fewer_than_three_launches_gives_no_verdict():
    cases = frame(row("q3_triad_hbm_k14_d4_spread_random", gbs=725.3, pcu_clip=1.0, **{**SOCKET, "kind": "triad"}),
                  row("q3_read_hbm_k14_d1_spread_random", gbs=222.0, pcu_clip=0.0, **DOMAIN))
    ref = reference(q3_triad_hbm_k14_d4_spread_random=dict(quadrant_value=554.2, kind="triad", n_launches=1),
                    q3_read_hbm_k14_d1_spread_random=dict(quadrant_value=224.7, n_launches=3))
    out = tm.reference_comparison(cases, ref).set_index("name")
    triad = out.loc["q3_triad_hbm_k14_d4_spread_random"]
    assert triad.verdict == "reference has 1 launch; " + tm.VERDICT_CONFOUNDED
    assert triad.ratio == pytest.approx(725.3 / 554.2) and tm.is_few_reference(triad.verdict)
    assert not tm.is_higher(triad.verdict)
    assert out.loc["q3_read_hbm_k14_d1_spread_random", "verdict"] == tm.VERDICT_SAME
    assert tm.few_reference_verdict(2) == "reference has 2 launches; " + tm.VERDICT_CONFOUNDED


def test_p6b_rates_only_its_snc4_half():
    lat = {"local_hbm": 127.0, "tile_hbm": 139.2, "remote_hbm": 248.0, "local_ddr": 104.0, "tile_ddr": 114.2,
           "remote_ddr": 221.0}
    cases = frame(*(row(f"q6_latency_{r}_n00", question="Q6", gbs=None, latency_ns=v, mem_role=r, neighbours=0,
                        kind="chase") for r, v in lat.items()))
    bounds = {p.id: p.bounds for p in tm.PREDICTIONS}["P6b"]
    out = tm.CAMPAIGN_CHECKS["P6b"](cases, {}, bounds)
    # the half's statement holds and its range is missed: "partly held", named once, the miss beside it
    assert out.verdict == "inconclusive" and out.snc4_half == "partly held" and not out.in_range
    assert "Quadrant has no cross-tile role" in out.reason
    assert out.miss == "SNC4 HBM cross-socket 121.0 ns is 1.0 ns above 60.0–120.0 ns"
    assert out.reason.startswith("SNC4 half partly held: local < cross-tile < cross-socket on both tiers; frozen "
                                 "range missed: SNC4 HBM cross-socket 121.0 ns is 1.0 ns above")
    assert "SNC4 half held" not in out.reason


def test_q7_uses_the_block_anchor_as_its_random_base():
    kw = {**SOCKET, "question": "Q7", "block": "q7q8"}
    cases = frame(row("q7_read_hbm_k14_d4_const", gbs=732.6, **{**kw, "pattern": "const"}),
                  row("anchor_q7q8_read_hbm_k14_d4_random", gbs=696.6, **{**kw, "question": "anchor"}),
                  row("q1_read_hbm_k14_d4_random", gbs=691.4, **{**SOCKET, "question": "Q1", "block": "q1"}),
                  row("q7_read_hbm_k14_d1_const", gbs=223.2, **{**DOMAIN, "question": "Q7", "block": "q7q8",
                                                                 "pattern": "const"}),
                  row("q1_read_hbm_k14_d1_random", gbs=222.3, **{**DOMAIN, "question": "Q1", "block": "q1"}))
    table = tm.q7_table(cases).set_index("name")
    assert table.loc["q7_read_hbm_k14_d4_const", "random_name"] == "anchor_q7q8_read_hbm_k14_d4_random"
    assert table.loc["q7_read_hbm_k14_d4_const", "random_over_pattern"] == pytest.approx(696.6 / 732.6)
    assert table.loc["q7_read_hbm_k14_d1_const", "random_name"] == "q1_read_hbm_k14_d1_random"


def test_decomposition_factors_within_resolution_are_flagged():
    assert tm._resolution_reading(1.035) == tm.WITHIN_RESOLUTION
    assert tm._resolution_reading(0.96) == tm.WITHIN_RESOLUTION
    assert tm._resolution_reading(1.042) == tm.BEYOND_RESOLUTION
    assert tm._resolution_reading(None) is None
    frame_ = tm._with_resolution(pd.DataFrame(dict(clock_factor=[1.02, 1.08], per_ghz_factor=[1.12, 0.99])))
    assert frame_.resolution.eq(0.04).all()
    assert list(frame_.clock_reading) == [tm.WITHIN_RESOLUTION, tm.BEYOND_RESOLUTION]
    assert list(frame_.per_ghz_reading) == [tm.BEYOND_RESOLUTION, tm.WITHIN_RESOLUTION]
    assert {"resolution", "clock_reading", "per_ghz_reading"} <= set(tm.DECOMPOSITION_COLUMNS)


def test_q1c_context_lists_every_four_reader_ddr_member():
    alone = row("q1_read_ddr_k04_d1_random", gbs=39.8, **{**DOMAIN, "question": "Q1", "block": "q1"},
                member_gbs={"s0d0_read_local_ddr": 39.8}, member_cpus={"s0d0_read_local_ddr": [0, 1, 2, 3]})
    chase = row("q6_latency_local_ddr_n04", question="Q6", gbs=56.1, latency_ns=214.0, mem_role="local_ddr",
                neighbours=4, kind="chase", block="q6",
                member_gbs={"s0d0_latency_local_ddr": 214.0, "s0d0_read_local_ddr": 56.1},
                member_cpus={"s0d0_latency_local_ddr": [0], "s0d0_read_local_ddr": [1, 2, 3, 4]})
    hybrid = row("q9_read_hybrid_h10_k14_d1_random", question="Q9", gbs=210.7, block="q9",
                 member_gbs={"s0d0_read_local_hbm": 171.5, "s0d0_read_local_ddr": 39.1},
                 member_cpus={"s0d0_read_local_hbm": list(range(10)), "s0d0_read_local_ddr": [10, 11, 12, 13]})
    eight = row("q1_read_ddr_k08_d1_random", gbs=60.0, block="q1", member_gbs={"s0d0_read_local_ddr": 60.0},
                member_cpus={"s0d0_read_local_ddr": list(range(8))})
    table = tm.q1c_context_table(frame(alone, chase, hybrid, eight)).set_index("name")
    assert list(table.index) == ["q1_read_ddr_k04_d1_random", "q6_latency_local_ddr_n04", "q9_read_hybrid_h10_k14_d1_random"]
    assert table.loc["q1_read_ddr_k04_d1_random", "cpus"] == "0–3"
    assert table.loc["q1_read_ddr_k04_d1_random", "other_active"] == "none"
    assert table.loc["q6_latency_local_ddr_n04", "other_active"] == "0 (latency local ddr)"
    assert table.loc["q6_latency_local_ddr_n04", "gbs"] == 56.1
    assert table.loc["q9_read_hybrid_h10_k14_d1_random", "other_active"] == "0–9 (read local hbm)"
    assert tm._cpu_text([0, 1, 2, 3, 7, 9, 10]) == "0–3, 7, 9–10"
    assert "reads 56.1, so the step is not a function of the reader count alone" in tm._neighbour_note(frame(chase))


def test_q1c_notes_and_the_loaded_latency_check():
    q1 = dict(question="Q1", kind="read", mem_role="local_ddr", domains_active=1, domain_set="s0.0", pattern="random",
              policy="membind", thp="default", sockets="0", tier="ddr", block="q1")
    cases = frame(row("q1_read_ddr_k01_d1_random", gbs=19.4, total_cores=1, **q1),
                  row("q1_read_ddr_k02_d1_random", gbs=37.4, total_cores=2, **q1),
                  row("q1_read_ddr_k04_d1_random", gbs=39.8, total_cores=4, **q1),
                  row(tm.Q1C_IDLE_CASE, question="Q6", gbs=None, latency_ns=104.0, mem_role="local_ddr", neighbours=0,
                      kind="chase"),
                  row(tm.Q1C_LOADED_CASE, question="Q6", gbs=56.1, latency_ns=214.0, mem_role="local_ddr", neighbours=4,
                      kind="chase", member_gbs={"s0d0_latency_local_ddr": 214.0, "s0d0_read_local_ddr": 56.1},
                      member_cpus={"s0d0_latency_local_ddr": [0], "s0d0_read_local_ddr": [1, 2, 3, 4]}))
    q1c = tm.q1c_table(cases).set_index(["k", "thp"])
    assert q1c.loc[(1, "default"), "note"] == q1c.loc[(2, "default"), "note"] == tm.Q1C_CALIBRATED
    assert q1c.loc[(4, "default"), "note"] == tm.Q1C_ASSUMED
    calibrated = q1c.loc[[(1, "default"), (2, "default")], "effective_latency_ns"]
    assert 1 / calibrated.map(lambda v: 1 / v).mean() == pytest.approx(104.0)  # harmonic mean = idle by construction
    check = tm.q1c_little_check(cases, q1c.reset_index())
    lines = q1c.lines_per_core.iloc[0]
    assert check["readers"] == 4 and check["gbs_per_core"] == pytest.approx(56.1 / 4)
    assert check["little_latency_ns"] == pytest.approx(lines * 64 / (56.1 / 4))
    assert check["little_latency_ns"] < 0.8 * check["latency_ns"]  # the measured loaded point does not fit


def test_needed_counts_count_distinct_cases():
    cases = frame(row("gtile_read_hbm_s0d0_tile1_k14_random", block="gtile", mem_role="tile1_hbm"),
                  row("gplace_read_hbm_a_random", block="gplace"),
                  row("q6_latency_tile_ddr_n04", question="Q6", block="q6", mem_role="tile_ddr"),
                  row("q1_read_hbm_k01_d1_random", question="Q1", block="q1"),
                  row("q1_alias_random", question="Q1", block="q1"))
    comparison = pd.DataFrame(dict(
        name=["gtile_read_hbm_s0d0_tile1_k14_random", "gplace_read_hbm_a_random", "q6_latency_tile_ddr_n04",
              "q1_read_hbm_k01_d1_random", "q1_alias_random"],
        verdict=[tm.VERDICT_NO_REFERENCE, tm.VERDICT_SAME, tm.VERDICT_NO_REFERENCE, tm.few_reference_verdict(1),
                 tm.VERDICT_NO_REFERENCE],
        same_as=[None, None, None, None, "q1_read_hbm_k01_d1_random"]))
    ref = pd.DataFrame(dict(snc4_case=["gplace_read_hbm_a_random"]))
    out = tm.needed_counts_table(comparison, cases, ref).set_index("count").cases_needed
    assert out.to_dict() == dict(no_reference=2, cross_tile_no_reference=2, gap_not_in_reference=1, one_launch_reference=1)


# --------------------------------------------------------------------------- Q1d (block gddr, section 3.3)
def _q1d_cases(values, earlier=None):
    rows = []
    for key, gbs in values.items():
        rows.append(row(tm.Q1D_CASES[key], question="Q1d", block="gddr", gbs=gbs + 0.9,  # a chase adds nothing to it
                        member_gbs={tm.Q1D_READER: gbs}, member_cpus={tm.Q1D_READER: [0, 1, 2, 3]}))
    for name, gbs in (earlier or {}).items():
        rows.append(row(name, question="Q1", block="q1", gbs=gbs, member_gbs={tm.Q1D_READER: gbs}))
    return frame(*rows)


def test_q1d_table_and_g18_to_g21():
    bounds = {p.id: p.bounds for p in tm.GAP_PREDICTIONS}
    check = {i: tm.CAMPAIGN_CHECKS[i] for i in ("G18", "G19", "G20", "G21")}
    alone = {"c00": 40.0, "c01": 40.8, "c10": 39.6}
    predicted = {**alone, "c01_chase00ddr": 56.0, "c00_chase04ddr": 54.0, "c01_chase00hbm": 41.0, "c00_chase14ddr": 40.4}
    cases = _q1d_cases(predicted, {"q1_read_ddr_k04_d1_random": 39.8})
    table = tm.q1d_table(cases).set_index("key")
    assert table.loc["c00", "gbs"] == 40.0  # the readers' member, not the case total
    assert table.loc["c01_chase00ddr", "ratio_control"] == pytest.approx(1.4)
    assert table.loc["c01_chase00hbm", "ratio_alone"] == pytest.approx(41.0 / 40.8)
    assert table.loc["c00", "ratio_earlier"] == pytest.approx(40.0 / 39.8)
    assert [check[i](cases, {}, bounds[i]).verdict for i in check] == ["held"] * 4
    assert all(check[i](cases, {}, bounds[i]).in_range for i in check)
    # placement matters: G18 fails
    moved = _q1d_cases({**predicted, "c01": 50.0})
    assert check["G18"](moved, {}, bounds["G18"]).verdict == "failed"
    # the chase lifts by more than the range: statement holds, range missed
    big = check["G19"](_q1d_cases({**predicted, "c00_chase04ddr": 64.0}), {}, bounds["G19"])
    assert big.verdict == "held" and not big.in_range and "chase on CPU 4" in big.miss
    # the chase on CPU 4 does not lift: G19 fails although the q6 control reproduces
    flat = check["G19"](_q1d_cases({**predicted, "c00_chase04ddr": 41.0}), {}, bounds["G19"])
    assert flat.verdict == "failed" and "CPU 4" in flat.reason
    # an HBM chase that lowers the readers: no lift (held), range missed; one that lifts: failed
    low = check["G20"](_q1d_cases({**predicted, "c01_chase00hbm": 36.0}), {}, bounds["G20"])
    assert low.verdict == "held" and not low.in_range and "lowers" in low.reason
    assert check["G21"](_q1d_cases({**predicted, "c00_chase14ddr": 48.0}), {}, bounds["G21"]).verdict == "failed"
    with pytest.raises(tm._Missing):
        check["G18"](_q1d_cases({"c00": 40.0}), {}, bounds["G18"])


# --------------------------------------------------------------------------- Q1e (block gsweep, section 3.4)
def _sweep_cases(rates):
    """rates: {(domain, first CPU, k, stride): GB/s} -> gsweep case rows (the domain's reader member)."""

    rows = []
    for (domain, first, k, stride), gbs in rates.items():
        s, i = domain[1], domain[3]
        name = f"gsweep_read_ddr_s{s}d{i}_c{first:02d}_k{k:02d}" + (f"_s{stride}" if stride > 1 else "")
        member = f"{domain}_read_local_ddr"
        rows.append(row(name, question="Q1e", block="gsweep", gbs=gbs, member_gbs={member: gbs},
                        member_cpus={member: [{"s0d0": 0, "s0d1": 14, "s1d0": 56}[domain] + c
                                              for c in range(first, first + stride * k, stride)]}))
    return frame(*rows)


def _sweep_rates(single=19.4, quads=None, triples=None, other=(39.7, 55.0)):
    quads = quads or {a: (56.0 if 1 <= a <= 6 else 39.7) for a in range(11)}
    triples = triples or {a: (39.7 if a in (0, 8, 9, 10, 11) else 54.0) for a in range(12)}
    rates = {("s0d0", c, 1, 1): single for c in range(14)}
    rates.update({("s0d0", a, 3, 1): v for a, v in triples.items()})
    rates.update({("s0d0", a, 4, 1): v for a, v in quads.items()})
    for d in ("s0d1", "s1d0"):
        rates.update({(d, 0, 4, 1): other[0], (d, 1, 4, 1): other[1]})
    return rates


def test_q1e_table_and_g22_to_g25():
    bounds = {p.id: p.bounds for p in tm.GAP_PREDICTIONS}
    check = {i: tm.CAMPAIGN_CHECKS[i] for i in ("G22", "G23", "G24", "G25")}
    cases = _sweep_cases(_sweep_rates())
    table = tm.q1e_table(cases).set_index("name")
    assert table.loc["gsweep_read_ddr_s0d0_c01_k04", "set_class"] == "open"
    assert table.loc["gsweep_read_ddr_s0d0_c00_k04", "set_class"] == "capped"
    assert table.loc["gsweep_read_ddr_s0d0_c00_k04", "earlier"] == "q1_read_ddr_k04_d1_random"
    assert table.loc["gsweep_read_ddr_s0d0_c05_k01", "set_class"] == "—"
    assert list(table.domain.unique()) == ["s0d0", "s0d1", "s1d0"]
    assert [check[i](cases, {}, bounds[i]).verdict for i in check] == ["held"] * 4
    # one CPU slower alone: G22 fails
    slow = _sweep_rates(); slow[("s0d0", 9, 1, 1)] = 15.0
    out = check["G22"](_sweep_cases(slow), {}, bounds["G22"])
    assert out.verdict == "failed" and "CPU 9" in out.measured
    # a window between the classes: G23 fails
    mid = _sweep_rates(quads={a: (47.0 if a == 7 else 56.0 if 1 <= a <= 6 else 39.7) for a in range(11)})
    assert "between" in check["G23"](_sweep_cases(mid), {}, bounds["G23"]).reason
    # the shift lifts by more than the range: held, range missed
    big = check["G24"](_sweep_cases(_sweep_rates(other=(39.7, 64.0))), {}, bounds["G24"])
    assert big.verdict == "held" and not big.in_range and "s0d1" in big.miss
    assert check["G24"](_sweep_cases(_sweep_rates(other=(39.7, 40.0))), {}, bounds["G24"]).verdict == "failed"
    # a capped four with no capped three inside: G25 fails; no capped four: inconclusive
    open3 = _sweep_rates(triples={a: 54.0 for a in range(12)})
    assert check["G25"](_sweep_cases(open3), {}, bounds["G25"]).verdict == "failed"
    with pytest.raises(tm._Missing):
        check["G25"](_sweep_cases(_sweep_rates(quads={a: 56.0 for a in range(11)})), {}, bounds["G25"])


def test_sweep_groups_are_the_one_split_that_fits_the_triples():
    capped = {0, 1, 4, 7, 10, 11}  # the gsweep pattern of 2026-12-14
    rates = _sweep_rates(triples={a: (39.7 if a in capped else 53.5) for a in range(12)},
                         quads={a: (39.7 if a in (0, 10) else 56.6) for a in range(11)})
    q1e = tm.q1e_table(_sweep_cases(rates))
    assert tm.sweep_groups(q1e) == [[0, 1, 2, 3], [4, 5, 6], [7, 8, 9], [10, 11, 12, 13]]
    table = q1e.set_index("name")
    assert table.loc["gsweep_read_ddr_s0d0_c01_k04", "group_counts"] == "3+1"
    assert table.loc["gsweep_read_ddr_s0d0_c00_k04", "group_counts"] == "4"
    assert table.loc["gsweep_read_ddr_s1d0_c01_k04", "group_counts"] == "3+1"  # same domain-relative layout
    # every window open: many splits fit (runs of at most 2), so no grouping is claimed
    assert tm.sweep_groups(tm.q1e_table(_sweep_cases(_sweep_rates(triples={a: 53.5 for a in range(12)})))) is None
    # a missing window: no grouping
    assert tm.sweep_groups(q1e[~q1e.name.eq("gsweep_read_ddr_s0d0_c05_k03")]) is None


# --------------------------------------------------------------------------- Q12 (block gfill, section 3.5)
def _gfill_rows(**changed):
    gbs = {"hbm_remote_k14_d4": 46.0, "ddr_remote_k14_d4": 120.0, "hbm_remote_k04_d4": 100.0,
           "hbm_interleave_k112_thpon": 250.0, "hbm_interleave_k112_thpoff": 260.0, "h42_striped_d4": 600.0,
           "h42_contiguous_d4": 550.0, "h84_striped_d8": 1190.0, **{k: v for k, v in changed.items() if k[:3] != "ns_"}}
    split = {"s0d0_read_local_hbm": 440.0, "s0d0_read_local_ddr": 160.0}
    rows = [row(f"gfill_read_{k}_random", question="Q12", block="gfill", gbs=v,
                member_gbs=split if k == "h42_striped_d4" else {}) for k, v in gbs.items()]
    for tier, ns in (("hbm", changed.get("ns_hbm", 185.0)), ("ddr", changed.get("ns_ddr", 420.0))):
        rows.append(row(f"gfill_latency_local_{tier}_n55", question="Q12", block="gfill", gbs=500.0, latency_ns=ns,
                        latency_low=ns - 1, latency_high=ns + 1, result="latency_ns",
                        member_gbs={f"s0d0_latency_local_{tier}": ns, f"s0d0_read_local_{tier}": 200.0,
                                    f"s0d1_read_local_{tier}": 300.0}))
    rows += [row("anchor_gfill_read_hbm_k14_d4_random", question="anchor", block="gfill", gbs=700.0),
             row("gplace_read_hbm_ft112_random", question="Q10", block="gplace", gbs=1368.0),
             row("q6_latency_local_ddr_n13", question="Q6", block="q6", gbs=67.0, latency_ns=410.0, result="latency_ns")]
    return frame(*rows)


def test_q12_table_fills_every_cell():
    cases = _gfill_rows()
    table = tm.q12_table(cases).set_index("name")
    assert list(table.index) == list(tm.Q12_CASES) and set(table.status) == {"measured"}
    chase = table.loc["gfill_latency_local_hbm_n55"]
    assert (chase.metric, chase.value, chase.stream_gbs) == ("ns", 185.0, 500.0) and pd.isna(chase.ratio_anchor)
    assert chase.hbm_gbs == 500.0  # the readers' rates only, never the chase's ns
    split = table.loc["gfill_read_h42_striped_d4_random"]
    assert (split.hbm_gbs, split.ddr_gbs) == (440.0, 160.0) and split.ratio_anchor == pytest.approx(600 / 700)
    assert split.ratio_quadrant == pytest.approx(600 / 587)
    assert pd.isna(table.loc["gfill_read_hbm_remote_k04_d4_random", "ratio_quadrant"])
    assert tm.q12_table(pd.DataFrame()).empty and tm.q12_table(frame(row("q1_read_hbm_k01_d1_random", gbs=19.0))).empty


@pytest.mark.parametrize("pid,changed,verdict,in_range", [
    ("G26", {}, "held", True), ("G26", dict(ns_hbm=208.0), "held", False), ("G26", dict(ns_hbm=215.0), "failed", False),
    ("G26", dict(ns_hbm=158.0), "failed", False),
    ("G27", {}, "held", True), ("G27", dict(ns_ddr=500.0), "failed", False),
    ("G28", {}, "held", True), ("G28", dict(hbm_remote_k14_d4=100.0), "held", False),
    ("G28", dict(hbm_remote_k14_d4=200.0), "failed", False),
    ("G29", {}, "held", True), ("G29", dict(ddr_remote_k14_d4=47.0), "failed", False),
    ("G30", {}, "held", True), ("G30", dict(hbm_remote_k04_d4=46.0), "failed", False),
    ("G31", {}, "held", True), ("G31", dict(hbm_interleave_k112_thpoff=350.0), "held", False),
    ("G31", dict(hbm_interleave_k112_thpon=700.0), "failed", False),
    ("G32", {}, "held", True), ("G32", dict(h42_striped_d4=690.0), "held", False),
    ("G32", dict(h42_striped_d4=740.0), "failed", False),
    ("G33", {}, "held", True), ("G33", dict(h42_contiguous_d4=600.0), "failed", False),
    ("G34", {}, "held", True), ("G34", dict(h84_striped_d8=1000.0), "failed", False),
])
def test_g26_to_g34(pid, changed, verdict, in_range):
    bounds = {p.id: p.bounds for p in tm.GAP_PREDICTIONS}[pid]
    out = tm.CAMPAIGN_CHECKS[pid](_gfill_rows(**changed), {}, bounds)
    assert (out.verdict, bool(out.in_range)) == (verdict, in_range), out
