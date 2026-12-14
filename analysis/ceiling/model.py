#!/usr/bin/env python3
"""Ceiling model: controller bandwidth against the uncore clock on node 14 (docs/HBM_CEILING.md, section 3).

    PYTHONPATH=$PWD/src .venv/bin/python analysis/ceiling/model.py data/raw/nocap/<campaign> [...] \
        [--burst data/raw/nocap/flat-nocap_burst-<UTC>] [--csv OUT]

Points (all measured):

* **launch points**: one per accepted launch of ``launches.py`` with 56 HBM-reading cores on socket 0, PCU power
  clipping >= 95% in its steady intervals (the clipped line) and controller bytes at least 95% of useful bytes
  (arrays small enough to be partly served from L3 are left out), grouped by traffic family (``read``; ``mix kR nt``
  with R reads per non-temporal write; ``mix kR reg`` with ordinary stores);
* **burst points**: every 11.6 ms interval of the burst block's 56-core configurations from 30 ms after the onset to
  the end of the burst with more than 300 GB/s of controller traffic (onset intervals are a mixture of idle and
  load and are left out, as in section 2.5).

Fits (derived): kappa = controller GB/s per uncore GHz through the origin (median, and the 5-95 % range of the
points: a dispersion of the points, not an uncertainty of the median), and an ordinary least-squares line
ctrl = a + b * GHz, fitted only where the points span at least ``MIN_OLS_SPAN_GHZ`` (the launches of one data
pattern span 0.07-0.16 GHz: their slope is not determined, so only the burst intervals get a line).

The value at 2.5 GHz (the uncore maximum) is an **estimate**: no 56-core point above 2.02 GHz exists, and the
burst intervals show that kappa is not one constant (it rises 2-5% when the cores slow at the same uncore clock, and
the burst lines are flatter than proportional). ``estimate`` therefore reports the **model range**: the lowest and
highest of the model forms that the data allow (kappa of the 350 W launches, kappa of the burst intervals, burst
least squares per data pattern). It is the spread between models, not a confidence interval.
"""

from __future__ import annotations

import argparse
import csv
import math
import statistics as st
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import burst as burst_mod  # noqa: E402
import launches  # noqa: E402

CLIPPED = 0.95
CACHE_SERVED = 0.95  # controller bytes below this share of useful bytes: part of the traffic hits in L3
FULL_CORES = 56
TARGET_GHZ = 2.5
REFERENCES = {"Intel 'up to' 1 TB/s": 1000.0, "HMAT (firmware table)": 869.0, "Reguly et al. (measured)": 820.0,
              "HBM2e interface, 4 stacks x 409.6": 1638.4}
BURST_SKIP_S = 0.03
WRITE_ONLY = {"mix k0 nt", "mix k0 reg"}
BURST_MIN_CTRL = 300.0
MIN_OLS_SPAN_GHZ = 0.3


def family(row: dict) -> str:
    if row.get("kernel") == "read":
        return "read"
    if row.get("kernel") == "mix":
        variant = str(row.get("variant") or "")
        reads = variant.split("k")[-1] if "k" in variant else "?"
        return f"mix k{reads} {row.get('store')}"
    return str(row.get("kernel"))


def launch_points(campaigns: list[Path]) -> list[dict]:
    points = []
    for directory in campaigns:
        for row in launches.campaign_rows(directory):
            if not row.get("accepted") or row.get("threads") != FULL_CORES or (row.get("processes") or 1) != 1:
                continue
            if (row.get("clip_s0") or 0) < CLIPPED or not row.get("uncore_ghz_s0"):
                continue
            if (row.get("ddr_rd_s0") or 0) > 0.05 * (row.get("ctrl_s0") or 0):
                continue  # HBM points only
            if row.get("useful_gbs") and row["ctrl_s0"] < CACHE_SERVED * row["useful_gbs"]:
                continue  # part of the array is served from L3 (small arrays): not on the memory line
            points.append(dict(source="launch", campaign=directory.name, label=row["label"], family=family(row),
                               init=row.get("init"), ghz=row["uncore_ghz_s0"], ctrl=row["ctrl_s0"],
                               kernel_gbs=row.get("kernel_gbs"), pkg_w=row.get("pkg_w_s0"),
                               core_mhz=row.get("aperf_mhz_s0") or row.get("bzy_mhz_s0"), clip=row["clip_s0"]))
    return points


def burst_points(directory: Path) -> list[dict]:
    points = []
    for record in sorted((directory / "records").glob("*.json")):
        rec = launches.load_records(record)[0]
        if rec.get("threads") != FULL_CORES or rec.get("wrong"):
            continue
        on = (rec.get("burst") or {}).get("on_s", 0)
        for row in burst_mod.launch(record)["perf"]:
            if not (BURST_SKIP_S <= row["since_s"] < on) or (row.get("ctrl_s0") or 0) < BURST_MIN_CTRL:
                continue
            if not row.get("uncore_ghz_s0") or row["uncore_ghz_s0"] > TARGET_GHZ:
                continue
            points.append(dict(source="burst", campaign=directory.name, label=record.stem,
                               family=family(rec), init=rec.get("init"), ghz=row["uncore_ghz_s0"],
                               ctrl=row["ctrl_s0"], kernel_gbs=None, pkg_w=row.get("pkg_w_s0"),
                               core_mhz=row.get("aperf_mhz_s0"), clip=row.get("clip_s0")))
    return points


def pct(values: list[float], q: float) -> float:
    values = sorted(values)
    k = (len(values) - 1) * q
    lo, hi = math.floor(k), math.ceil(k)
    return values[lo] + (values[hi] - values[lo]) * (k - lo)


