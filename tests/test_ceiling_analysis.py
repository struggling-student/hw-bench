"""Pure functions of the HBM-ceiling reduction (analysis/ceiling): rates, verdicts, references and the line fit."""

from __future__ import annotations

import os
import shutil
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT / "src"), str(ROOT / "analysis/ceiling")]

import launches  # noqa: E402
import levers  # noqa: E402
import model  # noqa: E402


def record(times, bytes_per_iter=1e9):
    starts, t = [], 0.0
    for x in times:
        starts.append(t)
        t += x
    return dict(times_s=list(times), starts_s=starts, bytes_per_iter=bytes_per_iter)


def test_steady_rate_is_bytes_over_time_not_the_median():
    # a slow tail: the median pass rate overstates the throughput, bytes over time does not
    times = [0.010] * 300 + [0.020] * 100
    r = record(times)
    rate = launches.steady_rate(r, skip_start=0.0, skip_end=0.0)
    expected = 1e9 * 399 / (sum(times) - times[0]) / 1e9
    assert rate == pytest.approx(expected)
    median, _ = launches.pass_rate(r)
    assert median > rate * 1.1


def test_steady_rate_uses_the_window_and_falls_back_for_short_launches():
    times = [0.5] * 4 + [0.1] * 40 + [0.3] * 2  # slow passes only at the edges, outside the window
    r = record(times)
    assert launches.steady_rate(r) == pytest.approx(10.0, rel=0.02)  # 1 GB / 0.1 s inside the window
    short = record([0.1, 0.1, 0.1])
    assert launches.steady_rate(short) == pytest.approx(10.0)


def ref(useful, lo, hi, ctrl):
    return dict(useful_gbs=useful, useful_gbs_min=lo, useful_gbs_max=hi, ctrl_s0=ctrl)


def test_verdict_rule():
    base = ref(540, 535, 545, 540)
    assert levers.verdict(ref(610, 605, 618, 600), base) == "moves"
    assert levers.verdict(ref(572, 570, 574, 564), base) == "useful only"  # +5.9% useful, +4.4% controller
    assert levers.verdict(ref(566, 540, 570, 580), base) == "controller only"
    assert levers.verdict(ref(500, 495, 505, 500), base) == "lower"
    assert levers.verdict(ref(560, 530, 570, 560), base) == "within 5%"
    assert levers.verdict(ref(575, 540, 580, 575), base) == "within 5%"  # +6.5% but ranges overlap


def test_constants_are_compared_with_constants():
    configs = {"mix_read_random": {}, "mix_read_const": {}}
    assert levers.reference_for("mix_k1nt_const", "mix_read_random", configs) == "mix_read_const"
    assert levers.reference_for("mix_k1nt_random", "mix_read_random", configs) == "mix_read_random"
    assert levers.reference_for("cores_28_close", "cores_56_close", configs) == "cores_56_close"


def test_conc_and_heat_references():
    assert levers.REFERENCE["conc"]("conc_28_pf16h1") == "cores_28_close"
    assert levers.REFERENCE["heat"]("heat_28_fma") == "heat_28_idle"
    assert levers.REFERENCE["heat"]("heat_28_idle") == "heat_28_idle"
    assert levers.REFERENCE["heat"]("heat_42_pause") == "heat_42_idle"
    assert levers.REFERENCE["tiers"]("tiers_split_d8") == "cores_56_close"
    assert levers.REFERENCE["tiers"]("tiers_s01_read") == ""
    assert levers.REFERENCE["tiers"]("tiers_ddr_d14") == ""


def test_fit_recovers_a_proportional_line():
    pts = [dict(ghz=g, ctrl=350.0 * g) for g in (1.4, 1.5, 1.6, 1.7, 1.8, 2.0)]
    r = model.fit(pts)
    assert r["kappa"] == pytest.approx(350.0)
    assert r["at_target_kappa"] == pytest.approx(875.0)
    assert r["slope"] == pytest.approx(350.0)
    assert r["intercept"] == pytest.approx(0.0, abs=1e-6)
    assert r["at_target_ols"] == pytest.approx(875.0)


def test_family_names():
    assert model.family(dict(kernel="read")) == "read"
    assert model.family(dict(kernel="mix", variant="w512u8k1", store="nt")) == "mix k1 nt"
    assert model.family(dict(kernel="mix", variant="w512u8k0", store="reg")) == "mix k0 reg"


def test_cache_served_launches_are_off_the_memory_line(monkeypatch, tmp_path):
    rows = [dict(accepted=1, threads=56, processes=1, clip_s0=1.0, uncore_ghz_s0=1.6, ddr_rd_s0=0.0, label=l,
                 kernel="read", init="random", ctrl_s0=c, useful_gbs=u)
            for l, c, u in (("big", 540.0, 543.0), ("small", 207.0, 481.0))]
    monkeypatch.setattr(model.launches, "campaign_rows", lambda d: rows)
    names = [p["label"] for p in model.launch_points([tmp_path])]
    assert names == ["big"]


def test_committed_nocap_dry_run_is_current():
    bash = shutil.which("bash")
    done = subprocess.run([bash, str(ROOT / "scripts" / "nocap_dry_run.sh")], capture_output=True, text=True,
                          env=dict(os.environ, NOCAP_PYTHON=sys.executable))
    assert done.returncode == 0, done.stderr
    assert done.stdout == (ROOT / "docs" / "hbm_ceiling_dry_run.txt").read_text(), (
        "regenerate with scripts/nocap_dry_run.sh > docs/hbm_ceiling_dry_run.txt")
    assert str(ROOT) not in done.stdout
