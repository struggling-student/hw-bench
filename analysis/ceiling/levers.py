#!/usr/bin/env python3
"""Lever table of the HBM-ceiling campaign (docs/HBM_CEILING.md, section 3).

    PYTHONPATH=$PWD/src .venv/bin/python analysis/ceiling/levers.py [--raw data/raw/nocap] [--csv OUT] [--md]

One row per configuration of the lever blocks (`mix`, `cores`, `conc`, `heat`, `pages`, `tiers`) and of the anchor
and `sustained`, reduced by ``launches.py`` (medians over the accepted launches): useful and controller GB/s, uncore
GHz, busy core MHz, package W, PCU power-clip share, pJ per useful and per controller byte, and two comparisons:

* ``vs_ref``: against the same block's reference configuration (``REFERENCE``), same day and same launch length;
* ``vs_anchor``: against the opening anchor's 56-core random read (useful GB/s).

Verdict (the rule frozen in section 1b): ``moves`` when useful GB/s is more than 5% above the reference, the launch
ranges do not overlap, and controller GB/s moves the same way by more than 5% (a useful-only gain is
``useful only``; a controller-only gain ``controller only``); ``lower`` when more than 5% below; otherwise ``within 5%``.
All quantities are measured except pJ per byte (derived: package W over GB/s).
"""

from __future__ import annotations

import argparse
import csv
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import launches  # noqa: E402

ROOT = HERE.parents[1]
BLOCKS = ["anchor", "sustained", "mix", "cores", "conc", "heat", "pages", "tiers"]
# Reference configuration of each block (the decision rule's "same-block reference"): a name, or a function of the
# configuration's name. `conc` has no plain read of its own: its 56-, 42- and 28-core variants are compared with the
# `cores` block's close-placed reads of the same core count (same day, same 6 s launches).
REFERENCE = {
    "anchor": "anchor_read_hbm_random",
    "sustained": "nocap_sustained_read_hbm_random",
    "mix": "mix_read_random",
    "cores": "cores_56_close",
    "conc": lambda name: f"cores_{name.split('_')[1]}_close",
    "heat": lambda name: {"heat_28_fma": "heat_28_idle", "heat_28_idle": "heat_28_idle", "heat_56_s1fma": "cores_56_close"}.get(name, "heat_42_idle"),
    "pages": "pages_8g",
    # splits against the 56-core HBM read; the DDR-only controls and the two-socket totals are not one-socket levers
    "tiers": lambda name: "" if ("_ddr_" in name or "_s01_" in name) else "cores_56_close",
}
NO_REFERENCE = {"_ddr_": "control (DDR only)", "_s01_": "two sockets (node total)"}
ANCHOR = "anchor_read_hbm_random"
THRESHOLD = 0.05


def campaigns(raw: Path) -> dict[str, list[Path]]:
    """Every COMPLETED nocap campaign of the ceiling blocks, by block (opening and closing anchor both kept)."""

    out: dict[str, list[Path]] = {}
    for d in sorted(raw.glob("flat-nocap_*-2026121[3-9]T*")):
        block = d.name.split("_", 1)[1].split("-", 1)[0]
        if block in BLOCKS and (d / "COMPLETED").exists():
            out.setdefault(block, []).append(d)
    return out


def reference_for(name: str, base: str, configs: dict) -> str:
    """The block reference with the same data pattern: constants are compared with constants (the data pattern is
    a separate comparison, not a lever)."""

    if "const" in name and "random" in base and base.replace("random", "const") in configs:
        return base.replace("random", "const")
    return base


def verdict(row: dict, ref: dict | None) -> str:
    if not ref or not row.get("useful_gbs") or not ref.get("useful_gbs"):
        return "—"
    d_use = row["useful_gbs"] / ref["useful_gbs"] - 1
    d_ctrl = (row["ctrl_s0"] / ref["ctrl_s0"] - 1) if row.get("ctrl_s0") and ref.get("ctrl_s0") else None
    apart_up = (row.get("useful_gbs_min") or 0) > (ref.get("useful_gbs_max") or float("inf"))
    apart_down = (row.get("useful_gbs_max") or float("inf")) < (ref.get("useful_gbs_min") or 0)
    if d_use > THRESHOLD and apart_up:
        if d_ctrl is not None and d_ctrl > THRESHOLD:
            return "moves"
        return "useful only"
    if d_ctrl is not None and d_ctrl > THRESHOLD and d_use <= THRESHOLD:
        return "controller only"
    if d_use < -THRESHOLD and apart_down:
        return "lower"
    return "within 5%"