T95 = {1: 12.71, 2: 4.30, 3: 3.18, 4: 2.78, 5: 2.57, 6: 2.45, 7: 2.36, 8: 2.31, 9: 2.26, 10: 2.23, 15: 2.13,
       20: 2.09, 30: 2.04, 60: 2.00}


def t95(dof: int) -> float:
    for k in sorted(T95):
        if dof <= k:
            return T95[k]
    return 1.96


def fit(points: list[dict], target: float = TARGET_GHZ) -> dict:
    """kappa through the origin and an OLS line, both evaluated at ``target`` GHz (an extrapolation)."""

    x = [p["ghz"] for p in points]
    y = [p["ctrl"] for p in points]
    n = len(points)
    out: dict = dict(n=n, ghz_min=min(x) if x else None, ghz_max=max(x) if x else None)
    if n == 0:
        return out
    kappas = [b / a for a, b in zip(x, y)]
    out.update(kappa=st.median(kappas), kappa_p05=pct(kappas, 0.05), kappa_p95=pct(kappas, 0.95))
    out.update(at_target_kappa=out["kappa"] * target, at_target_kappa_lo=out["kappa_p05"] * target,
               at_target_kappa_hi=out["kappa_p95"] * target)
    if n >= 3 and max(x) - min(x) >= MIN_OLS_SPAN_GHZ:
        mx, my = st.fmean(x), st.fmean(y)
        sxx = sum((a - mx) ** 2 for a in x)
        b = sum((a - mx) * (c - my) for a, c in zip(x, y)) / sxx
        a0 = my - b * mx
        resid = [c - (a0 + b * a) for a, c in zip(x, y)]
        s = math.sqrt(sum(r * r for r in resid) / (n - 2))
        pred = a0 + b * target
        half = t95(n - 2) * s * math.sqrt(1 + 1 / n + (target - mx) ** 2 / sxx)
        out.update(slope=b, intercept=a0, resid_sd=s, at_target_ols=pred, at_target_ols_lo=pred - half,
                   at_target_ols_hi=pred + half)
    return out


def estimate(points: list[dict], fam: str, target: float = TARGET_GHZ) -> dict:
    """Model range at ``target`` GHz for one traffic family: every model form the data allow, its low and high.

    ``ratio_lo``/``ratio_hi`` are low and high over the proportional value of the 350 W launches, to carry the same
    model spread to a configuration measured at one point only (another node, another clustering mode).
    """
    forms: dict[str, float] = {}
    launch = fit([q for q in points if q["source"] == "launch" and q["family"] == fam], target)
    burst = [q for q in points if q["source"] == "burst" and q["family"] == fam]
    if launch.get("kappa"):
        forms["kappa, 350 W launches"] = launch["at_target_kappa"]
    if burst:
        forms["kappa, burst intervals"] = fit(burst, target)["at_target_kappa"]
        for init in sorted({q["init"] for q in burst}):
            r = fit([q for q in burst if q["init"] == init], target)
            if r.get("at_target_ols"):
                forms[f"least squares, burst, {init}"] = r["at_target_ols"]
    if not forms:
        return dict(forms=forms)
    base = forms.get("kappa, 350 W launches") or max(forms.values())
    lo, hi = min(forms.values()), max(forms.values())
    return dict(forms=forms, lo=lo, hi=hi, base=base, ratio_lo=lo / base, ratio_hi=hi / base)


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("campaigns", type=Path, nargs="*")
    p.add_argument("--burst", type=Path)
    p.add_argument("--csv", type=Path)
    args = p.parse_args(argv)
    points = launch_points(args.campaigns)
    if args.burst:
        points += burst_points(args.burst)
    if args.csv:
        with args.csv.open("w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=list(points[0]) if points else ["source"])
            w.writeheader()
            w.writerows(points)

    def f(v, spec=".0f"):
        return "-" if v is None else format(v, spec)

    print("| points | family | n | uncore GHz | kappa [p05-p95] | at 2.5 GHz, kappa | OLS slope / intercept | "
          "at 2.5 GHz, OLS [95% PI] |")
    print("| --- | --- | ---: | --- | --- | --- | --- | --- |")
    groups: dict[tuple[str, str], list[dict]] = {}
    for q in points:
        groups.setdefault((q["source"], q["family"]), []).append(q)
        if q["family"] not in WRITE_ONLY:  # controller-limited, off the clock line: reported, not pooled
            groups.setdefault((q["source"], "all with reads"), []).append(q)
    groups[("all", "all with reads")] = [q for q in points if q["family"] not in WRITE_ONLY]
    for (source, fam), group in groups.items():
        r = fit(group)
        if not r.get("n"):
            continue
        print(f"| {source} | {fam} | {r['n']} | {f(r['ghz_min'], '.2f')}–{f(r['ghz_max'], '.2f')} | "
              f"{f(r['kappa'])} [{f(r['kappa_p05'])}–{f(r['kappa_p95'])}] | {f(r['at_target_kappa'])} "
              f"[{f(r['at_target_kappa_lo'])}–{f(r['at_target_kappa_hi'])}] | {f(r.get('slope'))} / "
              f"{f(r.get('intercept'))} | {f(r.get('at_target_ols'))} [{f(r.get('at_target_ols_lo'))}–"
              f"{f(r.get('at_target_ols_hi'))}] |")
    print("\nreference lines (GB/s): " + "; ".join(f"{k} {v:.0f}" for k, v in REFERENCES.items()))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
