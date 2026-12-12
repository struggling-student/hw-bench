# Flat Quadrant sysfs (Xeon Max 9480, 2 sockets x 56 cores, SMT off), reconstructed

Not a capture: rebuilt as a sysfs tree from the Quadrant node's own records.

- CPUs per node, node sizes and the distance matrix: `numactl -H` and `lscpu` in
  `data/raw/nocap/flat-nocap_probe-20261209T111816Z/system/node_state/node_state.txt`
  (4 nodes; DDR 0 = cpus 0-55, DDR 1 = cpus 56-111, CPU-less HBM 2 and 3 of 64 GiB; SMT off, 56 cores per socket).
- The exact `MemTotal` of each node (numactl rounds to MB): `memory_bytes` in
  `data/raw/nocap/flat-nocap_e6-20261209T121515Z/system/topology.json`, written by `hwbench.topology` on the same
  node the same day.
- `cpu/cpuN/topology/physical_package_id` is 0 for cpus 0-55 and 1 for 56-111 (lscpu: 56 cores per socket);
  `thread_siblings_list` is the CPU itself (Thread(s) per core: 1).

Use with `discover(root="tests/fixtures/topology/quadrant/node", cpu_root="tests/fixtures/topology/quadrant/cpu")`.
