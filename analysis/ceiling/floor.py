#!/usr/bin/env python3
"""Phase 3 of the HBM-ceiling campaign: the 2.0 GHz uncore floor against the 350 W references (docs/HBM_CEILING.md §1c).

    PYTHONPATH=$PWD/src .venv/bin/python analysis/ceiling/floor.py [--raw data/raw/nocap] [--csv OUT]

The `floor` block reran configurations of `anchor`, `mix`, `cores`, `tiers` and `sustained` unchanged, so every floor
configuration has a reference of the same name on 13 Dec (both anchors pooled: opening and closing, 6 launches).
Each row: medians over the accepted launches (``launches.py``), the reference's, and the changes. Two-socket rows
(`_s01_`) are node totals: useful bytes of both processes, controller bytes and package power of both sockets.

Verdict: the §1b rule against the 13 Dec configuration (``levers.verdict``). Controls are the configurations whose
uncore already ran at or above the floor at 350 W; they measure day drift, not the floor.
The model test evaluates the 13 Dec model forms at each floor launch's own measured uncore clock (estimated).
"""

from __future__ import annotations

import argparse
import csv
import statistics as st
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import launches  # noqa: E402
import levers  # noqa: E402
import model  # noqa: E402

ROOT = HERE.parents[1]
FLOOR_GHZ = 2.0
CONTROLS = {"cores_28_close", "mix_k0nt"}
# reference block by the configuration's first word
BLOCK_OF = {"anchor": "anchor", "mix": "mix", "cores": "cores", "tiers": "tiers", "nocap": "sustained"}
MODEL_FAMILY = {"read": "read", "mix k1 nt": "mix k1 nt"}


def floor_campaigns(raw: Path) -> list[Path]:
    return sorted(d for d in raw.glob("flat-nocap_floor-*") if (d / "COMPLETED").exists())


def reference_rows(raw: Path) -> dict[str, list[dict]]:
    """Launch rows of the 13 Dec blocks the floor block repeats, by block (all campaigns of a block pooled)."""

    found = levers.campaigns(raw)
    return {block: [r for d in found.get(block, []) for r in launches.campaign_rows(d)]
            for block in set(BLOCK_OF.values())}


def node(c: dict, two: bool, key: str) -> float | None:
    """Socket-0 value, or the node total for two-socket launches."""

    a, b = c.get(f"{key}_s0"), c.get(f"{key}_s1")
    if not two:
        return a
    return None if a is None or b is None else a + b


def model_points(raw: Path) -> list[dict]:
    """The 13 Dec model points, as the notebook builds them (launch points of six blocks and the burst block)."""

    camps = levers.campaigns(raw)
    sources = [d for b in ("anchor", "sustained", "mix", "cores", "conc", "pages") for d in camps.get(b, [])]
    points = model.launch_points(sources)
    bursts = sorted(d for d in raw.glob("flat-nocap_burst-2026121[3-9]T*") if (d / "COMPLETED").exists())
    if bursts:
        points += model.burst_points(bursts[0])
    return points


