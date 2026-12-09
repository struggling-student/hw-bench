"""The context rules, exercised with a fake machine instead of a cluster."""

import pytest

from hwbench.execution import (
    FLAT_NODE,
    Context,
    ExecutionError,
    Guard,
    interference,
    require_cache,
    require_context,
    require_flat,
    short_host,
    snapshot,
)


def machine(host, environ=None, load=0.2, jobs=()):
    return Context(
        hostname=host,
        environ=environ or {},
        loadavg=lambda: (load, load, load),
        jobs_on=lambda node: list(jobs),
        clock=lambda: 1.0,
    )


def test_short_host_drops_domain():
    assert short_host("cresco8-hbm14.portici.enea.it") == "cresco8-hbm14"


def test_cache_requires_slurm_other_node_and_cache_topology():
    ok = machine("cresco8-hbm02", {"SLURM_JOB_ID": "7"})
    info = require_cache(ok, "cache")
    assert info["launch_method"] == "slurm"
    assert info["node"] == "cresco8-hbm02" and info["memory_mode_verified"]
    with pytest.raises(ExecutionError, match="Slurm allocation"):
        require_cache(machine("cresco8-hbm02"), "cache")
    with pytest.raises(ExecutionError, match="Flat-mode node"):
        require_cache(machine(FLAT_NODE, {"SLURM_JOB_ID": "7"}), "cache")
    with pytest.raises(ExecutionError, match="cache topology"):
        require_cache(ok, "flat")


def test_exclusive_allocation_is_labelled():
    ctx = machine("cresco8-hbm02", {"SLURM_JOB_ID": "7", "HW_BENCH_EXCLUSIVE": "1"})
    assert require_cache(ctx, "cache")["launch_method"] == "slurm_exclusive"


def test_flat_requires_the_flat_node_outside_slurm_and_idle():
    info = require_flat(machine(FLAT_NODE), "flat")
    assert info["launch_method"] == "ssh" and info["slurm_job_id"] is None
    assert info["preflight"]["foreign_jobs"] == []
    with pytest.raises(ExecutionError, match="only on"):
        require_flat(machine("cresco8-hbm02"), "flat")
    with pytest.raises(ExecutionError, match="outside Slurm"):
        require_flat(machine(FLAT_NODE, {"SLURM_JOB_ID": "7"}), "flat")
    with pytest.raises(ExecutionError, match="flat topology"):
        require_flat(machine(FLAT_NODE), "cache")
    with pytest.raises(ExecutionError, match="Slurm jobs are placed"):
        require_flat(machine(FLAT_NODE, jobs=["9 someone RUNNING"]), "flat")
    with pytest.raises(ExecutionError, match="not idle"):
        require_flat(machine(FLAT_NODE, load=3.0), "flat")


def test_flat_node_can_be_overridden_by_site_environment():
    ctx = machine("cresco8-hbm09", {"HW_BENCH_FLAT_NODE": "cresco8-hbm09.example"})
    assert require_flat(ctx, "flat")["node"] == "cresco8-hbm09"


def test_require_context_dispatches_and_rejects_unknown_modes():
    assert require_context("flat", "flat", machine(FLAT_NODE))["launch_method"] == "ssh"
    with pytest.raises(ExecutionError):
        require_context("hybrid", "flat", machine(FLAT_NODE))


def test_guard_marks_a_job_that_appears_during_the_run():
    seen = [[], ["12 other RUNNING"]]
    ctx = machine(FLAT_NODE)
    ctx.jobs_on = lambda node: seen.pop(0)
    guard = Guard(ctx)
    guard.start()
    fields = guard.finish()
    assert fields["interference_suspected"] is True
    assert fields["foreign_jobs_before"] == [] and fields["foreign_jobs_after"]
    assert fields["launch_method"] == "ssh"


def test_guard_quiet_run_and_disabled_guard():
    guard = Guard(machine(FLAT_NODE))
    guard.start()
    assert guard.finish()["interference_suspected"] is False
    off = Guard(machine("cresco8-hbm02", {"SLURM_JOB_ID": "1"}), check=False)
    off.start()
    assert off.finish() == {"launch_method": "slurm"}