def table(raw: Path) -> list[dict]:
    found = campaigns(raw)
    blocks: list[tuple[str, Path, dict]] = []
    known: dict[str, dict] = {}  # first campaign of each configuration name, for cross-block references
    for block in BLOCKS:
        for directory in found.get(block, []):
            configs = {c["config"]: c for c in launches.by_config(launches.campaign_rows(directory))}
            blocks.append((block, directory, configs))
            for name, c in configs.items():
                known.setdefault(name, c)
    anchor_cfg = known.get(ANCHOR)
    rows: list[dict] = []
    for block, directory, configs in blocks:
        rule = REFERENCE.get(block) or ""
        for name, c in configs.items():
            base = rule(name) if callable(rule) else rule
            ref_name = reference_for(name, base, {**known, **configs})
            ref = configs.get(ref_name) or known.get(ref_name)
            if not c.get("n"):
                rows.append(dict(block=block, campaign=directory.name, config=name, n=0, verdict="rejected"))
                continue
            row = dict(block=block, campaign=directory.name, config=name, n=c["n"])
            for key in ("useful_gbs", "useful_gbs_min", "useful_gbs_max", "kernel_gbs", "ctrl_s0", "ctrl_s1",
                        "uncore_ghz_s0", "bzy_mhz_s0", "pkg_w_s0", "pkg_w_s1", "clip_s0", "max_pkg_c",
                        "ctrl_per_uncore_ghz"):
                row[key] = c.get(key)
            node = "_s01_" in name  # two-socket launches: both packages over the node's bytes
            watts = (c.get("pkg_w_s0") or 0) + ((c.get("pkg_w_s1") or 0) if node else 0)
            ctrl = (c.get("ctrl_s0") or 0) + ((c.get("ctrl_s1") or 0) if node else 0)
            if watts and c.get("useful_gbs"):
                row["pj_per_useful_byte"] = watts / c["useful_gbs"] * 1000
            if watts and ctrl:
                row["pj_per_ctrl_byte"] = watts / ctrl * 1000
            row["reference"] = ref_name
            if ref and ref.get("useful_gbs") and c.get("useful_gbs"):
                row["vs_ref"] = c["useful_gbs"] / ref["useful_gbs"] - 1
                if ref.get("ctrl_s0") and c.get("ctrl_s0"):
                    row["ctrl_vs_ref"] = c["ctrl_s0"] / ref["ctrl_s0"] - 1
            if not base:
                row["verdict"] = next((v for k, v in NO_REFERENCE.items() if k in name), "no reference")
            else:
                row["verdict"] = "reference" if name == ref_name else (verdict(c, ref) if ref else "no reference yet")
            if base and anchor_cfg and anchor_cfg.get("useful_gbs") and c.get("useful_gbs"):
                row["vs_anchor"] = c["useful_gbs"] / anchor_cfg["useful_gbs"] - 1
            rows.append(row)
    return rows


COLUMNS = ["block", "campaign", "config", "n", "useful_gbs", "useful_gbs_min", "useful_gbs_max", "kernel_gbs",
           "ctrl_s0", "ctrl_s1", "uncore_ghz_s0", "bzy_mhz_s0", "pkg_w_s0", "pkg_w_s1", "clip_s0", "max_pkg_c",
           "ctrl_per_uncore_ghz", "pj_per_useful_byte", "pj_per_ctrl_byte", "reference", "vs_ref", "ctrl_vs_ref",
           "vs_anchor", "verdict"]


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--raw", type=Path, default=ROOT / "data/raw/nocap")
    p.add_argument("--csv", type=Path)
    args = p.parse_args(argv)
    rows = table(args.raw)
    if args.csv:
        with args.csv.open("w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=COLUMNS, extrasaction="ignore")
            w.writeheader()
            w.writerows(rows)

    def f(v, spec, scale=1.0):
        return "—" if v is None else format(v * scale, spec)

    print("| block | config | useful GB/s | ctrl GB/s | uncore GHz | core MHz | pkg W | clip | pJ/useful B | "
          "Δ vs block ref | Δ vs anchor | verdict |")
    print("| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |")
    for r in rows:
        print(f"| {r['block']} | {r['config']} | {f(r.get('useful_gbs'), '.1f')} | {f(r.get('ctrl_s0'), '.1f')} | "
              f"{f(r.get('uncore_ghz_s0'), '.2f')} | {f(r.get('bzy_mhz_s0'), '.0f')} | {f(r.get('pkg_w_s0'), '.0f')} | "
              f"{f(r.get('clip_s0'), '.0f', 100)}% | {f(r.get('pj_per_useful_byte'), '.0f')} | "
              f"{f(r.get('vs_ref'), '+.1f', 100)}% | {f(r.get('vs_anchor'), '+.1f', 100)}% | {r['verdict']} |")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
