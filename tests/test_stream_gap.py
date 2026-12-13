"""benchmarks/streamgap/stream_gap.c: the options added for the HBM ceiling campaign.

Source-level checks run everywhere. The execution checks build the kernel with the campaign's
build line and run small cases; they need an x86-64 host with AVX-512 and gcc, and are skipped
elsewhere. Without pytest, ``python3 tests/test_stream_gap.py`` runs every check with the standard
library only (STREAM_GAP_SOURCE points it to the source when the file is not in its checkout).
"""

import json
import math
import os
import platform
import re
import shutil
import subprocess
import tempfile
import time
from pathlib import Path

try:
    import pytest
except ImportError:  # the stand-alone runner at the end needs only the standard library
    pytest = None

ROOT = Path(__file__).resolve().parents[1]
SOURCE_PATH = Path(os.environ.get("STREAM_GAP_SOURCE", str(ROOT / "benchmarks" / "streamgap" / "stream_gap.c")))
SOURCE = SOURCE_PATH.read_text()
BUILD = ["gcc", "-O3", "-march=sapphirerapids", "-fopenmp", "-std=gnu11", "-Wall", "-Wextra"]
THREADS = 2
SMALL = 262144  # doubles: 2 MiB per array, at most 10 MiB for any case below

# The fields of earlier versions, in order; every new field comes after them.
OLD_HEAD = ["label", "kernel", "variant", "store", "pf_lines", "pf_hint", "init", "elements", "threads", "ntimes",
            "anon_huge_kb", "wrong", "bytes_per_iter", "best_gbs", "median_gbs", "first_gbs"]
OLD_MIX = OLD_HEAD + ["reads", "unroll", "width", "pad_lines", "times_s"]
OLD_PLAIN = OLD_HEAD + ["times_s"]
APPENDED = ["epoch0", "starts_s", "omp_wait_policy", "thp", "pid"]


class Skip(Exception):
    pass


def skip(reason):
    if pytest is not None:
        pytest.skip(reason)
    raise Skip(reason)


def cpu_flags():
    try:
        text = Path("/proc/cpuinfo").read_text()
    except OSError:
        return set()
    line = next((l for l in text.splitlines() if l.startswith("flags")), "")
    return set(line.split(":", 1)[-1].split())


def can_execute():
    return platform.machine() == "x86_64" and "avx512f" in cpu_flags() and shutil.which("gcc") is not None


# ---------------------------------------------------------------- source-level checks


def test_new_options_are_parsed_pairwise():
    for flag in ("--seconds", "--start-at", "--burst", "--thp", "--streams", "--spin", "--out"):
        assert f'!strcmp(k, "{flag}")' in SOURCE, flag
    for flag in ("--kernel", "--variant", "--store", "--label", "--elements", "--ntimes", "--pf", "--hint",
                 "--init", "--reads", "--unroll", "--width", "--pad"):
        assert f'!strcmp(k, "{flag}")' in SOURCE, flag
    assert "for (int i = 1; i + 1 < argc; i += 2)" in SOURCE
    assert 'fprintf(stderr, "unknown option %s\\n", k); return 2;' in SOURCE


def test_defaults_keep_the_old_behaviour():
    assert 'const char *kernel = "triad", *variant = "u4", *store = "nt", *label = "run", *init = "const";' in SOURCE
    assert "size_t elements = 160000000, pf = 0;" in SOURCE
    assert "int ntimes = 100, hint = 0, reads = 2, unroll = 8, width = 512, streams = 1;" in SOURCE
    assert "static int g_thp = -1;" in SOURCE
    assert "static struct Plan P = {100, 0, 0, 0, 0, 0};" in SOURCE
    # The fixed count is the old loop; --ntimes < 3 is still refused when it sets the count.
    assert "for (int it = 0; it < P.ntimes; ++it) one_pass(r, f, ctx, 0);" in SOURCE
    assert "if (mode < 0 || (counted && ntimes < 3)) return 2;" in SOURCE


