# Flat SNC4 sysfs (Xeon Max 9480, 2 sockets x 56 cores, SMT off)

A subset of `/sys/devices/system` captured on the Flat SNC4 node, copied from the capture kept in a sibling
project of this thesis (its `tests/support/captured/snc4-flat/devices/system/`). Only the files
`hwbench.topology.discover` reads are kept:

- `node/{online,possible}`, `node/nodeN/{cpulist,distance,meminfo}` (meminfo is the `MemTotal` line only);
- `cpu/online`, `cpu/cpuN/topology/{physical_package_id,thread_siblings_list}`.

16 NUMA nodes: DDR nodes 0-7 carry the CPUs (node d = cpus 14d..14d+13), HBM nodes 8-15 are CPU-less
(16 GiB each) and HBM 8+k is nearest to DDR k. Use with
`discover(root="tests/fixtures/topology/snc4/node", cpu_root="tests/fixtures/topology/snc4/cpu")`.
