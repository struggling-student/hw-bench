#!/usr/bin/env python3
"""E7c replica of 13 Dec against the capped E7c of 1 Nov, with E7c's own reduction on both sides.

    PYTHONPATH=$PWD/src .venv/bin/python analysis/ceiling/e7c_compare.py data/raw/nocap/flat-nocap_e7c-<UTC>

E7c launches carry about 3.6 s of kernel, too short for the 2 s steady window of ``launches.py``. Both campaigns
are therefore reduced as ``scripts/streamgap_e7c_summary.py`` and ``analysis/nocap/extract_baseline.py`` did:
counters are medians over ``uncore.kernel_phase(parsed, tier, write_cap=None)`` (intervals with at least 0.8 of
the launch's highest read rate, edges dropped), kernel GB/s is the median pass after the first. A launch is accepted
with 0 wrong elements, at least 5 phase intervals and no PCU thermal-limit cycles in its session.
"""
import gzip, json, statistics as st, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "src")); sys.path.insert(0, str(ROOT / "scripts"))
from hwbench import uncore  # noqa: E402
import nocap_check  # noqa: E402

OCT = ROOT / "data/raw/streamgap/flat-streamgap_e7c-20261101T103151Z"


def launch(rec: Path) -> dict:
    r = json.loads(rec.read_text().splitlines()[0])
    perf = rec.with_name(rec.name[:-5] + ".perf.csv.gz")
    parsed = nocap_check.parse_session(gzip.decompress(perf.read_bytes()).decode())
    tier = "ddr" if "_ddr_" in rec.name else "hbm"
    ph = uncore.kernel_phase(parsed, tier, socket="0", write_cap=None)
    th = nocap_check.thermal(parsed, skip_start=0.0, skip_end=0.0)
    rest = sorted(r["times_s"][1:])
    ok = r["wrong"] == 0 and (ph.get("intervals") or 0) >= 5 and th["verified"] and not th["limited"]
    return dict(config=rec.name[:-5].rsplit("_r", 1)[0], kernel=r["bytes_per_iter"] / rest[(len(rest) - 1) // 2] / 1e9,
                ctrl=ph.get("ctrl_gbs"), unc=ph.get("uncore_ghz"), w=ph.get("pkg_w"), clip=ph.get("power_limited"), ok=ok)


def table(d: Path) -> dict:
    out: dict = {}
    for rec in sorted((d / "records").glob("*.json")):
        x = launch(rec)
        out.setdefault(x["config"], []).append(x)
    return out


def main() -> int:
    dec, octo = table(Path(sys.argv[1])), table(OCT)
    print("| config | Oct kernel | Dec kernel [range] | Dec/Oct | Oct ctrl | Dec ctrl | Oct / Dec uncore GHz | Dec W | Dec clip | Dec ctrl/GHz | n Dec |")
    print("| --- | ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for c in dec:
        a = [x for x in dec[c] if x["ok"]]
        b = [x for x in octo.get(c, []) if x["ok"]]
        if not a or not b:
            print(f"| {c} | rejected: Dec {len(a)}/{len(dec[c])}, Oct {len(b)} |")
            continue
        m = lambda xs, k: st.median(x[k] for x in xs)  # noqa: E731
        print(f"| {c} | {m(b, 'kernel'):.1f} | {m(a, 'kernel'):.1f} [{min(x['kernel'] for x in a):.1f}–{max(x['kernel'] for x in a):.1f}] "
              f"| {m(a, 'kernel') / m(b, 'kernel'):.3f} | {m(b, 'ctrl'):.1f} | {m(a, 'ctrl'):.1f} | {m(b, 'unc'):.2f} / {m(a, 'unc'):.2f} "
              f"| {m(a, 'w'):.0f} | {100 * m(a, 'clip'):.0f}% | {m(a, 'ctrl') / m(a, 'unc'):.0f} | {len(a)}/{len(dec[c])} |")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
