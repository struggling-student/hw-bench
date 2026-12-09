"""Capped E6 vs no-cap E6: steady-state medians per launch (first 2 s and last 0.5 s excluded)."""
import collections, glob, gzip, json, statistics as st, sys

OLD = "data/raw/streamgap/flat-streamgap_e6-20261019T212743Z/records/"
NEW = sys.argv[1].rstrip("/") + "/records/"


def perf(path):
    rows = collections.defaultdict(dict)
    for line in gzip.open(path, "rt"):
        p = line.strip().split(",")
        if len(p) < 6:
            continue
        try:
            t, v = float(p[0]), float(p[3])
        except ValueError:
            continue
        rows[(t, p[1])][p[5] or p[4]] = v
    ts = sorted({k[0] for k in rows})
    end, prev = ts[-1], 0.0
    out = collections.defaultdict(list)
    for t in ts:
        dt, prev = t - prev, t
        if t < 2 or t > end - 0.5:
            continue
        a, b = rows[(t, "S0")], rows[(t, "S1")]
        out["ctrl"].append(((a["hbm_cas_rd"] + a["hbm_cas_wr"]) * 32 + (a["ddr_cas_rd"] + a["ddr_cas_wr"]) * 64) / dt / 1e9)  # HBM CAS 32 B, DDR CAS 64 B
        out["unc0"].append(a["cha_clockticks"] / dt / 1e9)
        out["unc1"].append(b["cha_clockticks"] / dt / 1e9)
        out["w0"].append(a["power/energy-pkg/"] / dt)
        out["w1"].append(b["power/energy-pkg/"] / dt)
        out["dram"].append((a["power/energy-ram/"] + b["power/energy-ram/"]) / dt)
        out["clip"].append(100 * a["unc_p_freq_max_power_cycles"] / a["unc_p_clockticks"])
        out["therm"].append(a["unc_p_freq_max_limit_thermal_cycles"] + b["unc_p_freq_max_limit_thermal_cycles"])
    r = {k: st.median(v) for k, v in out.items()}
    r["therm"] = max(out["therm"])
    return r


def turbo(path):
    try:
        lines = gzip.open(path, "rt").read().splitlines()
    except FileNotFoundError:
        return {}
    bzy, tmp = [], []
    for ln in lines:
        f = ln.split("\t")
        if len(f) > 5 and f[1] == "0" and f[2] == "0":
            try:
                bzy.append(float(f[3])); tmp.append(float(f[4]))
            except ValueError:
                pass
    loaded = [b for b in bzy if b < 2590] or bzy  # intervals under load (idle reads 2600)
    return {"bzy": st.median(loaded) if loaded else None, "tmax": max(tmp) if tmp else None}


def launch(d, label):
    r = json.load(open(d + label + ".json"))
    k = r["bytes_per_iter"] / st.median(r["times_s"]) / 1e9
    return dict(kernel=k, wrong=r["wrong"], **perf(d + label + ".perf.csv.gz"), **turbo(d + label + ".turbostat.txt.gz"))


def fmt(vals, nd=1):
    m = st.median(vals)
    return f"{m:.{nd}f} [{min(vals):.{nd}f}–{max(vals):.{nd}f}]"


rows = []
for tier in ("hbm", "ddr"):
    for init in ("random", "varied", "const", "zero"):
        res = {}
        for tag, d in (("cap", OLD), ("new", NEW)):
            res[tag] = [launch(d, f"e6_read_{tier}_{init}_r{r}") for r in (1, 2, 3)]
        c, n = res["cap"], res["new"]
        ck, nk = [x["kernel"] for x in c], [x["kernel"] for x in n]
        disjoint = max(nk) < min(ck) or min(nk) > max(ck)
        print(f"| {tier.upper()} {init} | {fmt(ck)} | {fmt(nk)} | {st.median(nk)/st.median(ck):.3f}{' (ranges disjoint)' if disjoint else ''} "
              f"| {fmt([x['ctrl'] for x in c])} | {fmt([x['ctrl'] for x in n])} "
              f"| {fmt([x['unc0'] for x in c],2)} | {fmt([x['unc0'] for x in n],2)} "
              f"| {st.median([x['w0'] for x in c]):.0f} / {st.median([x['w0'] for x in n]):.0f} "
              f"| {st.median([x['clip'] for x in c]):.0f} / {st.median([x['clip'] for x in n]):.0f} "
              f"| {st.median([x['unc1'] for x in n]):.2f}, {st.median([x['w1'] for x in n]):.0f} "
              f"| {st.median([x['bzy'] for x in n]):.0f} | {max(x['tmax'] for x in n):.0f} | {max(x['therm'] for x in c + n):.0f} "
              f"| {sum(x['wrong'] for x in n)} |")