def table(raw: Path, points: list[dict] | None = None) -> list[dict]:
    refs = reference_rows(raw)
    points = model_points(raw) if points is None else points
    out: list[dict] = []
    for directory in floor_campaigns(raw):
        rows = launches.campaign_rows(directory)
        for c in launches.by_config(rows):
            name = c["config"]
            two = "_s01_" in name
            block = BLOCK_OF.get(name.split("_")[0], "")
            ref_list = [r for r in refs.get(block, []) if r["config"] == name]
            ref = next(iter(launches.by_config(ref_list)), {}) if ref_list else {}
            row: dict = dict(campaign=directory.name, config=name, reference_block=block,
                             role="control" if name in CONTROLS else ("node total" if two else "floor"),
                             n=c.get("n", 0), ref_n=ref.get("n", 0))
            if not c.get("n"):
                row["verdict"] = "rejected"
                out.append(row)
                continue
            for prefix, src in (("", c), ("ref_", ref)):
                row[prefix + "useful_gbs"] = src.get("useful_gbs")
                row[prefix + "useful_gbs_min"] = src.get("useful_gbs_min")
                row[prefix + "useful_gbs_max"] = src.get("useful_gbs_max")
                row[prefix + "ctrl_gbs"] = node(src, two, "ctrl")
                row[prefix + "pkg_w"] = node(src, two, "pkg_w")
                row[prefix + "uncore_ghz_s0"] = src.get("uncore_ghz_s0")
                row[prefix + "uncore_ghz_s0_min"] = src.get("uncore_ghz_s0_min")
                row[prefix + "bzy_mhz_s0"] = src.get("bzy_mhz_s0")
                row[prefix + "clip_s0"] = src.get("clip_s0")
                row[prefix + "max_pkg_c"] = src.get("max_pkg_c")
                row[prefix + "kappa"] = src.get("ctrl_per_uncore_ghz")
                if row[prefix + "pkg_w"] and row[prefix + "useful_gbs"]:
                    row[prefix + "pj_per_useful_byte"] = row[prefix + "pkg_w"] / row[prefix + "useful_gbs"] * 1000
            if two:
                row["uncore_ghz_s1"] = c.get("uncore_ghz_s1")
            if row.get("ref_useful_gbs"):
                row["d_useful"] = row["useful_gbs"] / row["ref_useful_gbs"] - 1
            if row.get("ref_ctrl_gbs") and row.get("ctrl_gbs"):
                row["d_ctrl"] = row["ctrl_gbs"] / row["ref_ctrl_gbs"] - 1
            if ref:
                cmp_row = dict(useful_gbs=row["useful_gbs"], useful_gbs_min=row["useful_gbs_min"],
                               useful_gbs_max=row["useful_gbs_max"], ctrl_s0=row["ctrl_gbs"])
                cmp_ref = dict(useful_gbs=row["ref_useful_gbs"], useful_gbs_min=row["ref_useful_gbs_min"],
                               useful_gbs_max=row["ref_useful_gbs_max"], ctrl_s0=row["ref_ctrl_gbs"])
                row["verdict"] = levers.verdict(cmp_row, cmp_ref)
            else:
                row["verdict"] = "no reference"
            # model test: the 13 Dec model forms at this configuration's measured uncore clock (one socket only)
            fam = model.family(next((r for r in rows if r["config"] == name), {}))
            if not two and fam in MODEL_FAMILY and row.get("uncore_ghz_s0") and c.get("ctrl_s0"):
                e = model.estimate(points, MODEL_FAMILY[fam], target=row["uncore_ghz_s0"])
                if e.get("forms"):
                    row["model_lo"], row["model_hi"] = e["lo"], e["hi"]
                    row["model_vs_ctrl"] = ("inside" if e["lo"] <= c["ctrl_s0"] <= e["hi"] else
                                            f"{100 * (c['ctrl_s0'] / (e['lo'] if c['ctrl_s0'] < e['lo'] else e['hi']) - 1):+.1f}%")
            out.append(row)
    return out


def sustained_stability(raw: Path) -> list[dict]:
    """Per floor campaign: the 120 s sustained read's early (seconds 2-22) and late (last 20 s) medians."""

    out = []
    for directory in floor_campaigns(raw):
        record = directory / "records" / "nocap_sustained_read_hbm_random.json"
        perf = launches.sibling(record, ".perf.csv")
        if not record.exists() or perf is None:
            continue
        text = launches.read_text(perf)
        parsed = launches.uncore.parse(text, launches.EVENTS, started="Events enabled" not in text)
        rows = launches.intervals(parsed)
        memory = launches.load_records(record)
        window = launches.steady(rows, kernel=launches.kernel_window(record, memory))
        if not window:
            continue
        t0, t1 = window[0]["start"], window[-1]["end"]
        early = [r for r in window if r["start"] >= t0 and r["end"] <= t0 + 20.0]
        late = [r for r in window if r["start"] >= t1 - 20.0]
        row = dict(campaign=directory.name, seconds=t1 - t0, intervals=len(window))
        for name, part in (("early", early), ("late", late)):
            row[f"{name}_ctrl"] = launches.med([r["ctrl_s0"] for r in part])
            row[f"{name}_uncore_ghz"] = launches.med([r["uncore_ghz_s0"] for r in part])
        if row["early_ctrl"] and row["late_ctrl"]:
            row["late_vs_early"] = row["late_ctrl"] / row["early_ctrl"] - 1
        row["uncore_ghz_min"] = min((r["uncore_ghz_s0"] for r in window if r["uncore_ghz_s0"] is not None), default=None)
        row["uncore_ghz_p05"] = (st.quantiles([r["uncore_ghz_s0"] for r in window if r["uncore_ghz_s0"]], n=20)[0]
                                 if len(window) >= 20 else None)
        out.append(row)
    return out