def test_old_fields_keep_their_names_and_order():
    head = ('"{\\"label\\":\\"%s\\",\\"kernel\\":\\"%s\\",\\"variant\\":\\"%s\\",\\"store\\":\\"%s\\",\\"pf_lines\\":%zu,"\n'
            '         "\\"pf_hint\\":%d,\\"init\\":\\"%s\\",\\"elements\\":%zu,\\"threads\\":%d,\\"ntimes\\":%d,'
            '\\"anon_huge_kb\\":%ld,"\n'
            '         "\\"wrong\\":%zu,\\"bytes_per_iter\\":%.0f,\\"best_gbs\\":%.2f,\\"median_gbs\\":%.2f,"\n'
            '         "\\"first_gbs\\":%.2f,%s\\"times_s\\":["')
    assert head in SOURCE
    assert '"\\"reads\\":%d,\\"unroll\\":%d,\\"width\\":%d,\\"pad_lines\\":%zu,"' in SOURCE
    # The default read is still variant p8 over read_pass; the median index is the old one.
    assert 'char variant[64] = "p8"' in SOURCE
    assert "static double rd_512_s1(const double *p, size_t n, size_t pfd) {\n  (void)pfd;\n  return read_pass(p, n);" in SOURCE
    assert "per_iter / sorted[k / 2] / 1e9" in SOURCE and "const int k = ntimes > 1 ? ntimes - 1 : 1;" in SOURCE


def test_mix_table_is_untouched_and_write_only_has_its_own():
    assert "static const mix_fn MIX_TABLE[2][2][5][4] = {{MIX_UROWS(512, reg), MIX_UROWS(512, nt)}," in SOURCE
    assert "static const mix_fn MIX0_TABLE[2][2][5]" in SOURCE
    assert ("reads ? MIX_TABLE[width == 256][nt][ui][reads - 1] : MIX0_TABLE[width == 256][nt][ui]") in SOURCE
    assert "wrong += arr[0][i] != 3.0;" in SOURCE


def test_read_variants_cover_width_streams_and_prefetch():
    assert "static const read_fn READ_TABLE[2][4][3]" in SOURCE
    # Every [width][streams] cell has a prefetch-free function and an L1 and an L2 prefetch one.
    for w in (512, 256):
        assert f"READ_PF({w}, 1) READ_PF({w}, 2) READ_PF({w}, 4) READ_PF({w}, 8)" in SOURCE
        for s in (1, 2, 4, 8):
            if (w, s) != (512, 1):
                assert f"READK(rd_{w}_s{s}, {w}, {s}, 0, PF0)" in SOURCE, (w, s)
            assert f"READ_ROW({w}, {s})" in SOURCE
    # Prefetch-free functions are chosen outside the loop; one prefetch per line loaded.
    assert "READ_TABLE[width == 256][si][pf ? 1 + (hint == 1) : 0]" in SOURCE
    assert "_mm_prefetch((const char *)(r + (pfd + u) * LINE), HINT);" in SOURCE
    assert "const size_t unit = 64 * (size_t)streams;" in SOURCE


def test_time_controls():
    assert "clock_nanosleep(CLOCK_REALTIME, TIMER_ABSTIME, &ts, 0)" in SOURCE
    assert "clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &end, 0)" in SOURCE
    assert "while (r->n < 3 || timed < P.seconds)" in SOURCE
    # The idle period is a sleep of the master outside any parallel region, before every ON period.
    plan = SOURCE[SOURCE.index("static void run_plan("):SOURCE.index("static void free_run(")]
    assert "#pragma omp" not in plan and plan.index("sleep_for(P.off)") < plan.index("one_pass(r, f, ctx, c)")


def test_thp_advice_is_given_before_the_first_touch():
    grab = SOURCE[SOURCE.index("static double *grab("):SOURCE.index("static int cmp(")]
    assert "madvise(p, bytes, g_thp ? MADV_HUGEPAGE : MADV_NOHUGEPAGE)" in grab and "if (g_thp >= 0" in grab


def test_spin_kernels():
    assert "_tpause(0 /* C0.2 */, __rdtsc() + 100000);" in SOURCE
    assert '#define WAITPKG_FN __attribute__((target("waitpkg")))' in SOURCE
    fma = SOURCE[SOURCE.index("#define FMA12"):SOURCE.index("static unsigned long long spin_fma(")]
    assert len(re.findall(r"x\d+ = _mm512_fmadd_pd\(x\d+, m, c\);", fma)) == 12


