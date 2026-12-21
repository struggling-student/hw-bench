"""Two-mode analysis on synthetic records: loading and audit, the core table, rankings, the question tables,
the prediction checks against the frozen document, and the notebook builder end to end."""

import importlib.util
import json
import math
import random
import re
import subprocess
import sys
from pathlib import Path

import pandas as pd
import pytest

pd = pytest.importorskip("pandas")

from hwbench import two_modes_analysis as tm  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]
GIB = 2**30
WINDOWS = 6
INTERVAL_S = 0.2
BOXES = {"hbm": 32, "ddr": 8}


# --------------------------------------------------------------------------- synthetic records
def member(domain, kind="read", k=14, role="local_hbm", nodes=(8,), policy="membind", thp="default",
           init="random", first_cpu=0, nbytes=2 * GIB):
    return dict(name=f"{domain}_{kind}_{role}", domain=domain, cpu_role="domain", mem_role=role, kind=kind,
                cpus=list(range(first_cpu, first_cpu + k)), nodes=list(nodes), policy=policy, init=init, thp=thp,
                bytes=nbytes, chunk_bytes=0 if kind == "latency" else 4 * 2**20)


def case(name, question, members, block="b", pattern="random", layout=None, scope="socket", domains=1, k=14,
         counterpart=None, **extra):
    stream = [m for m in members if m["kind"] != "latency"]
    return dict(name=name, question=question, block=block, members=members, pattern=pattern, scope=scope,
                domains_active=domains, cores_per_domain=k, total_cores=sum(len(m["cpus"]) for m in stream) or 1,
                layout=layout, counterpart=counterpart or name, note=None, **extra)


def _domain(mode, socket, index):
    return f"s{socket}{'d' if mode == 'snc4' else 'v'}{index}"


def _local_node(mode, socket, index, tier="hbm"):
    if mode == "snc4":
        return (8 if tier == "hbm" else 0) + 4 * socket + index
    return (2 if tier == "hbm" else 0) + socket


def model_rates(mode, rec_case, launch, rng):
    """Synthetic per-member useful GB/s (or ns per load) of one launch."""

    members = rec_case["members"]
    socket_cores = {}
    for m in members:
        if m["kind"] != "latency":
            s = int(m["domain"][1])
            socket_cores[s] = socket_cores.get(s, 0) + len(m["cpus"])
    out = []
    for m in members:
        jitter = 1 + 0.01 * (launch - 2) + rng.uniform(-0.004, 0.004)
        if m["kind"] == "latency":
            tier = m["mem_role"].split("_")[1]
            place = m["mem_role"].split("_")[0]
            base = (130 if mode == "snc4" else 140) if tier == "hbm" else (105 if mode == "snc4" else 115)
            base += {"local": 0, "tile": 15, "remote": 90, "socket": 10}[place]
            neighbours = sum(len(x["cpus"]) for x in members if x["kind"] != "latency")
            out.append(base * (1 + 0.04 * neighbours) * jitter)
            continue
        n = socket_cores[int(m["domain"][1])]
        power = 1.0 if n <= 14 else (14 / n) ** 0.35
        place, tier = m["mem_role"].split("_")
        rate = len(m["cpus"]) * 17.0 * power * (1.03 if mode == "snc4" else 1.0)
        rate *= {"hbm": 1.0, "ddr": 0.3}[tier] * {"read": 1.0, "triad": 1.1, "copy": 1.12}[m["kind"]]
        rate *= {"local": 1.0, "tile": 0.7, "remote": 0.25, "socket": 0.8 if mode == "snc4" else 1.0}[place]
        rate *= {"random": 1.0, "const": 1.06, "zero": 1.08, "default": 1.0}[m.get("init") or "random"]
        if m["policy"] == "interleave" and m.get("thp") == "off":
            rate *= 0.99
        out.append(rate * jitter)
    return out


def telemetry(rec_case, gbs, socket_cores):
    """Per-socket package W, clipping, uncore GHz and busy MHz of a synthetic launch."""

    out = {}
    for s in (0, 1):
        n = socket_cores.get(s, 0)
        clip = max(0.0, min(1.0, (n - 12) / 20))
        out[s] = dict(pkg_w=min(350.0, 170 + 12 * n) if n else 170.0, clip=clip if n else 0.0,
                      uncore=2.5 - 0.9 * clip if n else 0.8, bzy=2600 - 600 * clip if n else 800.0)
    return out


def samples(rate_or_ns, latency=False, start=0):
    out = []
    for i in range(WINDOWS):
        base = start + i * 3_000_000_000
        out.append(dict(planned_start_ns=base, start_ns=base, end_ns=base + 2_000_000_000, elapsed_seconds=2.0,
                        modeled_bytes=0 if latency else int(rate_or_ns * 2e9),
                        loads=int(2e9 / rate_or_ns) if latency else 0))
    return out