COLUMNS = ["campaign", "config", "role", "reference_block", "n", "ref_n", "useful_gbs", "useful_gbs_min",
           "useful_gbs_max", "ref_useful_gbs", "ref_useful_gbs_min", "ref_useful_gbs_max", "d_useful", "ctrl_gbs",
           "ref_ctrl_gbs", "d_ctrl", "uncore_ghz_s0", "uncore_ghz_s0_min", "ref_uncore_ghz_s0", "uncore_ghz_s1",
           "bzy_mhz_s0", "ref_bzy_mhz_s0", "pkg_w", "ref_pkg_w", "clip_s0", "ref_clip_s0", "max_pkg_c",
           "ref_max_pkg_c", "kappa", "ref_kappa", "pj_per_useful_byte", "ref_pj_per_useful_byte", "model_lo",
           "model_hi", "model_vs_ctrl", "verdict"]


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--raw", type=Path, default=ROOT / "data" / "raw" / "nocap")
    p.add_argument("--csv", type=Path)
    args = p.parse_args(argv)
    rows = table(args.raw)
    if args.csv:
        with args.csv.open("w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=COLUMNS, extrasaction="ignore")
            w.writeheader()
            w.writerows(rows)

    def f(v, spec=".1f"):
        return "-" if v is None else format(v, spec)

    print("| config | role | n | useful GB/s [range] | 13 Dec | Δ useful | Δ ctrl | uncore GHz (13 Dec) | "
          "core MHz (13 Dec) | pkg W | clip | κ (13 Dec) | model at measured GHz | verdict |")
    print("| --- | --- | ---: | --- | --- | ---: | ---: | --- | --- | ---: | ---: | --- | --- | --- |")
    for r in rows:
        if not r.get("n"):
            print(f"| {r['config']} | {r['role']} | 0 | | | | | | | | | | | rejected |")
            continue
        print(f"| {r['config']} | {r['role']} | {r['n']} | {f(r['useful_gbs'])} [{f(r['useful_gbs_min'])}–"
              f"{f(r['useful_gbs_max'])}] | {f(r.get('ref_useful_gbs'))} | {f(100 * r['d_useful'] if r.get('d_useful') is not None else None, '+.1f')}% | "
              f"{f(100 * r['d_ctrl'] if r.get('d_ctrl') is not None else None, '+.1f')}% | {f(r['uncore_ghz_s0'], '.3f')} "
              f"({f(r.get('ref_uncore_ghz_s0'), '.3f')}) | {f(r['bzy_mhz_s0'], '.0f')} ({f(r.get('ref_bzy_mhz_s0'), '.0f')}) | "
              f"{f(r['pkg_w'])} | {f(100 * r['clip_s0'] if r.get('clip_s0') is not None else None, '.0f')}% | "
              f"{f(r.get('kappa'), '.0f')} ({f(r.get('ref_kappa'), '.0f')}) | "
              f"{f(r.get('model_lo'), '.0f')}–{f(r.get('model_hi'), '.0f')} {r.get('model_vs_ctrl', '')} | {r['verdict']} |")
    for s in sustained_stability(args.raw):
        print(f"\nsustained {s['campaign']}: {s['seconds']:.1f} s, early {f(s['early_ctrl'])} / late {f(s['late_ctrl'])} "
              f"ctrl GB/s ({f(100 * s.get('late_vs_early', 0), '+.2f')}%), uncore early {f(s['early_uncore_ghz'], '.3f')} "
              f"late {f(s['late_uncore_ghz'], '.3f')} min {f(s['uncore_ghz_min'], '.3f')} p05 {f(s.get('uncore_ghz_p05'), '.3f')}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
