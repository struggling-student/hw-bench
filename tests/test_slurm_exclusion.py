"""Cache submissions exclude Flat; the explicit Flat search pins its own node."""

import re
from pathlib import Path

from hwbench.execution import FLAT_NODE

ROOT = Path(__file__).resolve().parents[1]
SLURM_COMMANDS = re.compile(r"(?<![\w./-])(sbatch|srun|salloc)(?![\w-])")


def logical_lines(path: Path):
    """Shell lines with comments dropped and backslash continuations joined."""

    joined, pending = [], ""
    for raw in path.read_text().splitlines():
        line = raw.rstrip()
        if line.lstrip().startswith("#"):
            continue
        if line.endswith("\\"):
            pending += line[:-1] + " "
            continue
        joined.append(pending + line)
        pending = ""
    return joined


def shell_scripts():
    return sorted(
        p
        for base in ("scripts", "slurm")
        for p in (ROOT / base).iterdir()
        if p.suffix in {".sh", ".sbatch"}
    )


def test_every_sbatch_template_pins_partition_exclusion_and_whole_node():
    templates = sorted((ROOT / "slurm").glob("*.sbatch"))
    assert templates, "no sbatch templates found"
    for template in templates:
        directives = {
            line.split(None, 1)[1].strip()
            for line in template.read_text().splitlines()
            if line.startswith("#SBATCH ")
        }
        if template.name == "bandwidth_search.sbatch":
            text = template.read_text()
            assert '"$(hostname -s)" == "${HW_BENCH_SEARCH_NODE}"' in text
            assert 'HW_BENCH_SEARCH_NODE:?' in text
        elif template.name == "nocap.sbatch":
            # The no-cap campaign pins the Flat node itself and refuses any other host.
            text = template.read_text()
            assert '"$(hostname -s)" == "${HW_BENCH_NOCAP_NODE}"' in text
            assert 'HW_BENCH_NOCAP_NODE:?' in text
            assert f'"${{HW_BENCH_NOCAP_NODE}}" == {FLAT_NODE}' in text
        elif template.name == "two_modes.sbatch":
            # The two-mode campaign runs on both nodes: the node comes only from the private env, the
            # template checks it and names none (the mode check inside the block refuses a wrong node).
            text = template.read_text()
            assert '"$(hostname -s)" == "${HW_BENCH_TWO_MODES_NODE}"' in text
            assert 'HW_BENCH_TWO_MODES_NODE:?' in text and "HW_BENCH_EXCLUSIVE=1" in text
            assert not re.search(r"hbm\d\d", text) and "--nodelist" not in text
            assert {"--nodes=1", "--ntasks=1", "--cpus-per-task=112"} <= directives, template
        else:
            assert f"--exclude={FLAT_NODE}" in directives, template
        assert "--partition=cresco8_hbm" in directives, template
        assert "--exclusive" in directives and "--mem=0" in directives, template


def test_every_slurm_invocation_in_scripts_excludes_the_flat_node():
    found = 0
    for script in shell_scripts():
        for line in logical_lines(script):
            if SLURM_COMMANDS.search(line):
                found += 1
                if script.name == "submit_bandwidth_search.sh":
                    assert '--nodelist="${HW_BENCH_SEARCH_NODE}"' in line
                    assert "--exclusive --mem=0" in line
                    assert "slurm/bandwidth_search.sbatch" in line
                    continue
                if script.name == "submit_two_modes.sh":
                    assert '--nodelist="${NODE}"' in line
                    assert "--exclusive --mem=0" in line and "--cpus-per-task=112" in line
                    assert "slurm/two_modes.sbatch" in line
                    continue
                if script.name == "submit_nocap.sh":
                    assert '--nodelist="${HW_BENCH_NOCAP_NODE}"' in line
                    assert "--exclusive --mem=0" in line
                    assert "slurm/nocap.sbatch" in line
                    continue
                assert f"--exclude={FLAT_NODE}" in line.replace('"', ""), (
                    f"{script.name}: Slurm call without --exclude={FLAT_NODE}: {line}"
                )
    assert found, "expected the cache submission to call sbatch"


def test_flat_path_never_uses_slurm():
    for name in ("flat_campaign.sh", "run_all.sh"):
        for line in logical_lines(ROOT / "scripts" / name):
            assert not SLURM_COMMANDS.search(line), f"{name}: {line}"
    # The shell submit script must send cache work only to the versioned template.
    submit = (ROOT / "scripts/submit_cresco8.sh").read_text()
    assert "slurm/cache_campaign.sbatch" in submit


def test_python_launchers_do_not_submit_jobs():
    for path in list((ROOT / "scripts").glob("*.py")) + list(
        (ROOT / "src/hwbench").glob("*.py")
    ):
        for line in path.read_text().splitlines():
            if line.lstrip().startswith("#"):
                continue
            assert not re.search(r"""["'](sbatch|srun|salloc)["']""", line), (
                f"{path.name}: {line}"
            )


def test_template_and_python_constant_name_the_same_node():
    assert FLAT_NODE == "cresco8-hbm14"
    submit = (ROOT / "scripts/submit_cresco8.sh").read_text()
    assert f'{FLAT_NODE}"' in submit  # literal on the sbatch line and flat default


def test_counter_settings_reach_both_launch_paths():
    """HW_BENCH_CACHE_UNCORE and HW_BENCH_IPMI must be forwarded to the Slurm job and to the Flat tmux run.

    ``--export=ALL`` exports the login shell of the remote side, not the submitting shell, so a
    setting that is not named is silently lost and the campaign would run without counters.
    """

    sbatch_line = next(line for line in logical_lines(ROOT / "scripts/submit_cresco8.sh") if "--export=" in line)
    flat_line = next(line for line in logical_lines(ROOT / "scripts/submit_cresco8.sh") if "INNER=" in line)
    for name in ("HW_BENCH_CACHE_UNCORE", "HW_BENCH_IPMI"):
        assert f"{name}=${{{name}:-}}" in sbatch_line, name
        assert f"{name}=${{{name}:-}}" in flat_line, name
    assert "HW_BENCH_RESUME" in sbatch_line


def test_the_ipmi_logger_is_gated_and_stopped_by_the_one_script_both_paths_run():
    run_all = (ROOT / "scripts/run_all.sh").read_text()
    assert '"${HW_BENCH_IPMI:-}" == 1' in run_all and "hwbench.ipmi log" in run_all and "trap stop_ipmi EXIT" in run_all
    assert "run_all.sh" in (ROOT / "slurm/cache_campaign.sbatch").read_text()
    assert "run_all.sh" in (ROOT / "scripts/flat_campaign.sh").read_text()