def test_interference_reasons():
    assert interference({"foreign_jobs": []}, {"foreign_jobs": []}) == []
    assert interference({"foreign_jobs": ["x"]}, {}) == ["foreign_slurm_job"]


# --------------------------------------------------- exclusive allocation of the Flat node
def allocation(jobs=("41 me RUNNING",), host=FLAT_NODE, exclusive="1", load=0.2):
    environ = {"SLURM_JOB_ID": "41"}
    if exclusive is not None:
        environ["HW_BENCH_EXCLUSIVE"] = exclusive
    return machine(host, environ, load=load, jobs=jobs)


def test_flat_runs_in_an_exclusive_allocation_whose_job_is_alone_on_the_node():
    info = require_flat(allocation(), "flat")
    assert info["launch_method"] == "slurm_exclusive"
    assert info["slurm_job_id"] == "41" and info["node"] == FLAT_NODE
    assert info["preflight"]["foreign_jobs"] == [] and info["preflight"]["own_job"] == "41"
    assert require_context("flat", "flat", allocation())["launch_method"] == "slurm_exclusive"


def test_flat_allocation_needs_the_exclusive_flag_and_the_flat_node():
    with pytest.raises(ExecutionError, match="outside Slurm"):
        require_flat(allocation(exclusive=None), "flat")
    with pytest.raises(ExecutionError, match="outside Slurm"):
        require_flat(allocation(exclusive="0"), "flat")
    with pytest.raises(ExecutionError, match="only on"):
        require_flat(allocation(host="cresco8-hbm13"), "flat")
    with pytest.raises(ExecutionError, match="flat topology"):
        require_flat(allocation(), "cache")


def test_flat_allocation_refuses_other_jobs_and_a_missing_own_job():
    with pytest.raises(ExecutionError, match="Slurm jobs are placed"):
        require_flat(allocation(jobs=["41 me RUNNING", "9 someone RUNNING"]), "flat")
    with pytest.raises(ExecutionError, match="Slurm jobs are placed"):
        require_flat(allocation(jobs=["410 someone RUNNING"]), "flat")
    with pytest.raises(ExecutionError, match="does not list the own job"):
        require_flat(allocation(jobs=[]), "flat")
    with pytest.raises(ExecutionError, match="not idle"):
        require_flat(allocation(load=3.0), "flat")


def test_guard_in_the_allocation_ignores_the_own_job_and_sees_others():
    quiet = Guard(allocation())
    quiet.start()
    fields = quiet.finish()
    assert fields["interference_suspected"] is False
    assert fields["foreign_jobs_before"] == [] and fields["launch_method"] == "slurm_exclusive"
    seen = [["41 me RUNNING"], ["41 me RUNNING", "12 other RUNNING"]]
    ctx = allocation()
    ctx.jobs_on = lambda node: seen.pop(0)
    guard = Guard(ctx)
    guard.start()
    fields = guard.finish()
    assert fields["interference_suspected"] is True
    assert fields["foreign_jobs_after"] == ["12 other RUNNING"]


def test_own_job_is_foreign_outside_the_flat_allocation():
    # The SSH path and Cache allocations keep every listed job, as before.
    ssh = snapshot(machine(FLAT_NODE, jobs=["41 me RUNNING"]))
    assert ssh["foreign_jobs"] == ["41 me RUNNING"] and "own_job" not in ssh
    cache = machine("cresco8-hbm13", {"SLURM_JOB_ID": "41", "HW_BENCH_EXCLUSIVE": "1"}, jobs=["41 me RUNNING"])
    assert snapshot(cache)["foreign_jobs"] == ["41 me RUNNING"] and "own_job" not in snapshot(cache)
    assert interference({"foreign_jobs": ["41 me RUNNING"]}, {}, own_job="41") == []
    assert interference({"foreign_jobs": ["41 me RUNNING"]}, {}) == ["foreign_slurm_job"]