def perf_session(rec_case, rates, tele, boxes=False):
    """A parsed perf session (hwbench.uncore.parse shape) covering the six windows, perf clock = monotonic."""

    n = int((WINDOWS * 3) / INTERVAL_S) + 2
    times = [INTERVAL_S * (j + 1) for j in range(n)]
    stream = [(m, r) for m, r in zip(rec_case["members"], rates) if m["kind"] != "latency"]
    counts, run_ns = {}, {}
    for s in (0, 1):
        t = tele[s]
        traffic = {"hbm": 0.0, "ddr": 0.0}
        for m, r in stream:
            if int(m["domain"][1]) == s:
                traffic[m["mem_role"].split("_")[1]] += r * 1.05 * 1e9 * INTERVAL_S
        col = dict(cha_clockticks=t["uncore"] * 1e9 * INTERVAL_S, pcu_clockticks=1e8,
                   pcu_power_limit_cycles=t["clip"] * 1e8, pcu_thermal_limit_cycles=0.0,
                   energy_pkg_j=t["pkg_w"] * INTERVAL_S, energy_ram_j=10 * INTERVAL_S,
                   hbm_cas_rd=traffic["hbm"] / 32, hbm_cas_wr=0.0, ddr_cas_rd=traffic["ddr"] / 64, ddr_cas_wr=0.0)
        if boxes:
            for tier, count in BOXES.items():
                group = BOXES[tier] // 4
                domains = {int(m["domain"][-1]) for m, _ in stream if int(m["domain"][1]) == s}
                for b in range(count):
                    share = (0.95 / group if b // group in domains else 0.05 / (count - group)) if domains else 0
                    cas = traffic[tier] / (32 if tier == "hbm" else 64)
                    col[f"{tier}_rd_{'b' if tier == 'hbm' else 'i'}{b:02d}"] = cas * share
                    col[f"{tier}_wr_{'b' if tier == 'hbm' else 'i'}{b:02d}"] = 0.0
        counts[str(s)] = {k: [v] * n for k, v in col.items()}
        run_ns[str(s)] = {"cha_clockticks": [INTERVAL_S * 1e9] * (n - 1) + [50_000_000.0]}
    disable = times[-2] * 1e9 + 50_000_000
    return dict(event_set="boxes" if boxes else "base", events={}, interval_ms=INTERVAL_S * 1e3, command=[],
                returncode=0, times=times, counts=counts, run_ns=run_ns, complete=True, uncounted=[]), [disable, disable]


def turbostat_session(tele):
    rows = []
    for j in range(1, int(WINDOWS * 3 / INTERVAL_S) + 1):
        for s in (0, 1):
            t = tele[s]
            rows.append(dict(t_end=j * INTERVAL_S, package=s, cpu=56 * s, bzy_mhz=t["bzy"], pkg_w=t["pkg_w"],
                             ram_w=10.0, uncore_mhz=t["uncore"] * 1e3, pkg_c=60.0))
    return dict(interval_s=INTERVAL_S, offset_ns=0, rows=rows)


def make_record(mode, campaign, rec_case, launch, *, synthetic=True, rng=None, with_telemetry=True, rates=None):
    rng = rng or random.Random(hash((mode, rec_case["name"], launch)) & 0xFFFF)
    rates = rates or model_rates(mode, rec_case, launch, rng)
    socket_cores = {}
    for m in rec_case["members"]:
        if m["kind"] != "latency":
            socket_cores[int(m["domain"][1])] = socket_cores.get(int(m["domain"][1]), 0) + len(m["cpus"])
    results = []
    for m, r in zip(rec_case["members"], rates):
        latency = m["kind"] == "latency"
        results.append(dict(valid=True, working_set_bytes=m["bytes"] if not latency else GIB, init=m.get("init"),
                            thp=m.get("thp", "default"), anon_huge_kb=0, samples=samples(r, latency)))
    record = dict(schema_version=1, campaign_id=campaign, block=rec_case["block"], launch=launch, order_index=0,
                  mode=dict(memory_mode="flat", numa_mode=mode), node="synthetic", role_map={}, case=rec_case,
                  resident_pages=[{str(m["nodes"][0]): 1000} for m in rec_case["members"]], results=results,
                  uncore=None, turbostat=None, tools_missing=[], synthetic=synthetic)
    if with_telemetry:
        tele = telemetry(rec_case, sum(rates), socket_cores)
        record["uncore"], disable = perf_session(rec_case, rates, tele, boxes=rec_case.get("event_set") == "boxes")
        results[0]["uncore_disable_ns"] = disable
        record["turbostat"] = turbostat_session(tele)
    return record


def write_campaign(raw, campaign, mode, block, cases, launches=3, *, synthetic=True, completed=True, records=True,
                   rate_override=None):
    base = Path(raw) / campaign
    (base / "records").mkdir(parents=True, exist_ok=True)
    (base / "topology.json").write_text(json.dumps(dict(memory_mode="flat", numa_mode=mode)))
    (base / "campaign.json").write_text(json.dumps(dict(campaign_id=campaign, block=block, mode=mode,
                                                        launches=launches, cases=cases, synthetic=synthetic)))
    if completed:
        (base / "COMPLETED").write_text("")
    if records:
        for c in cases:
            if c.get("skip") or c.get("same_as"):
                continue
            for launch in range(1, launches + 1):
                rates = rate_override(mode, c, launch) if rate_override else None
                rec = make_record(mode, campaign, c, launch, synthetic=synthetic, rates=rates)
                (base / "records" / f"{c['name']}_r{launch}.json").write_text(json.dumps(rec))
    return base


def handmade_cases(mode, block="b"):
    """A small campaign in roles: Q1 one domain and socket, Q3 spread k in {4, 8, 14} on 4 domains, Q6 latency."""

    def dom(i, k=14, kind="read", role="local_hbm", **kw):
        tier = role.split("_")[1]
        return member(_domain(mode, 0, i), kind, k, role, nodes=(_local_node(mode, 0, i, tier),),
                      first_cpu=14 * i, **kw)

    out = [case("q1_read_hbm_k14_d1_random", "Q1", [dom(0)], block, scope="domain"),
           case("q1_read_ddr_k14_d1_random", "Q1", [dom(0, role="local_ddr")], block, scope="domain"),
           case("q1_read_hbm_k14_d4_random", "Q1", [dom(i) for i in range(4)], block, domains=4)]
    for k in (4, 8, 12, 14):
        out.append(case(f"q3_read_hbm_k{k:02d}_d4_spread_random", "Q3", [dom(i, k) for i in range(4)], block,
                        layout="spread", domains=4, k=k))
    chase = member(_domain(mode, 0, 0), "latency", 1, "local_hbm", nodes=(_local_node(mode, 0, 0),))
    out.append(case("q6_latency_local_hbm_n00", "Q6", [chase], block, scope="domain", k=None))
    return out


@pytest.fixture
def two_campaigns(tmp_path):
    raw = tmp_path / "raw"
    for mode in tm.MODES:
        write_campaign(raw, f"{mode}-b", mode, "b", handmade_cases(mode))
    manifest = dict(campaigns=dict(quadrant=["quadrant-b"], snc4=["snc4-b"]))
    return raw, manifest


# --------------------------------------------------------------------------- loading and audit
def test_empty_manifest_gives_empty_tables(tmp_path):
    runs, audit = tm.load_campaigns(ROOT, dict(campaigns=dict(quadrant=[], snc4=[])), raw=tmp_path)
    assert runs.empty and audit.empty
    tables = tm.build_tables(runs)
    assert tables["cases"].empty and tables["core"].empty
    predictions = tm.evaluate_predictions(tables)
    assert set(predictions.verdict) == {"inconclusive"}


def test_repository_manifest_lists_fetched_campaigns_of_its_mode_and_loads():
    """Every listed campaign is fetched, in the mode it is listed under, never a check (smoke) block, and loads."""

    manifest = json.loads((ROOT / "configs/two_modes.json").read_text())
    listed = [(mode, cid) for mode in tm.MODES for cid in manifest["campaigns"][mode]]
    for mode, cid in listed:
        assert cid.startswith(f"{mode}-twomodes_"), cid
        assert "smoke" not in cid, cid
        meta = json.loads((ROOT / tm.RAW / cid / "campaign.json").read_text())
        assert meta["mode"]["numa_mode"] == mode, cid
    runs, audit = tm.load_campaigns(ROOT)
    assert len(set(audit.campaign)) == len(listed) if listed else audit.empty
    if listed:
        assert set(runs["mode"]) <= {mode for mode, _ in listed} and not runs.synthetic.any()


def test_load_accepts_and_labels_by_mode(two_campaigns):
    raw, manifest = two_campaigns
    runs, audit = tm.load_campaigns(ROOT, manifest, raw=raw)
    assert audit.accepted.all() and len(audit) == 2 * 8 * 3
    assert set(runs["mode"]) == {"quadrant", "snc4"} and runs.synthetic.all()
    row = runs[runs.name.eq("q3_read_hbm_k14_d4_spread_random") & runs["mode"].eq("snc4")].iloc[0]
    assert row.pkg_w == pytest.approx(350) and row.pcu_clip == pytest.approx(1.0)
    assert row.uncore_ghz == pytest.approx(1.6) and row.bzy_mhz == pytest.approx(2000)
    assert row.pj_per_useful_byte == pytest.approx(350 / row.gbs * 1e3)
    assert row.ctrl_per_ghz == pytest.approx(row.ctrl_gbs / 1.6)
    assert row.domain_gbs.keys() == {"s0d0", "s0d1", "s0d2", "s0d3"}


def test_rejected_record_is_kept_in_the_audit(two_campaigns):
    raw, manifest = two_campaigns
    path = raw / "snc4-b/records/q1_read_hbm_k14_d1_random_r2.json"
    record = json.loads(path.read_text())
    record["resident_pages"][0] = {"8": 999, "9": 1}
    path.write_text(json.dumps(record))
    runs, audit = tm.load_campaigns(ROOT, manifest, raw=raw)
    rejected = audit[~audit.accepted]
    assert len(rejected) == 1 and "outside nodes" in rejected.reason.iloc[0]
    assert rejected.record.iloc[0] == path.name
    cases = tm.case_table(runs)
    row = cases[cases["mode"].eq("snc4") & cases.name.eq("q1_read_hbm_k14_d1_random")].iloc[0]
    assert row.launches == 2 and not row.rankable


def test_error_and_mode_mismatch_records_are_rejected(two_campaigns):
    raw, manifest = two_campaigns
    path = raw / "snc4-b/records/q1_read_ddr_k14_d1_random_r1.json"
    record = json.loads(path.read_text())
    record["mode"]["numa_mode"] = "quadrant"
    path.write_text(json.dumps(record))
    path = raw / "quadrant-b/records/q1_read_ddr_k14_d1_random_r3.json"
    record = json.loads(path.read_text())
    record["error"] = "Participant exited"
    path.write_text(json.dumps(record))
    _, audit = tm.load_campaigns(ROOT, manifest, raw=raw)
    reasons = set(audit[~audit.accepted].reason)
    assert any(r.startswith("mode mismatch") for r in reasons) and "launch error: Participant exited" in reasons


def test_record_set_mismatch_raises(two_campaigns):
    raw, manifest = two_campaigns
    (raw / "snc4-b/records/q1_read_hbm_k14_d1_random_r3.json").unlink()
    with pytest.raises(ValueError, match="record set differs"):
        tm.load_campaigns(ROOT, manifest, raw=raw)


def test_undeclared_record_raises(two_campaigns):
    raw, manifest = two_campaigns
    src = raw / "snc4-b/records/q1_read_hbm_k14_d1_random_r3.json"
    (raw / "snc4-b/records/q1_read_hbm_k14_d1_random_r4.json").write_text(src.read_text())
    with pytest.raises(ValueError, match="1 undeclared"):
        tm.load_campaigns(ROOT, manifest, raw=raw)


def test_stopped_block_lists_missing_records(two_campaigns):
    raw, manifest = two_campaigns
    base = raw / "snc4-b"
    (base / "COMPLETED").unlink()
    (base / "STOPPED").write_text("2026-12-14T10:00:00Z\npackage temperature 77 C\n")
    (base / "records/q1_read_hbm_k14_d1_random_r3.json").unlink()
    _, audit = tm.load_campaigns(ROOT, manifest, raw=raw)
    missing = audit[audit.reason.str.startswith("not run")]
    assert list(missing.record) == ["q1_read_hbm_k14_d1_random_r3.json"]
    assert "77 C" in missing.reason.iloc[0]


def test_incomplete_campaign_is_audited_not_loaded(two_campaigns):
    raw, manifest = two_campaigns
    (raw / "snc4-b/COMPLETED").unlink()
    runs, audit = tm.load_campaigns(ROOT, manifest, raw=raw)
    assert set(runs["mode"]) == {"quadrant"}
    assert (audit.reason == "campaign incomplete").sum() == 1


def test_manifest_mode_must_match_topology(two_campaigns):
    raw, manifest = two_campaigns
    manifest = dict(campaigns=dict(quadrant=["snc4-b"], snc4=[]))
    with pytest.raises(ValueError, match="listed under quadrant"):
        tm.load_campaigns(ROOT, manifest, raw=raw)


def test_skip_and_same_as_cases_have_no_records_and_join_by_name(tmp_path):
    raw = tmp_path / "raw"
    for mode in tm.MODES:
        cases = handmade_cases(mode)
        alias = dict(cases[2], name="q2_read_hbm_k14_d4_random", question="Q2", same_as="q1_read_hbm_k14_d4_random")
        cases.append(alias)
        tile = case("q4_read_hbm_tile_k14_d1_random", "Q4",
                    [member(_domain(mode, 0, 0), role="tile_hbm", nodes=(9,))], scope="domain",
                    counterpart="q1_read_hbm_k14_d1_random")
        if mode == "quadrant":
            tile.update(members=[], skip="n/a in quadrant")
        cases.append(tile)
        write_campaign(raw, f"{mode}-b", mode, "b", cases)
    runs, audit = tm.load_campaigns(ROOT, dict(campaigns=dict(quadrant=["quadrant-b"], snc4=["snc4-b"])), raw=raw)
    assert audit.accepted.all() and not audit.record.str.startswith("q2_").any()
    cases = tm.case_table(runs)
    alias = cases[cases.name.eq("q2_read_hbm_k14_d4_random")]
    assert len(alias) == 2 and set(alias.same_as) == {"q1_read_hbm_k14_d4_random"}
    target = cases[cases.name.eq("q1_read_hbm_k14_d4_random")]
    assert sorted(alias.gbs) == sorted(target.gbs)
    paired = tm.pair_modes(cases[cases.question.eq("Q4")], ("gbs",))
    assert paired.iloc[0].quadrant_name is None and paired.iloc[0].gbs_verdict == "no counterpart"


def test_synthetic_and_real_records_are_never_mixed(tmp_path):
    raw = tmp_path / "raw"
    write_campaign(raw, "quadrant-b", "quadrant", "b", handmade_cases("quadrant"), synthetic=False)
    write_campaign(raw, "snc4-b", "snc4", "b", handmade_cases("snc4"), synthetic=True)
    manifest = dict(campaigns=dict(quadrant=["quadrant-b"], snc4=["snc4-b"]))
    with pytest.raises(ValueError, match="synthetic and real"):
        tm.load_campaigns(ROOT, manifest, raw=raw)
    runs, _ = tm.load_campaigns(ROOT, manifest, raw=raw, mix_synthetic=True)
    assert set(runs.synthetic) == {True, False}
    cases = tm.case_table(runs).set_index("mode")
    assert cases.loc["quadrant"].labels.str.startswith("measured: ").all()
    assert cases.loc["snc4"].labels.str.startswith("modelled (synthetic): ").all()


# --------------------------------------------------------------------------- per case, core table, ranking
def test_case_table_median_of_launch_medians_and_full_envelope(two_campaigns):
    raw, manifest = two_campaigns
    runs, _ = tm.load_campaigns(ROOT, manifest, raw=raw)
    cases = tm.case_table(runs)
    row = cases[cases["mode"].eq("snc4") & cases.name.eq("q1_read_hbm_k14_d4_random")].iloc[0]
    launches = runs[runs["mode"].eq("snc4") & runs.name.eq("q1_read_hbm_k14_d4_random")]
    assert row.gbs == pytest.approx(launches.gbs.median())
    assert row.low == launches.low.min() and row.high == launches.high.max()
    assert row.launches == 3 and row.rankable
    # Synthetic records: every would-be measurement is modelled.
    assert row.labels.startswith("modelled (synthetic): gbs") and "derived:" in row.labels
    assert "pj_per_useful_byte" in row.labels
    assert set(tm.label_table(cases, synthetic=True).label) == {"modelled (synthetic)", "derived"}
    assert tm.label_of("snc4_pj_per_useful_byte") == "derived" and tm.label_of("quadrant_gbs") == "measured"


def _q3_cases(gbs, pj=None, launches=3):
    """Hand-made case-table rows: Q3 read points ``{(mode, k): gbs}``."""

    rows = []
    blank = dict.fromkeys(tm.case_table(pd.DataFrame()).columns)
    for (mode, k), value in gbs.items():
        rows.append(dict(blank, mode=mode, mem_role="local_hbm", policy="membind", thp="default", domain_set="s0.0,s0.1,s0.2,s0.3", name=f"q3_read_hbm_k{k:02d}_d4_spread_random", question="Q3", kind="read",
                         tier="hbm", layout="spread", domains_active=4, cores_per_domain=k, total_cores=4 * k,
                         sockets="0", pattern="random", result="gbs", gbs=value, low=value * 0.99, high=value * 1.01,
                         launches=launches, rankable=launches >= 3, same_as=None, counterpart=None,
                         pj_per_useful_byte=(pj or {}).get((mode, k), 350 / value * 1e3),
                         ctrl_gbs=1000.0 - value, pkg_w=350.0, pcu_clip=1.0, uncore_ghz=1.6, bzy_mhz=2000.0,
                         ctrl_per_ghz=300.0))
    return pd.DataFrame(rows)


def test_core_table_matches_by_name_with_ratio_and_5_percent_flag():
    cases = _q3_cases({("quadrant", 14): 571.0, ("snc4", 14): 590.0,
                       ("quadrant", 8): 500.0, ("snc4", 8): 560.0, ("quadrant", 4): 300.0})
    core = tm.core_table(cases).set_index("name")
    k14 = core.loc["q3_read_hbm_k14_d4_spread_random"]
    assert k14.quadrant_gbs == 571 and k14.snc4_gbs == 590
    assert k14.ratio_gbs == pytest.approx(590 / 571) and k14.gbs_verdict == "no difference"
    k8 = core.loc["q3_read_hbm_k08_d4_spread_random"]
    assert k8.ratio_gbs == pytest.approx(1.12) and k8.gbs_verdict == "SNC4 higher"
    assert core.loc["q3_read_hbm_k04_d4_spread_random"].gbs_verdict == "no counterpart"
    for metric in tm.CORE_METRICS:
        assert {f"quadrant_{metric}", f"snc4_{metric}", f"ratio_{metric}"} <= set(core.columns)
    assert "ctrl_gbs" not in tm.CORE_METRICS


def test_core_table_needs_three_launches_for_a_verdict():
    cases = _q3_cases({("quadrant", 14): 571.0, ("snc4", 14): 590.0}, launches=2)
    assert tm.core_table(cases).gbs_verdict.iloc[0] == "fewer than 3 launches"


def test_rankings_use_useful_bytes_and_pj_never_controller_bytes():
    cases = _q3_cases({("snc4", 4): 300.0, ("snc4", 8): 565.0, ("snc4", 14): 590.0},
                      pj={("snc4", 4): 900.0, ("snc4", 8): 500.0, ("snc4", 14): 650.0})
    # Controller bytes run the opposite way (1000 - gbs): a ranking on them would put k = 4 first.
    ranked = tm.rank_operating_points(cases).set_index("cores_per_domain")
    assert list(ranked.sort_values("rank_gbs").index) == [14, 8, 4]
    assert ranked.loc[8, "rank_pj"] == 1 and ranked.loc[14, "rank_pj"] == 2
    assert ranked.loc[8, "tied_gbs"] and not ranked.loc[4, "tied_gbs"]
    assert "ctrl_gbs" not in ranked.columns


def test_rankings_skip_cases_without_three_launches_and_aliases():
    cases = _q3_cases({("snc4", 4): 300.0, ("snc4", 14): 590.0})
    cases.loc[cases.cores_per_domain.eq(4), "rankable"] = False
    alias = cases.iloc[[1]].assign(name="q3_read_hbm_t56_packed_random", same_as="q3_read_hbm_k14_d4_spread_random")
    ranked = tm.rank_operating_points(pd.concat([cases, alias]))
    assert list(ranked.name) == ["q3_read_hbm_k14_d4_spread_random"]


# --------------------------------------------------------------------------- predictions
def test_prediction_ranges_and_statements_are_verbatim_in_the_frozen_doc():
    # The frozen predictions sit before section 5; its results tables repeat the ids.
    doc = (ROOT / "docs/TWO_MODES.md").read_text().split("\n## 5. Evaluation", 1)[0]
    plain = doc.replace("**", "")
    ids = re.findall(r"^\| (P\d[a-f]?) \|", doc, flags=re.M)
    assert [p.id for p in tm.PREDICTIONS] == ids
    for p in tm.PREDICTIONS:
        assert p.range in doc, p.id
        assert p.statement in plain, p.id
        line = next(row for row in plain.splitlines() if row.startswith(f"| {p.id} |"))
        assert p.statement in line and p.range in line, p.id


def test_every_prediction_has_a_check_or_is_manual():
    assert set(tm.CHECKS) <= {p.id for p in tm.PREDICTIONS}
    frame = tm.evaluate_predictions(dict(cases=pd.DataFrame()))
    assert list(frame.columns[:7]) == ["id", "prediction", "range", "label", "observed", "verdict", "in_range"]
    assert set(frame.label) == {"estimated"}


def test_p3a_and_p3b_verdicts():
    gbs = {("quadrant", 14): 571.0, ("quadrant", 12): 560.0, ("quadrant", 8): 480.0, ("quadrant", 4): 260.0,
           ("snc4", 14): 590.0, ("snc4", 12): 640.0, ("snc4", 8): 450.0, ("snc4", 4): 250.0}
    result = tm.evaluate_predictions(dict(cases=_q3_cases(gbs))).set_index("id")
    assert result.loc["P3a", "verdict"] == "yes" and result.loc["P3a", "in_range"]
    # SNC4 k = 12 beats k = 14 by 8%: the prediction fails.
    assert result.loc["P3b", "verdict"] == "no" and not result.loc["P3b", "in_range"]
    assert result.loc["P1a", "verdict"] == "inconclusive"


def test_p3c_lowest_pj_at_highest_rate():
    gbs = {("quadrant", 14): 571.0, ("quadrant", 8): 500.0, ("snc4", 14): 590.0, ("snc4", 8): 500.0}
    pj = {("quadrant", 14): 613.0, ("quadrant", 8): 700.0, ("snc4", 14): 650.0, ("snc4", 8): 560.0}
    result = tm.evaluate_predictions(dict(cases=_q3_cases(gbs, pj))).set_index("id")
    assert result.loc["P3c", "verdict"] == "no"
    pj[("snc4", 8)] = 640.0
    result = tm.evaluate_predictions(dict(cases=_q3_cases(gbs, pj))).set_index("id")
    assert result.loc["P3c", "verdict"] == "yes" and result.loc["P3c", "in_range"]


def test_predictions_on_a_synthetic_campaign(two_campaigns):
    raw, manifest = two_campaigns
    runs, _ = tm.load_campaigns(ROOT, manifest, raw=raw)
    tables = tm.build_tables(runs)
    result = tm.evaluate_predictions(tables).set_index("id")
    assert set(result.verdict) <= {"yes", "no", "inconclusive", "manual"}
    # One domain: SNC4 model 3% above Quadrant -> "at least" holds.
    assert result.loc["P1a", "verdict"] == "yes"
    assert result.loc["P2a", "verdict"] == "yes"
    assert result.loc["P4a", "verdict"] == "inconclusive"  # no Q4 case in this campaign
    assert "GB/s" in result.loc["P1a", "observed"]


# --------------------------------------------------------------------------- question tables
def test_q2_q5_q7_q8_tables_on_handmade_cases(tmp_path):
    raw = tmp_path / "raw"
    for mode in tm.MODES:
        cases = handmade_cases(mode)

        def dom(i, socket=0, role="local_hbm", init="random", k=14):
            tier = role.split("_")[1]
            return member(_domain(mode, socket, i), "read", k, role, nodes=(_local_node(mode, socket, i, tier),),
                          first_cpu=56 * socket + 14 * i, init=init)

        cases += [
            case("q2_read_hbm_k14_d2_random", "Q2", [dom(0), dom(1)], domains=2),
            case("q5_read_hbm_k14_d8_random", "Q5", [dom(i, s) for s in (0, 1) for i in range(4)], domains=8,
                 scope="two_sockets"),
            case("q5_read_hbm_k14_s1_random", "Q5", [dom(i, 1) for i in range(4)], domains=4),
            case("q7_read_hbm_k14_d4_const", "Q7", [dom(i, init="const") for i in range(4)], pattern="const",
                 domains=4),
        ]
        for i in range(4):
            cases.append(case(f"q8_read_hbm_k14_dom{i}_boxes_random", "Q8", [dom(i)], scope="domain",
                              event_set="boxes"))
        write_campaign(raw, f"{mode}-b", mode, "b", cases)
    runs, audit = tm.load_campaigns(ROOT, dict(campaigns=dict(quadrant=["quadrant-b"], snc4=["snc4-b"])), raw=raw)
    assert audit.accepted.all()
    tables = tm.build_tables(runs)
    q2 = tables["q2"].set_index(["mode", "kind", "domains_active"])
    assert list(q2.loc[("snc4", "read")].index) == [1, 2, 4]
    assert q2.loc[("snc4", "read", 1), "per_domain_over_one"] == pytest.approx(1.0)
    assert q2.loc[("snc4", "read", 4), "per_domain_over_one"] < 0.95
    q5 = tables["q5"].set_index(["mode", "kind"])
    assert q5.loc[("snc4", "read"), "both_over_sum"] == pytest.approx(1.0, abs=0.03)
    q7 = tables["q7"].set_index(["mode", "name"])
    row = q7.loc[("snc4", "q7_read_hbm_k14_d4_const")]
    assert row.random_name == "q1_read_hbm_k14_d4_random" and row.random_over_pattern == pytest.approx(1 / 1.06, rel=0.02)
    q8 = tables["q8"]
    snc4 = q8[q8["mode"].eq("snc4")]
    assert len(snc4) == 4 and (snc4.top_share > 0.9).all() and snc4.groups_disjoint.all()
    assert list(snc4.top_boxes.iloc[1]) == list(range(8, 16))
    assert len(tables["q8_shares"]) == 2 * 4 * 32
    result = tm.evaluate_predictions(tables).set_index("id")
    assert result.loc["P5", "verdict"] == "yes"
    assert result.loc["P8", "verdict"] == "inconclusive"  # DDR boxes not loaded in this campaign


def test_box_traffic_from_precomputed_field():
    record = dict(uncore_boxes=dict(hbm={"0": [1.0] * 8 + [0.0] * 24}, ddr={"0": {"0": 5.0, "1": 5.0, "2": 0.0}}))
    shares = tm.box_shares(record, "hbm", 0)
    assert shares["top_share"] == pytest.approx(1.0) and shares["top_boxes"] == list(range(8))
    assert tm.box_shares(record, "ddr", 0)["top_boxes"] == [0, 1]
    assert tm.box_shares(record, "hbm", 1) is None


def test_case_attributes_normalise_domains_and_chase():
    chase = member("s0v0", "latency", 1, "tile_hbm", nodes=(9,))
    neighbours = member("s0v0", "read", 13, "tile_hbm", nodes=(9,), first_cpu=1)
    attrs = tm.case_attributes(case("q6", "Q6", [chase, neighbours], scope="domain"))
    assert attrs["kind"] == "latency" and attrs["neighbours"] == 13 and attrs["locality"] == "tile"
    assert attrs["domain_set"] == "s0.0" and attrs["sockets"] == "0" and attrs["result"] == "latency_ns"


# --------------------------------------------------------------------------- notebook and end to end
def _notebook_deps():
    return all(importlib.util.find_spec(m) for m in ("nbformat", "nbconvert", "plotly", "ipykernel", "kaleido"))


def _run_notebook(synthetic, out):
    command = [sys.executable, str(ROOT / "scripts/two_modes_notebook.py"), "--synthetic", str(synthetic),
               "--output", str(out), "--execute"]
    return subprocess.run(command, capture_output=True, text=True, timeout=600, cwd=out.parent)


@pytest.mark.skipif(not _notebook_deps(), reason="nbformat/nbconvert/plotly/kaleido not installed")
def test_notebook_renders_synthetic_records_into_a_scratch_directory(tmp_path):
    synthetic = tmp_path / "synthetic"
    for mode in tm.MODES:
        write_campaign(synthetic, f"{mode}-b", mode, "b", handmade_cases(mode))
    out = tmp_path / "out"
    done = _run_notebook(synthetic, out)
    assert done.returncode == 0, done.stderr[-3000:]
    notebook = json.loads((out / "08_two_modes.ipynb").read_text())
    text = json.dumps(notebook)
    assert "SYNTHETIC" in text and "The power operating point (Q3)" in text and "Gap questions" in text
    assert (out / "figures/08_two_modes/q3_operating_points.svg").stat().st_size > 1000
    assert (out / "data/processed/two_modes/snc4_q3.csv").exists()
    assert (out / "data/processed/two_modes/comparison.csv").exists()
    assert (out / "data/processed/two_modes/predictions.csv").exists()


def test_notebook_refuses_repository_outputs_for_synthetic_records(tmp_path):
    command = [sys.executable, str(ROOT / "scripts/two_modes_notebook.py"), "--synthetic", str(tmp_path),
               "--output", str(ROOT / "figures")]
    done = subprocess.run(command, capture_output=True, text=True, timeout=120)
    assert done.returncode != 0 and "never" in done.stderr


@pytest.mark.skipif(not (ROOT / "scripts/run_two_modes.py").exists(), reason="campaign driver not present")
@pytest.mark.skipif(not _notebook_deps(), reason="nbformat/nbconvert/plotly/kaleido not installed")
def test_end_to_end_on_the_campaign_generators_synthetic_records(tmp_path):
    synthetic = tmp_path / "synthetic"
    for fixture, block in (("quadrant", "q3a"), ("snc4", "q3a")):
        done = subprocess.run([sys.executable, str(ROOT / "scripts/run_two_modes.py"), "--synthetic",
                               str(synthetic / fixture), "--fixture", fixture, "--block", block],
                              capture_output=True, text=True, timeout=600, cwd=ROOT)
        assert done.returncode == 0, done.stderr[-3000:]
    manifest = tm.discover_campaigns(synthetic)
    assert manifest["campaigns"]["quadrant"] and manifest["campaigns"]["snc4"]
    runs, audit = tm.load_campaigns(ROOT, manifest, raw=synthetic)
    assert len(audit) and audit.accepted.all(), audit[~audit.accepted].reason.tolist()[:3]
    tables = tm.build_tables(runs)
    core = tables["core"]
    assert len(core) and core.ratio_gbs.notna().all() and runs.synthetic.all()
    out = tmp_path / "out"
    done = _run_notebook(synthetic, out)
    assert done.returncode == 0, done.stderr[-3000:]
    assert math.isfinite(core.ratio_pj_per_useful_byte.dropna().iloc[0])


def _verdict_row(mode, name, **kw):
    base = {c: None for c in ["mode", "name", *tm.DESCRIPTORS, "same_as", "campaigns", "launches", "rankable",
                              "synthetic", "gbs", "low", "high", "latency_ns", "latency_low", "latency_high",
                              "gbs_per_core", "per_domain_gbs", "domain_gbs", "socket_gbs", "member_gbs",
                              *tm.TELEMETRY, "labels"]}
    base.update(mode=mode, name=name, launches=3, rankable=True, result="gbs", low=0, high=0)
    base.update(kw)
    return base


def test_verdicts_answer_the_statement_and_in_range_the_range():
    """P1b, P4e and P4f: a statement that holds outside the predicted range is 'yes', out of range."""

    bounds = {p.id: p.bounds for p in tm.PREDICTIONS}
    dom = dict(question="Q1", kind="read", **tm.DOMAIN_HBM)
    cases = pd.DataFrame([_verdict_row("snc4", "q1_read_hbm_k14_d1_random", gbs=190.0, **dom)])
    _, verdict, in_range = tm._p1b(cases, {}, bounds["P1b"])
    assert (verdict, bool(in_range)) == ("yes", False)
    cases = pd.DataFrame([_verdict_row("snc4", "q1_read_hbm_k14_d1_random", gbs=170.0, **dom)])
    assert tm._p1b(cases, {}, bounds["P1b"])[1] == "no"

    ft = dict(question="Q4", kind="read", total_cores=56, policy="firsttouch_own", mem_role="local_hbm",
              thp="default", pattern="random", domains_active=4, sockets="0", domain_set="s0.0,s0.1,s0.2,s0.3")
    il = dict(question="Q4", kind="read", total_cores=56, policy="interleave", mem_role="socket_hbm",
              pattern="random", domains_active=4, sockets="0", domain_set="s0")
    cases = pd.DataFrame([_verdict_row("snc4", "q4_read_hbm_firsttouch_k56_s0_random", gbs=560.0, **ft),
                          _verdict_row("snc4", "q4_read_hbm_interleave_k56_s0_thpon_random", gbs=400.0, thp="on", **il)])
    _, verdict, in_range = tm._p4e(cases, {}, bounds["P4e"])
    assert (verdict, in_range) == ("yes", False)
    out = tm.CAMPAIGN_CHECKS["P4e"](cases, {}, bounds["P4e"])  # the miss is sized, as every partly held is
    assert (out.verdict, out.miss) == ("held", "THP on 1.400 is 0.150 above 1.050–1.250")

    def p4f(snc4, quadrant):
        cases = pd.DataFrame([
            _verdict_row("snc4", "q4_read_hbm_interleave_k56_s0_thpon_random", gbs=snc4, thp="on", **il),
            _verdict_row("quadrant", "q4_read_hbm_interleave_k56_s0_thpon_random", gbs=quadrant, thp="on", **il)])
        return tm._p4f(cases, {}, bounds["P4f"])

    assert p4f(400.0, 571.0)[1:] == ("yes", False)
    assert p4f(571.0, 571.0)[1] == "no"
    assert p4f(560.0, 571.0)[1] == "inconclusive"


def test_cross_socket_energy_includes_the_serving_package():
    summary = {"gbs": 50.0, "pkg_power_w_s0": 300.0, "pkg_power_w_s1": 200.0,
               "pcu_power_limit_frac_s0": 0.5, "pcu_power_limit_frac_s1": 0.0}
    requester_only = tm.launch_telemetry(summary, [0])
    both = tm.launch_telemetry(summary, [0], [0, 1])
    assert requester_only["pkg_w"] == 300.0 and both["pkg_w"] == 500.0
    assert both["pj_per_useful_byte"] == 500.0 / 50.0 * 1e3
    assert both["pcu_clip"] == 0.5  # clipping stays that of the requesting socket


def test_drift_table_flags_a_block_beyond_the_threshold():
    rows = [dict(mode="snc4", name=f"anchor_{b}_read_hbm_k14_d4_random", question="anchor", gbs=g, low=g, high=g,
                 launches=3) for b, g in (("q3a", 570.0), ("q3b", 568.0), ("q1", 572.0), ("q6", 530.0))]
    drift = tm.drift_table(pd.DataFrame(rows))
    assert drift.set_index("block").drift.to_dict() == {"q1": False, "q3a": False, "q3b": False, "q6": True}


@pytest.mark.skipif(not (ROOT / "scripts/run_two_modes.py").exists(), reason="campaign driver not present")
def test_the_snc4_gap_blocks_load_from_the_campaign_generators_synthetic_records(tmp_path):
    """The gap blocks load and tabulate: new questions are carried, gsmoke is a check block like smoke."""

    from hwbench import two_modes

    synthetic = tmp_path / "synthetic"
    for fixture, blocks in (("snc4", two_modes.GAP_BLOCKS), ("quadrant", ("gtile",))):
        for block in blocks:
            done = subprocess.run([sys.executable, str(ROOT / "scripts/run_two_modes.py"), "--synthetic",
                                   str(synthetic / fixture), "--fixture", fixture, "--block", block],
                                  capture_output=True, text=True, timeout=600, cwd=ROOT)
            assert done.returncode == 0, done.stderr[-3000:]
    runs, audit = tm.load_campaigns(ROOT, tm.discover_campaigns(synthetic), raw=synthetic)
    assert len(audit) == sum(len(two_modes.block_launch_order(tm_topology("snc4"), b)) for b in two_modes.GAP_BLOCKS)
    assert audit.accepted.all(), audit[~audit.accepted].reason.tolist()[:3]
    assert tm.CHECK_BLOCKS == ("smoke", "gsmoke")
    cases = tm.case_table(runs)
    assert not cases.block.eq("gsmoke").any() and set(cases["mode"]) == {"snc4"}
    assert {"anchor", "Q1b", "Q1c", "Q1d", "Q1e", "Q4b", "Q6b", "Q9b", "Q10", "Q11", "Q12"} == set(cases.question)
    by_name = cases.set_index("name")
    assert by_name.loc["gplace_read_hbm_ft112_random", "sockets"] == "0,1"
    assert by_name.loc["gplace_read_hbm_ft112_random", "domain_set"] == "s0+s1"
    assert by_name.loc["gplace_read_both_k14_d1_random", "tier"] == "ddr+hbm"
    assert by_name.loc["gplace_read_hbm_spill28_k14_d1_random", "tier"] == "ddr+hbm"
    assert by_name.loc["gplace_read_hbm_two20_k14_d1_random", "tier"] == "hbm"
    assert by_name.loc["ghybrid_read_h13_k14_d4_random", "hbm_cores"] == 52
    aliases = runs.attrs["aliases"]["snc4"]  # joined to q4 and q6 when those blocks are loaded too
    assert aliases["gtile_read_hbm_s0d0_tile1_k14_random"]["same_as"] == "q4_read_hbm_tile_k14_d1_random"
    assert {n for n in aliases} == {"gtile_read_hbm_s0d0_tile1_k14_random", "gtile_latency_tile1_hbm_n00",
                                    "gtile_latency_tile1_ddr_n00"}
    assert by_name.loc["gtile_read_hbm_s1d2_local_k14_random", "rankable"]
    assert tm.drift_table(cases)["name"].str.startswith("anchor_g").all()


def tm_topology(mode):
    from hwbench.topology import discover

    fixtures = ROOT / "tests" / "fixtures" / "topology" / mode
    return discover(fixtures / "node", fixtures / "cpu")