def test_record_is_written_once():
    assert "fwrite(jbuf, 1, jlen, f);" in SOURCE and "open_memstream(&jbuf, &jlen)" in SOURCE
    assert not re.search(r"(?<![a-z])printf\(", SOURCE)


def test_campaign_build_line_is_the_one_tested():
    scripts = [ROOT / "scripts" / name for name in ("nocap_campaign.sh", "streamgap_e6.sh", "streamgap_e7c.sh")]
    if not all(p.exists() for p in scripts):
        skip("campaign scripts not in this checkout")
    for path in scripts:
        assert "gcc -O3 -march=sapphirerapids -fopenmp -std=gnu11 -Wall -Wextra -o" in path.read_text(), path


# ---------------------------------------------------------------- execution checks


def build(directory):
    binary = Path(directory) / "stream_gap"
    done = subprocess.run(BUILD + ["-o", str(binary), str(SOURCE_PATH)], capture_output=True, text=True)
    assert done.returncode == 0, done.stderr
    assert done.stderr.strip() == "", "the build line must give no warnings:\n" + done.stderr
    return binary


def run(binary, *args, env=None, code=0):
    environment = dict(os.environ, OMP_NUM_THREADS=str(THREADS))
    environment.update(env or {})
    proc = subprocess.Popen([str(binary)] + [str(a) for a in args], stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                            text=True, env=environment)
    out, err = proc.communicate(timeout=30)
    assert proc.returncode == code, (args, proc.returncode, err)
    if code:
        return None
    record = json.loads(out)
    record["_order"] = [key for key, _ in json.loads(out, object_pairs_hook=lambda pairs: pairs)]
    assert out.count("\n") == 1 and record["pid"] == proc.pid
    assert record["wrong"] == 0, (args, record)
    return record


def check_timeline(r):
    assert len(r["times_s"]) == len(r["starts_s"]) == r["ntimes"]
    assert r["starts_s"][0] == 0 and all(b >= a for a, b in zip(r["starts_s"], r["starts_s"][1:]))
    assert abs(r["epoch0"] - time.time()) < 60


def test_existing_invocations_keep_their_fields(binary):
    cases = [(["--kernel", "read", "--init", "const", "--ntimes", "4"], OLD_PLAIN, ["width", "streams"], "p8"),
             (["--kernel", "mix", "--width", "512", "--store", "nt", "--unroll", "8", "--reads", "2", "--pad", "0"],
              OLD_MIX, [], "w512u8k2"),
             (["--kernel", "triad", "--variant", "u4", "--store", "nt", "--init", "varied"], OLD_PLAIN, [], "u4"),
             (["--kernel", "copy", "--variant", "u1", "--store", "reg", "--pf", "0"], OLD_PLAIN, [], "u1"),
             (["--kernel", "triad", "--variant", "plain", "--store", "reg"], OLD_PLAIN, [], "plain")]
    for args, head, tail, variant in cases:
        ntimes = [] if "--ntimes" in args else ["--ntimes", "3"]
        r = run(binary, *args, *ntimes, "--elements", SMALL)
        assert r["_order"] == head + APPENDED + tail, args
        assert r["variant"] == variant and r["thp"] == -1 and r["ntimes"] == int((ntimes or args)[-1])
        check_timeline(r)


def test_seconds_mode(binary):
    for args in (["--kernel", "read"], ["--kernel", "mix", "--reads", "1"], ["--kernel", "triad"]):
        r = run(binary, *args, "--elements", SMALL, "--seconds", 0.3, "--ntimes", 1)
        # The printed durations are rounded to the microsecond.
        assert r["seconds"] == 0.3 and r["ntimes"] >= 3 and sum(r["times_s"]) >= 0.3 - 5e-7 * r["ntimes"], args
        assert sum(r["times_s"]) < 0.3 + 5 * max(r["times_s"]) + 0.05
        check_timeline(r)
    few = run(binary, "--kernel", "read", "--elements", SMALL, "--seconds", 1e-9)
    assert few["ntimes"] == 3


def test_start_at(binary):
    target = time.time() + 0.4
    r = run(binary, "--kernel", "read", "--elements", SMALL, "--ntimes", 3, "--start-at", f"{target:.6f}")
    assert r["start_at"] == round(target, 6) and "late_start_s" not in r
    assert target - 0.002 <= r["epoch0"] < target + 0.2
    late = run(binary, "--kernel", "mix", "--reads", 2, "--elements", SMALL, "--ntimes", 3,
               "--start-at", f"{time.time() - 5:.6f}")
    assert 4.5 < late["late_start_s"] < 30


def test_bursts(binary):
    on, off, n = 0.1, 0.15, 3
    for args in (["--kernel", "read"], ["--kernel", "mix", "--reads", 0], ["--kernel", "mix", "--reads", 2]):
        target = time.time() + 0.3
        r = run(binary, *args, "--elements", SMALL, "--burst", f"{on},{off},{n}", "--start-at", f"{target:.6f}",
                "--seconds", 5, env={"OMP_WAIT_POLICY": "passive"})
        assert r["burst"] == {"on_s": on, "off_s": off, "cycles": n} and "seconds" not in r
        assert r["omp_wait_policy"] == "passive"
        check_timeline(r)
        cycles, starts, times = r["cycle"], r["starts_s"], r["times_s"]
        assert sorted(set(cycles)) == list(range(n)) and cycles == sorted(cycles)
        order = r["_order"]
        assert order.index("cycle") == order.index("burst") + 1 > order.index("pid")
        # The first cycle starts with an idle period: the first pass begins OFF after the common start.
        assert off - 0.005 < r["epoch0"] - target < off + 0.1
        for c in range(n):
            idx = [i for i, k in enumerate(cycles) if k == c]
            busy = starts[idx[-1]] + times[idx[-1]] - starts[idx[0]]
            assert on - 0.001 <= busy < on + 5 * max(times) + 0.02, c
            if c:
                gap = starts[idx[0]] - (starts[idx[0] - 1] + times[idx[0] - 1])
                assert off - 0.005 < gap < off + 0.05, c


def test_write_only_mix(binary):
    for width in (512, 256):
        for store in ("reg", "nt"):
            for unroll in (1, 2, 4, 8, 16):
                r = run(binary, "--kernel", "mix", "--reads", 0, "--width", width, "--store", store, "--unroll", unroll,
                        "--elements", SMALL + 123, "--ntimes", 3)
                assert r["variant"] == f"w{width}u{unroll}k0" and r["reads"] == 0 and r["store"] == store
                assert r["bytes_per_iter"] == 8 * r["elements"] and r["elements"] % (16 * 8) == 0
    for init in ("varied", "random", "zero"):
        run(binary, "--kernel", "mix", "--reads", 0, "--init", init, "--elements", SMALL, "--ntimes", 3)


def test_read_width_prefetch_streams(binary):
    for width in (512, 256):
        for streams in (1, 2, 4, 8):
            for pf, hint in ((0, 0), (32, 0), (8, 1)):
                for init in ("const", "random"):
                    args = ["--kernel", "read", "--width", width, "--streams", streams, "--init", init,
                            "--elements", SMALL + 777, "--ntimes", 3]
                    if pf:
                        args += ["--pf", pf, "--hint", hint]
                    r = run(binary, *args)
                    want = "p8" + ("w256" if width == 256 else "") + (f"s{streams}" if streams > 1 else "")
                    want += f"pf{pf}h{hint}" if pf else ""
                    assert r["variant"] == want and r["width"] == width and r["streams"] == streams
                    assert (r["pf_lines"], r["pf_hint"]) == (pf, hint)
                    assert r["elements"] % (64 * streams * r["threads"]) == 0
                    assert r["bytes_per_iter"] == 8 * r["elements"]


def test_thp_is_recorded_and_applied(binary):
    on = run(binary, "--kernel", "read", "--elements", 4 * SMALL, "--ntimes", 3, "--thp", 1)
    off = run(binary, "--kernel", "read", "--elements", 4 * SMALL, "--ntimes", 3, "--thp", 0)
    assert (on["thp"], off["thp"]) == (1, 0)
    if on["anon_huge_kb"] > 0:  # THP not disabled system-wide
        assert off["anon_huge_kb"] < on["anon_huge_kb"]


def test_spin(binary):
    kinds = ["pause", "fma"] + (["tpause"] if "waitpkg" in cpu_flags() else [])
    for kind in kinds:
        r = run(binary, "--kernel", "spin", "--spin", kind, "--seconds", 0.2, "--label", f"spin_{kind}")
        assert (r["label"], r["kernel"], r["spin"], r["threads"], r["seconds"]) == (f"spin_{kind}", "spin", kind,
                                                                                    THREADS, 0.2)
        assert len(r["iterations_per_thread"]) == THREADS and all(n > 0 for n in r["iterations_per_thread"])
        assert r["iterations"] == sum(r["iterations_per_thread"])
        assert 0.2 <= r["elapsed_s"] < 0.5 and math.isfinite(r["checksum"])
        assert r["checksum"] > 0 if kind == "fma" else r["checksum"] == 0
    target = time.time() + 0.3
    r = run(binary, "--kernel", "spin", "--spin", "pause", "--seconds", 0.1, "--start-at", f"{target:.6f}")
    assert target - 0.002 <= r["epoch0"] < target + 0.1 and "late_start_s" not in r


def test_out_file(binary):
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "r.json"
        environment = dict(os.environ, OMP_NUM_THREADS=str(THREADS))
        done = subprocess.run([str(binary), "--kernel", "read", "--elements", str(SMALL), "--ntimes", "3",
                               "--out", str(path)], capture_output=True, text=True, env=environment)
        assert done.returncode == 0 and done.stdout == ""
        text = path.read_text()
        assert text.count("\n") == 1 and json.loads(text)["wrong"] == 0
        done = subprocess.run([str(binary), "--kernel", "spin", "--seconds", "0.05", "--out", str(path)],
                              capture_output=True, text=True, env=environment)
        assert done.returncode == 0 and done.stdout == "" and json.loads(path.read_text())["kernel"] == "spin"


def test_bad_options_are_refused(binary):
    for args in (["--bogus", "1"], ["--kernel", "read", "--streams", "3"], ["--kernel", "read", "--width", "128"],
                 ["--kernel", "read", "--pf", "8", "--hint", "2"], ["--kernel", "mix", "--reads", "5"],
                 ["--kernel", "mix", "--reads", "-1"], ["--kernel", "spin"], ["--kernel", "spin", "--spin", "x",
                                                                              "--seconds", "1"],
                 ["--burst", "1,1"], ["--burst", "0,1,2"], ["--thp", "2"], ["--ntimes", "2"]):
        run(binary, *args, "--elements", SMALL, code=2)


EXECUTION = [test_existing_invocations_keep_their_fields, test_seconds_mode, test_start_at, test_bursts,
             test_write_only_mix, test_read_width_prefetch_streams, test_thp_is_recorded_and_applied, test_spin,
             test_out_file, test_bad_options_are_refused]

if pytest is not None:

    @pytest.fixture(scope="module")
    def binary(tmp_path_factory):
        if not can_execute():
            pytest.skip("needs an x86-64 host with AVX-512 and gcc")
        return build(tmp_path_factory.mktemp("stream_gap"))


if __name__ == "__main__":
    import inspect

    failed = 0
    with tempfile.TemporaryDirectory() as scratch:
        exe = build(scratch) if can_execute() else None
        for name, test in list(globals().items()):
            if not name.startswith("test_") or not callable(test):
                continue
            needs = "binary" in inspect.signature(test).parameters
            try:
                if needs and exe is None:
                    raise Skip("needs an x86-64 host with AVX-512 and gcc")
                test(exe) if needs else test()
                print("PASS", name)
            except Skip as reason:
                print("SKIP", name, reason)
            except Exception as error:  # report every failure, then exit non-zero
                failed += 1
                print("FAIL", name, repr(error)[:2000])
    raise SystemExit(1 if failed else 0)
