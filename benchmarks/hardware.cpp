// Duration-based kernels. All participants measure work over a shared clock
// window.
#include <algorithm>
#include <asm/prctl.h>
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <fcntl.h>
#include <filesystem>
#include <fstream>
#include <immintrin.h>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <omp.h>
#include <random>
#include <stdexcept>
#include <string>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <thread>
#include <time.h>
#include <unistd.h>
#include <vector>

namespace fs = std::filesystem;
std::uint64_t clock_ns() {
  timespec t{};
  clock_gettime(CLOCK_MONOTONIC, &t);
  return t.tv_sec * 1000000000ULL + t.tv_nsec;
}
std::uint64_t window(int rep, double seconds) {
  const char *directory = std::getenv("HWBENCH_SYNC_DIR");
  if (!directory)
    return clock_ns();
  fs::path root(directory);
  fs::create_directories(root);
  int id = std::stoi(std::getenv("HWBENCH_PARTICIPANT"));
  int count = std::stoi(std::getenv("HWBENCH_PARTICIPANTS"));
  std::string prefix = "rep" + std::to_string(rep);
  std::ofstream(root / (prefix + "-ready" + std::to_string(id))).put('1');
  auto startfile = root / (prefix + "-start");
  auto timeout = clock_ns() + 120000000000ULL;
  if (id == 0) {
    for (;;) {
      bool ready = true;
      for (int i = 0; i < count; ++i)
        ready &= fs::exists(root / (prefix + "-ready" + std::to_string(i)));
      if (ready)
        break;
      if (clock_ns() > timeout)
        throw std::runtime_error("participant readiness timeout");
      std::this_thread::sleep_for(std::chrono::milliseconds(2));
    }
    auto tmp = root / (prefix + "-tmp");
    {
      std::ofstream out(tmp);
      out << clock_ns() + 250000000ULL;
    }
    fs::rename(tmp, startfile);
  }
  while (!fs::exists(startfile)) {
    if (clock_ns() > timeout)
      throw std::runtime_error("shared window timeout");
    std::this_thread::sleep_for(std::chrono::milliseconds(2));
  }
  std::uint64_t start;
  std::ifstream(startfile) >> start;
  while (clock_ns() < start)
    std::this_thread::sleep_for(std::chrono::microseconds(20));
  (void)seconds;
  return start;
}

// Optional control of a privileged system-wide `perf stat -D -1 --control` session
// (src/hwbench/uncore.py). When HWBENCH_PERF_CTL and HWBENCH_PERF_ACK name its FIFOs the
// counters are enabled once before the warm-up and disabled once after the last sample.
// Enabling is slow and staggered (perf enables hundreds of uncore events one by one), so
// nothing is timed around it; disabling takes a few milliseconds, and its clock time is
// what places perf's intervals on CLOCK_MONOTONIC. In a synchronized group only
// participant 0 controls the session.
class PerfControl {
  int ctl_ = -1, ack_ = -1;
  void send(const char *command) {
    if (::write(ctl_, command, std::strlen(command)) < 0)
      throw std::runtime_error("perf control write failed");
    char c = 0;
    do {
      if (::read(ack_, &c, 1) != 1)
        throw std::runtime_error("perf control ack failed");
    } while (c != '\n');
  }

public:
  std::uint64_t disable_sent_ns = 0, disable_ack_ns = 0;
  PerfControl() {
    const char *ctl = std::getenv("HWBENCH_PERF_CTL"), *ack = std::getenv("HWBENCH_PERF_ACK");
    const char *participant = std::getenv("HWBENCH_PARTICIPANT");
    if (!ctl || !ack || !*ctl || (participant && std::string(participant) != "0"))
      return;
    ctl_ = ::open(ctl, O_WRONLY);
    ack_ = ::open(ack, O_RDONLY);
    if (ctl_ < 0 || ack_ < 0)
      throw std::runtime_error("cannot open the perf control FIFOs");
  }
  bool active() const { return ctl_ >= 0; }
  void enable() {
    if (active())
      send("enable\n");
  }
  void disable() {
    if (!active())
      return;
    disable_sent_ns = clock_ns();
    send("disable\n");
    disable_ack_ns = clock_ns();
  }
  ~PerfControl() {
    if (ctl_ >= 0)
      close(ctl_);
    if (ack_ >= 0)
      close(ack_);
  }
};


// ---------------------------------------------------------------------------
// Self-monitoring: user-mode core cycles, instructions, reference cycles,
// EXE.AMX_BUSY and the DRAM traffic of each OpenMP thread via perf_event_open.
// All are permitted at kernel.perf_event_paranoid=2 because they are per-thread
// and exclude the kernel. Encodings follow Intel's Sapphire Rapids perfmon
// tables (EXE.AMX_BUSY = event 0xB7 umask 0x02).
//
// The two offcore-response (OCR) events are traffic counters measured per core:
//   reads   OCR.READS_TO_CORE.DRAM       event 0x2A umask 0x01, mask 0x73C000477
//   writes  OCR.WRITE_ESTIMATE.MEMORY    event 0x2B umask 0x01, mask 0xFBFF80822
// Each counts 64-byte lines.  benchmarks/probe_counters.cpp validated them on this
// node against known traffic: a 1 GiB read pass counts 0.996 lines per line read,
// a store or non-temporal-store pass 1.00 write lines per line, and Triad 0.64 read
// and 0.33 write lines per array line (reads and writes of Triad: 2 and 1 of 3).
// They do not tell DDR from HBM, which the NUMA binding already does.
#ifndef SYS_perf_event_open
#define SYS_perf_event_open 298
#endif
struct PerfAttr {
  std::uint32_t type, size;
  std::uint64_t config, sample_period, sample_type, read_format, flags;
  std::uint32_t wakeup_events, bp_type;
  std::uint64_t config1, config2;
};
static_assert(sizeof(PerfAttr) == 72);
int perf_open(std::uint32_t type, std::uint64_t config, std::uint64_t config1 = 0) {
  PerfAttr a{};
  a.type = type;
  a.size = sizeof(a);
  a.config = config;
  a.config1 = config1;
  a.read_format = 3; // total time enabled | total time running
  a.flags = (1ULL << 5) | (1ULL << 6); // exclude kernel, exclude hypervisor
  return static_cast<int>(syscall(SYS_perf_event_open, &a, 0, -1, -1, 0));
}
struct CounterReading {
  bool ok = false;
  double cycles = 0, amx_busy = 0, scale = 1;
  // -1 when the event could not be opened or read.
  double instructions = -1, ref_cycles = -1, dram_read_lines = -1, dram_write_lines = -1;
  int threads = 0;
};
class Counters {
  std::vector<int> cycles_, amx_, instructions_, ref_cycles_, dram_reads_, dram_writes_;
  bool ok_ = false;

  // Sum of a per-thread event, scaled for multiplexing; -1 unless every thread read.
  static double total(const std::vector<int> &fds) {
    double sum = 0;
    for (int fd : fds) {
      std::uint64_t v[3];
      if (fd < 0 || ::read(fd, v, sizeof v) != sizeof v || v[2] == 0)
        return -1;
      sum += double(v[0]) * double(v[1]) / double(v[2]);
    }
    return sum;
  }

public:
  void open(int workers) {
    for (auto *fds : {&cycles_, &amx_, &instructions_, &ref_cycles_, &dram_reads_, &dram_writes_})
      fds->assign(workers, -1);
#pragma omp parallel num_threads(workers)
    {
      int t = omp_get_thread_num();
      if (t < workers) {
        cycles_[t] = perf_open(0 /*PERF_TYPE_HARDWARE*/, 0 /*CPU_CYCLES*/);
        amx_[t] = perf_open(4 /*PERF_TYPE_RAW*/, 0x02B7);
        instructions_[t] = perf_open(0, 1 /*INSTRUCTIONS*/);
        ref_cycles_[t] = perf_open(0, 9 /*REF_CPU_CYCLES*/);
        dram_reads_[t] = perf_open(4, 0x012A, 0x73C000477ULL);
        dram_writes_[t] = perf_open(4, 0x012B, 0xFBFF80822ULL);
      }
    }
    ok_ = true;
    for (int fd : cycles_)
      ok_ &= fd >= 0;
  }
  CounterReading read() const {
    CounterReading r;
    if (!ok_)
      return r;
    r.ok = true;
    r.threads = static_cast<int>(cycles_.size());
    bool amx_ok = true;
    for (std::size_t t = 0; t < cycles_.size(); ++t) {
      std::uint64_t v[3];
      if (::read(cycles_[t], v, sizeof v) != sizeof v || v[2] == 0) {
        r.ok = false;
        return r;
      }
      r.scale = std::min(r.scale, double(v[2]) / double(std::max<std::uint64_t>(v[1], 1)));
      r.cycles += double(v[0]) * double(v[1]) / double(v[2]);
      if (amx_[t] >= 0 && ::read(amx_[t], v, sizeof v) == sizeof v && v[2] > 0)
        r.amx_busy += double(v[0]) * double(v[1]) / double(v[2]);
      else
        amx_ok = false;
    }
    if (!amx_ok)
      r.amx_busy = -1;
    r.instructions = total(instructions_);
    r.ref_cycles = total(ref_cycles_);
    r.dram_read_lines = total(dram_reads_);
    r.dram_write_lines = total(dram_writes_);
    return r;
  }
  ~Counters() {
    for (auto *fds : {&cycles_, &amx_, &instructions_, &ref_cycles_, &dram_reads_, &dram_writes_})
      for (int fd : *fds)
        if (fd >= 0)
          close(fd);
  }
};

// Transparent huge pages of the data arrays (--thp). default: the kernel's system
// setting, except that --hugepages asks for them as it always has; on: MADV_HUGEPAGE;
// off: MADV_NOHUGEPAGE. The advice is given before the first touch, so it decides the
// page size of the faults that place the data. Failed advice is counted and reported.
enum Thp { THP_DEFAULT, THP_ON, THP_OFF, THP_INVALID };
std::atomic<int> thp_madvise_failures{0};

// Page-aligned allocation with optional transparent huge pages. Without
// --hugepages or --thp this is exactly aligned_alloc(64, bytes).
void *alloc_bytes(std::size_t bytes, bool huge, Thp thp = THP_DEFAULT) {
  huge |= thp == THP_ON;
  std::size_t align = (huge && bytes >= (2u << 20)) ? (2u << 20) : 64;
  if (thp != THP_DEFAULT)
    align = std::max<std::size_t>(align, 4096); // madvise needs a page-aligned range
  bytes = (bytes + align - 1) / align * align;
  void *p = std::aligned_alloc(align, bytes);
  if (!p)
    throw std::runtime_error("allocation failed");
  if (thp == THP_OFF) {
    if (madvise(p, bytes, MADV_NOHUGEPAGE))
      ++thp_madvise_failures;
  } else if (thp == THP_ON) {
    if (madvise(p, bytes, MADV_HUGEPAGE))
      ++thp_madvise_failures;
  } else if (align > 64)
    madvise(p, bytes, MADV_HUGEPAGE);
  return p;
}

// Data pattern of the streamed arrays (--init). default: the arithmetic patterns this
// kernel has always used (b = 1 + (i % 17) 1e-3, c = 2 - (i % 13) 1e-3, the read array
// as b); random: uniform in [1, 2), a hash of the element index (the `random` pattern of
// benchmarks/streamgap/stream_gap.c, which model weights resemble); const: b = 2,
// c = 0.5; zero: all zero. E6 showed that the pattern changes power and hence the
// uncore clock, so it is a recorded parameter of every bandwidth point.
enum Init { INIT_DEFAULT, INIT_RANDOM, INIT_CONST, INIT_ZERO, INIT_INVALID };
inline std::uint64_t splitmix(std::uint64_t x) {
  x += 0x9e3779b97f4a7c15ULL;
  x = (x ^ (x >> 30)) * 0xbf58476d1ce4e5b9ULL;
  x = (x ^ (x >> 27)) * 0x94d049bb133111ebULL;
  return x ^ (x >> 31);
}
// Initial value of element i of array `which` (1 = b, 2 = c, 3 = the read array).
inline double fill(Init init, int which, std::size_t i) {
  switch (init) {
  case INIT_ZERO:
    return 0.0;
  case INIT_RANDOM:
    return 1.0 + double(splitmix(i * 4 + which) >> 11) * (1.0 / 9007199254740992.0);
  case INIT_CONST:
    return which == 2 ? 0.5 : 2.0;
  default:
    return which == 2 ? 2 - (i % 13) * .001 : 1 + (i % 17) * .001;
  }
}

// Resident transparent huge pages of the process (kB), or -1 when unreadable.
long anon_huge_kb() {
  std::ifstream in("/proc/self/smaps_rollup");
  std::string line;
  while (std::getline(in, line))
    if (line.rfind("AnonHugePages:", 0) == 0)
      return std::stol(line.substr(14));
  return -1;
}

// One chunk [i0, i1) of the chunked Triad and Copy kernels (--chunk-bytes). The
// pointers are local and restrict-qualified, so the loop keeps them in registers. The
// non-temporal forms write 8 doubles per store; i0 and i1 are multiples of 64.
enum StreamKind { S_TRIAD, S_TRIAD_NT, S_COPY, S_COPY_NT };
inline void stream_chunk(StreamKind kind, double *__restrict a, const double *__restrict b,
                         const double *__restrict c, std::size_t i0, std::size_t i1) {
  switch (kind) {
  case S_TRIAD:
    for (std::size_t i = i0; i < i1; ++i)
      a[i] = b[i] + 3 * c[i];
    break;
  case S_TRIAD_NT: {
    const __m512d three = _mm512_set1_pd(3.0);
    for (std::size_t i = i0; i < i1; i += 8)
      _mm512_stream_pd(a + i, _mm512_fmadd_pd(three, _mm512_load_pd(c + i), _mm512_load_pd(b + i)));
    break;
  }
  case S_COPY:
    for (std::size_t i = i0; i < i1; ++i)
      a[i] = b[i];
    break;
  case S_COPY_NT:
    for (std::size_t i = i0; i < i1; i += 8)
      _mm512_stream_pd(a + i, _mm512_load_pd(b + i));
    break;
  }
}

// `reps` passes over the same array with the accumulators kept live, so the clock
// read and the horizontal reduction are paid once per call and not once per pass.
// For an array that fits L1 a pass takes tens of nanoseconds, which is the cost of
// a clock read: reading the clock after every pass understated L1 bandwidth.
inline double read_passes(const double *p, std::size_t n, std::uint64_t reps) {
  __m512d a0 = _mm512_setzero_pd(), a1 = a0, a2 = a0, a3 = a0, a4 = a0,
          a5 = a0, a6 = a0, a7 = a0;
  for (std::uint64_t r = 0; r < reps; ++r)
    for (std::size_t i = 0; i < n; i += 64) {
      a0 = _mm512_add_pd(a0, _mm512_load_pd(p + i));
      a1 = _mm512_add_pd(a1, _mm512_load_pd(p + i + 8));
      a2 = _mm512_add_pd(a2, _mm512_load_pd(p + i + 16));
      a3 = _mm512_add_pd(a3, _mm512_load_pd(p + i + 24));
      a4 = _mm512_add_pd(a4, _mm512_load_pd(p + i + 32));
      a5 = _mm512_add_pd(a5, _mm512_load_pd(p + i + 40));
      a6 = _mm512_add_pd(a6, _mm512_load_pd(p + i + 48));
      a7 = _mm512_add_pd(a7, _mm512_load_pd(p + i + 56));
    }
  return _mm512_reduce_add_pd(
      _mm512_add_pd(_mm512_add_pd(_mm512_add_pd(a0, a1), _mm512_add_pd(a2, a3)),
                    _mm512_add_pd(_mm512_add_pd(a4, a5), _mm512_add_pd(a6, a7))));
}

// The intensity sweep and the AVX-512 BF16 peak keep C independent accumulators
// live; the chain count is a template parameter so the compiler keeps every
// accumulator in a register and unrolls the inner loop completely.
template <int C>
inline void sweep_block(const double *b, double *a, std::size_t n, int k) {
#pragma omp parallel for schedule(static)
  for (std::size_t i = 0; i < n; i += 8 * C) {
    __m512d x[C];
    for (int u = 0; u < C; ++u)
      x[u] = _mm512_load_pd(b + i + u * 8);
    const __m512d v = _mm512_set1_pd(1.000000000000001),
                  z = _mm512_set1_pd(1e-12);
    for (int j = 0; j < k; ++j)
      for (int u = 0; u < C; ++u)
        x[u] = _mm512_fmadd_pd(x[u], v, z);
    for (int u = 0; u < C; ++u)
      _mm512_store_pd(a + i + u * 8, x[u]);
  }
}

template <int C> inline double bf16_chain_sum() {
  __m512 x[C];
  for (auto &v : x)
    v = _mm512_setzero_ps();
  const __m512bh one = (__m512bh)_mm512_set1_epi16(0x3f80);
  for (int j = 0; j < 3000000; ++j)
    for (int u = 0; u < C; ++u)
      x[u] = _mm512_dpbf16_ps(x[u], one, one);
  double sum = 0;
  for (auto &value : x) {
    alignas(64) float lanes[16];
    _mm512_store_ps(lanes, value);
    for (float lane : lanes)
      sum += lane;
  }
  return sum;
}

struct alignas(64) TileConfig {
  std::uint8_t palette_id = 1, start_row = 0, reserved[14]{};
  std::uint16_t colsb[16]{};
  std::uint8_t rows[16]{};
};
static_assert(sizeof(TileConfig) == 64);
struct alignas(64) Link {
  Link *next;
  char pad[56];
};

int main(int argc, char **argv) {
  try {
    std::string kind = "triad";
    std::size_t bytes = 8ULL << 30;
    std::size_t read_chunk_bytes = 0, chunk_bytes = 0;
    double seconds = 1;
    int repetitions = 5, k = 1, chains = 0;
    // Dependent loads between two clock reads of the chase; a smaller batch ends a
    // loaded-latency window closer to its shared deadline.
    long chase_batch = 65536;
    bool per_thread = false, huge = false;
    std::string init_name = "default", thp_name = "default";
    for (int i = 1; i < argc; ++i) {
      std::string arg = argv[i];
      if (arg == "--per-thread") {
        per_thread = true;
        continue;
      }
      if (arg == "--hugepages") {
        huge = true;
        continue;
      }
      if (i + 1 >= argc)
        return 2;
      if (arg == "--kind")
        kind = argv[++i];
      else if (arg == "--bytes")
        bytes = std::stoull(argv[++i]);
      else if (arg == "--read-chunk-bytes")
        read_chunk_bytes = std::stoull(argv[++i]);
      else if (arg == "--seconds")
        seconds = std::stod(argv[++i]);
      else if (arg == "--repetitions")
        repetitions = std::stoi(argv[++i]);
      else if (arg == "--k")
        k = std::stoi(argv[++i]);
      else if (arg == "--chains")
        chains = std::stoi(argv[++i]);
      else if (arg == "--init")
        init_name = argv[++i];
      else if (arg == "--thp")
        thp_name = argv[++i];
      else if (arg == "--chunk-bytes")
        chunk_bytes = std::stoull(argv[++i]);
      else if (arg == "--chase-batch")
        chase_batch = std::stol(argv[++i]);
      else
        return 2;
    }
    const Init init = init_name == "default" ? INIT_DEFAULT
                      : init_name == "random" ? INIT_RANDOM
                      : init_name == "const"  ? INIT_CONST
                      : init_name == "zero"   ? INIT_ZERO
                                              : INIT_INVALID;
    const Thp thp = thp_name == "default" ? THP_DEFAULT
                    : thp_name == "on"    ? THP_ON
                    : thp_name == "off"   ? THP_OFF
                                          : THP_INVALID;
    if (init == INIT_INVALID || thp == THP_INVALID || (huge && thp == THP_OFF))
      return 2;
    if (seconds <= 0 || repetitions < 1 || k < 1 || k > 1024)
      return 2;
    const bool triad = kind == "triad", triad_nt = kind == "triad_nt",
               sweep = kind == "sweep", latency = kind == "latency",
               readk = kind == "read";
    // Copy: one load and one store per element, the traffic shape of the
    // intensity sweep at K = 1 (the ceiling that sweep is compared against).
    const bool copy = kind == "copy", copy_nt = kind == "copy_nt";
    const bool fp32 = kind == "fp32", fp64 = kind == "fp64",
               amx = kind == "bf16", amx_i8 = kind == "int8",
               vnni = kind == "vnni", vbf16 = kind == "avx512bf16";
    // Idle: no work at all. Each sample sleeps until its deadline with the counters
    // enabled (PerfControl), so the privileged sessions record the node at rest through
    // the standard pipeline: the static floor of power, clocks and background traffic.
    const bool idle = kind == "idle";
    if (!(triad || triad_nt || copy || copy_nt || sweep || latency || readk ||
          fp32 || fp64 || amx || amx_i8 || vnni || vbf16 || idle))
      return 2;
    const bool stream = triad || triad_nt;
    const bool copyk = copy || copy_nt;
    if (read_chunk_bytes && (!readk || read_chunk_bytes < 512 || read_chunk_bytes % 512))
      return 2;
    // Only the kernels that stream initialised arrays have a data pattern.
    if (init != INIT_DEFAULT && !(stream || copyk || sweep || readk))
      return 2;
    // Chunked Triad and Copy: each thread streams its static share of the arrays chunk by
    // chunk until the window's deadline, as the chunked read kernel does, so a window ends
    // within one chunk of its deadline and a group of processes keeps matched windows.
    // A chunk is --chunk-bytes of useful traffic (24 B per element for Triad, 16 for Copy).
    const std::size_t stream_bytes_per_element = (stream ? 3 : 2) * sizeof(double);
    const std::size_t stream_chunk_elements =
        chunk_bytes ? chunk_bytes / stream_bytes_per_element / 64 * 64 : 0;
    if (chunk_bytes && (!(stream || copyk) || chunk_bytes % 512 || stream_chunk_elements < 64))
      return 2;
    if (chase_batch < 1 || chase_batch > (1L << 24) || (!latency && chase_batch != 65536))
      return 2;
    const StreamKind stream_kind = triad ? S_TRIAD : triad_nt ? S_TRIAD_NT : copy ? S_COPY : S_COPY_NT;
    // Independent accumulator chains: 12 for the compute peaks and 8 for the sweep
    // unless --chains asks otherwise (only the BF16 dot product and the sweep).
    const int chains_eff = chains ? chains : (sweep ? 8 : 12);
    if (chains && !((vbf16 && (chains == 6 || chains == 12 || chains == 24)) ||
                    (sweep && (chains == 8 || chains == 12 || chains == 16))))
      return 2;
    int workers = 0;
    bool valid = true;
#pragma omp parallel
    {
#pragma omp single
      workers = omp_get_num_threads();
    }
    Counters counters;
    counters.open(workers);
    std::size_t n = 0;
    double *a = nullptr, *b = nullptr, *c = nullptr;
    Link *links = nullptr, *cursor = nullptr;
    std::vector<double *> own; // per-thread arrays of the read kernel
    std::vector<double> own_reference;
    std::vector<std::size_t> own_offsets;
    std::vector<std::vector<double>> own_chunk_sums; // per-chunk sums, non-default --init
    std::size_t per_thread_bytes = 0;
    if (stream || sweep || copyk) {
      // The sweep walks 8 doubles per chain, so n must be a multiple of that too.
      const std::size_t unit = sweep ? std::lcm<std::size_t>(64, 8 * chains_eff) : 64;
      n = (bytes / ((stream ? 3 : 2) * sizeof(double)) / unit) * unit;
      if (n == 0)
        return 2;
      bytes = n * (stream ? 3 : 2) * sizeof(double);
      a = static_cast<double *>(alloc_bytes(n * 8, huge, thp));
      b = static_cast<double *>(alloc_bytes(n * 8, huge, thp));
      if (stream)
        c = static_cast<double *>(alloc_bytes(n * 8, huge, thp));
#pragma omp parallel for schedule(static)
      for (std::size_t i = 0; i < n; ++i) {
        a[i] = 0;
        b[i] = fill(init, 1, i);
        if (c)
          c[i] = fill(init, 2, i);
      }
    }
    // Static shares of the chunked stream kernels, in whole 64-element blocks, with the
    // cursor kept across windows so every window streams fresh lines.
    std::vector<std::size_t> stream_lo, stream_hi, stream_cursor;
    std::vector<char> stream_wrapped;
    if (stream_chunk_elements) {
      const std::size_t blocks = n / 64;
      for (int t = 0; t < workers; ++t) {
        stream_lo.push_back(blocks * t / workers * 64);
        stream_hi.push_back(blocks * (t + 1) / workers * 64);
      }
      stream_cursor = stream_lo;
      stream_wrapped.assign(workers, 0);
    }
    if (readk) {
      // Each thread reads a private array it first-touched itself, so the
      // placement follows the NUMA policy of the launcher and nothing is shared.
      per_thread_bytes = (per_thread ? bytes : bytes / workers) / 512 * 512;
      if (per_thread_bytes < 512)
        return 2;
      bytes = per_thread_bytes * workers;
      own.assign(workers, nullptr);
      own_reference.assign(workers, 0);
      own_offsets.assign(workers, 0);
      own_chunk_sums.assign(workers, {});
#pragma omp parallel
      {
        int t = omp_get_thread_num();
        auto *p = static_cast<double *>(alloc_bytes(per_thread_bytes, huge, thp));
        const std::size_t m = per_thread_bytes / sizeof(double);
        // The default pattern repeats in every thread's array (its chunked reference is
        // closed-form); the other patterns follow the global element index, and the
        // chunked reference is the sum of each chunk, taken here.
        const std::size_t base = init == INIT_DEFAULT ? 0 : std::size_t(t) * m;
        const bool sums = read_chunk_bytes && init != INIT_DEFAULT;
        const std::size_t cn = read_chunk_bytes / sizeof(double);
        double reference = 0, partial = 0;
        for (std::size_t i = 0; i < m; ++i) {
          p[i] = fill(init, 3, base + i);
          reference += p[i];
          if (sums) {
            partial += p[i];
            if ((i + 1) % cn == 0 || i + 1 == m) {
              own_chunk_sums[t].push_back(partial);
              partial = 0;
            }
          }
        }
        own[t] = p;
        own_reference[t] = reference;
      }
    }
    if (latency) {
      if (workers != 1)
        throw std::runtime_error("latency requires exactly one worker");
      n = bytes / sizeof(Link);
      bytes = n * sizeof(Link);
      if (n < 2)
        return 2;
      links = static_cast<Link *>(alloc_bytes(bytes, huge, thp));
      {
        std::vector<std::size_t> order(n);
        std::iota(order.begin(), order.end(), 0);
        std::mt19937_64 random(7);
        std::shuffle(order.begin(), order.end(), random);
        for (std::size_t i = 0; i < n; ++i)
          links[order[i]].next = links + order[(i + 1) % n];
        cursor = links;
      }
      // Traverse the entire single cycle before timing and verify every node is
      // reachable.
      for (std::size_t i = 0; i < n; ++i)
        cursor = cursor->next;
      valid &= cursor == links;
    }
    double expected_compute = 0;
    if (fp32 || fp64) {
      for (int u = 0; u < 12; ++u) {
        if (fp32) {
          float v = float(u + 1);
          for (int j = 0; j < 3000000; ++j)
            v = std::fma(1.0f, 1e-7f, v);
          expected_compute += v * 16;
        } else {
          double v = double(u + 1);
          for (int j = 0; j < 3000000; ++j)
            v = std::fma(1.0, 1e-12, v);
          expected_compute += v * 8;
        }
      }
      expected_compute *= workers;
    }
    double checksum = 0;
    // Bytes moved by the last read pass loop; the read kernel counts its own.
    std::uint64_t read_bytes = 0;
    auto work = [&](std::uint64_t deadline) -> std::uint64_t {
      if (idle) {
        while (clock_ns() < deadline)
          std::this_thread::sleep_for(std::chrono::milliseconds(5));
        return 0;
      }
      if (latency) {
        for (long j = 0; j < chase_batch; ++j)
          cursor = cursor->next;
        return chase_batch;
      }
      if (stream_chunk_elements) {
        // Chunked Triad/Copy: no fork/join or barrier inside the timed region.
        std::uint64_t total = 0;
#pragma omp parallel reduction(+ : total)
        {
          const int t = omp_get_thread_num();
          const std::size_t lo = stream_lo[t], hi = stream_hi[t];
          if (lo < hi) {
            std::size_t cursor_t = stream_cursor[t];
            std::uint64_t elements = 0;
            do {
              const std::size_t end = std::min(hi, cursor_t + stream_chunk_elements);
              stream_chunk(stream_kind, a, b, c, cursor_t, end);
              elements += end - cursor_t;
              if (end == hi) {
                cursor_t = lo;
                stream_wrapped[t] = 1;
              } else
                cursor_t = end;
            } while (clock_ns() < deadline);
            if (triad_nt || copy_nt)
              _mm_sfence();
            stream_cursor[t] = cursor_t;
            total += elements;
          }
        }
        read_bytes = total * stream_bytes_per_element;
        return stream ? 2ULL * total : 0;
      }
      if (triad) {
#pragma omp parallel for schedule(static)
        for (std::size_t i = 0; i < n; ++i)
          a[i] = b[i] + 3 * c[i];
        return 2ULL * n;
      }
      if (triad_nt) {
        // Same arithmetic and byte accounting as triad, but the result is
        // written with streaming stores, so no read-for-ownership of `a`:
        // the counted 24 B per element are the bytes actually moved.
#pragma omp parallel
        {
          const __m512d three = _mm512_set1_pd(3.0);
#pragma omp for schedule(static) nowait
          for (std::size_t i = 0; i < n; i += 8)
            _mm512_stream_pd(a + i, _mm512_fmadd_pd(three, _mm512_load_pd(c + i),
                                                    _mm512_load_pd(b + i)));
          _mm_sfence();
        }
        return 2ULL * n;
      }
      if (copy) {
#pragma omp parallel for schedule(static)
        for (std::size_t i = 0; i < n; ++i)
          a[i] = b[i];
        return 0;
      }
      if (copy_nt) {
        // Streaming stores, as in triad_nt: no read of the destination line.
#pragma omp parallel
        {
#pragma omp for schedule(static) nowait
          for (std::size_t i = 0; i < n; i += 8)
            _mm512_stream_pd(a + i, _mm512_load_pd(b + i));
          _mm_sfence();
        }
        return 0;
      }
      if (readk) {
        // Every thread loops over its own array until the shared deadline, so
        // there is no fork/join or barrier inside the timed region.
        std::uint64_t total = 0;
        double sum = 0, expected = 0;
#pragma omp parallel reduction(+ : total, sum, expected)
        {
          const int t = omp_get_thread_num();
          const double *p = own[t];
          const std::size_t m = per_thread_bytes / sizeof(double);
          if (read_chunk_bytes) {
            // Bound the tail of a timed window even for multi-GiB per-thread
            // shards. Keep the cursor across windows so the entire allocation
            // is streamed, rather than repeatedly reading a cached prefix.
            std::size_t offset = own_offsets[t];
            std::uint64_t elements = 0;
            double acc = 0, reference = 0;
            auto pattern_prefix = [](std::size_t count) {
              const auto rem = count % 17;
              return double(count / 17) * 136 + double(rem) * double(rem ? rem - 1 : 0) / 2;
            };
            do {
              const auto chunk = std::min(m - offset, read_chunk_bytes / sizeof(double));
              acc += read_passes(p + offset, chunk, 1);
              reference += init == INIT_DEFAULT
                               ? double(chunk) + .001 * (pattern_prefix(offset + chunk) - pattern_prefix(offset))
                               : own_chunk_sums[t][offset / (read_chunk_bytes / sizeof(double))];
              elements += chunk;
              offset = (offset + chunk) % m;
            } while (clock_ns() < deadline);
            own_offsets[t] = offset;
            total += elements * sizeof(double);
            sum += acc;
            expected += reference;
          } else {
          std::uint64_t passes = 0;
          double acc = 0;
          // About 4 MiB between clock reads: one pass for arrays of that size or
          // more (the DRAM and L3 points are unchanged), many for L1 and L2.
          const std::uint64_t reps =
              std::max<std::uint64_t>(1, (4ULL << 20) / per_thread_bytes);
          do {
            acc += read_passes(p, m, reps);
            passes += reps;
          } while (clock_ns() < deadline);
          total += passes * per_thread_bytes;
          sum += acc;
          expected += double(passes) * own_reference[t];
          }
        }
        checksum = sum;
        valid &= std::isfinite(sum) &&
                 std::abs(sum - expected) <= std::abs(expected) * 1e-9;
        read_bytes = total;
        return 0;
      }
      if (sweep) {
        switch (chains_eff) {
        case 12:
          sweep_block<12>(b, a, n, k);
          break;
        case 16:
          sweep_block<16>(b, a, n, k);
          break;
        default:
          sweep_block<8>(b, a, n, k);
        }
        return 2ULL * n * k;
      }
      double sum = 0;
      int failed = 0;
#pragma omp parallel reduction(+ : sum) reduction(| : failed)
      {
        if (amx || amx_i8) {
          thread_local bool permission =
              syscall(SYS_arch_prctl, ARCH_REQ_XCOMP_PERM, 18) == 0;
          if (!permission)
            failed = 1;
          else {
            TileConfig cfg;
            for (int t = 0; t < 6; ++t) {
              cfg.colsb[t] = 64;
              cfg.rows[t] = 16;
            }
            _tile_loadconfig(&cfg);
            if (amx) {
              alignas(64) std::uint16_t x[16][32], y[16][32];
              alignas(64) float out[4][16][16];
              for (auto &row : x)
                for (auto &v : row)
                  v = 0x3f80;
              for (auto &row : y)
                for (auto &v : row)
                  v = 0x3f80;
              _tile_loadd(4, x, 64);
              _tile_loadd(5, y, 64);
              for (int block = 0; block < 1024; ++block) {
                _tile_zero(0);
                _tile_zero(1);
                _tile_zero(2);
                _tile_zero(3);
                for (int j = 0; j < 256; ++j) {
                  _tile_dpbf16ps(0, 4, 5);
                  _tile_dpbf16ps(1, 4, 5);
                  _tile_dpbf16ps(2, 4, 5);
                  _tile_dpbf16ps(3, 4, 5);
                }
              }
              _tile_stored(0, out[0], 64);
              _tile_stored(1, out[1], 64);
              _tile_stored(2, out[2], 64);
              _tile_stored(3, out[3], 64);
              for (auto &tile : out)
                for (auto &row : tile)
                  for (float v : row) {
                    failed |= (v != 8192.0f);
                    sum += v;
                  }
            } else {
              // int8: every tdpbssd adds 64 products of 1*1 to each int32.
              alignas(64) std::int8_t x[16][64], y[16][64];
              alignas(64) std::int32_t out[4][16][16];
              for (auto &row : x)
                for (auto &v : row)
                  v = 1;
              for (auto &row : y)
                for (auto &v : row)
                  v = 1;
              _tile_loadd(4, x, 64);
              _tile_loadd(5, y, 64);
              for (int block = 0; block < 1024; ++block) {
                _tile_zero(0);
                _tile_zero(1);
                _tile_zero(2);
                _tile_zero(3);
                for (int j = 0; j < 256; ++j) {
                  _tile_dpbssd(0, 4, 5);
                  _tile_dpbssd(1, 4, 5);
                  _tile_dpbssd(2, 4, 5);
                  _tile_dpbssd(3, 4, 5);
                }
              }
              _tile_stored(0, out[0], 64);
              _tile_stored(1, out[1], 64);
              _tile_stored(2, out[2], 64);
              _tile_stored(3, out[3], 64);
              for (auto &tile : out)
                for (auto &row : tile)
                  for (std::int32_t v : row) {
                    failed |= (v != 256 * 64);
                    sum += v;
                  }
            }
            _tile_release();
          }
        } else if (vnni) {
          // vpdpbusd: 16 lanes x 4 byte-products, accumulated into int32.
          __m512i x[12];
          for (auto &v : x)
            v = _mm512_setzero_si512();
          const __m512i u8 = _mm512_set1_epi8(1), s8 = _mm512_set1_epi8(1);
          for (int j = 0; j < 3000000; ++j)
            for (int u = 0; u < 12; ++u)
              x[u] = _mm512_dpbusd_epi32(x[u], u8, s8);
          for (auto &value : x)
            sum += double(_mm512_reduce_add_epi32(value));
        } else if (vbf16) {
          // vdpbf16ps: 16 lanes x 2 bf16 products, accumulated into fp32.
          switch (chains_eff) {
          case 6:
            sum += bf16_chain_sum<6>();
            break;
          case 24:
            sum += bf16_chain_sum<24>();
            break;
          default:
            sum += bf16_chain_sum<12>();
          }
        } else if (fp32) {
          __m512 x[12];
          for (int u = 0; u < 12; ++u)
            x[u] = _mm512_set1_ps(float(u + 1));
          const __m512 v = _mm512_set1_ps(1), z = _mm512_set1_ps(1e-7f);
          for (int j = 0; j < 3000000; ++j)
            for (int u = 0; u < 12; ++u)
              x[u] = _mm512_fmadd_ps(x[u], v, z);
          for (auto &value : x)
            sum += _mm512_reduce_add_ps(value);
        } else {
          __m512d x[12];
          for (int u = 0; u < 12; ++u)
            x[u] = _mm512_set1_pd(double(u + 1));
          const __m512d v = _mm512_set1_pd(1), z = _mm512_set1_pd(1e-12);
          for (int j = 0; j < 3000000; ++j)
            for (int u = 0; u < 12; ++u)
              x[u] = _mm512_fmadd_pd(x[u], v, z);
          for (auto &value : x)
            sum += _mm512_reduce_add_pd(value);
        }
      }
      checksum = sum;
      valid &= !failed && std::isfinite(sum) && sum > 0;
      if (fp32 || fp64)
        valid &= std::abs(sum - expected_compute) <
                 std::max(1e-6, std::abs(expected_compute) * 1e-6);
      if (vnni)
        valid &= sum == double(workers) * 12 * 16 * 4 * 3000000;
      if (vbf16)
        valid &= sum == double(workers) * chains_eff * 16 * 2 * 3000000;
      // Operations per call: tile instructions x (rows x cols x depth x 2).
      return workers *
             (amx      ? 1024ULL * 256 * 4 * 16384
              : amx_i8 ? 1024ULL * 256 * 4 * 32768
              : vnni   ? 3000000ULL * 12 * 128
              : vbf16  ? 3000000ULL * chains_eff * 64
                       : 3000000ULL * 12 * (fp32 ? 16 : 8) * 2);
    };
    PerfControl perf;
    perf.enable();
    if (!latency) {
      work(0);
      work(0);
    }
    std::string benchmark = idle       ? "idle"
                            : triad    ? "stream_triad"
                            : triad_nt ? "stream_triad_nt"
                            : copy     ? "stream_copy"
                            : copy_nt  ? "stream_copy_nt"
                            : readk    ? "stream_read"
                            : sweep    ? "roofline_sweep"
                            : latency  ? "pointer_chase"
                            : amx      ? "amx_peak"
                            : amx_i8   ? "int8_amx_peak"
                            : vnni     ? "vnni_peak"
                            : vbf16    ? "avx512_bf16_peak"
                                       : "avx512_peak";
    std::string dtype = stream || copyk || latency || readk || idle ? ""
                        : amx || vbf16             ? "bf16"
                        : amx_i8 || vnni           ? "int8"
                        : fp32                     ? "fp32"
                                                   : "fp64";
    std::string implementation =
        amx        ? "native_amx_4_tiles"
        : amx_i8   ? "native_amx_int8_4_tiles"
        : vnni     ? "avx512_vnni_12_chains"
        : vbf16    ? "avx512_bf16_" + std::to_string(chains_eff) + "_chains"
        : triad_nt || copy_nt ? "native_avx512_nt_stores"
        : idle     ? "idle_sleep"
        : readk    ? (read_chunk_bytes ? "native_avx512_read_8_accumulators_chunked" : "native_avx512_read_8_accumulators")
        : sweep    ? "avx512_" + std::to_string(chains_eff) + "_independent_chains"
        : latency  ? "random_dependent_cachelines"
                   : "native_avx512";
    const bool memory_kind = stream || copyk || sweep || latency || readk;
    std::cout << std::setprecision(15) << "{\"benchmark\":\"" << benchmark
              << "\",\"kernel\":\"" << kind << "\",\"dtype\":\"" << dtype
              << "\",\"implementation\":\"" << implementation
              << "\",\"threads\":" << workers
              << ",\"working_set_bytes\":" << (memory_kind ? bytes : 0)
              << ",\"per_thread_bytes\":" << per_thread_bytes
              << ",\"read_chunk_bytes\":" << read_chunk_bytes
              << ",\"hugepages\":" << (huge ? 1 : 0) << ",\"k\":" << k
              << ",\"chains\":" << ((sweep || vbf16) ? chains_eff : 0)
              << ",\"counters\":" << (counters.read().ok ? "true" : "false")
              << ",\"seed\":7,\"samples\":[";
    for (int rep = 0; rep < repetitions; ++rep) {
      auto planned = window(rep, seconds),
           deadline = planned + std::uint64_t(seconds * 1e9);
      const CounterReading before = counters.read();
      auto start = clock_ns();
      std::uint64_t operations = 0, loops = 0, moved = 0;
      do {
        operations += work(deadline);
        moved += read_bytes;
        ++loops;
      } while (clock_ns() < deadline);
      auto end = clock_ns();
      const CounterReading after = counters.read();
      double elapsed = (end - start) * 1e-9;
      if (rep)
        std::cout << ',';
      std::cout << "{\"elapsed_seconds\":" << elapsed
                << ",\"start_ns\":" << start << ",\"end_ns\":" << end
                << ",\"planned_start_ns\":" << planned
                << ",\"operations\":" << ((latency || readk) ? 0 : operations)
                << ",\"modeled_bytes\":"
                << ((readk || stream_chunk_elements) ? moved : (stream || copyk || sweep) ? bytes * loops : 0)
                << ",\"loads\":" << (latency ? operations : 0);
      if (before.ok && after.ok)
        std::cout << ",\"cycles\":" << (after.cycles - before.cycles)
                  << ",\"amx_busy_cycles\":"
                  << (after.amx_busy < 0 ? -1.0 : after.amx_busy - before.amx_busy)
                  << ",\"counter_scale\":" << std::min(before.scale, after.scale)
                  << ",\"counter_threads\":" << after.threads;
      // Instructions, reference cycles and DRAM traffic (64-byte lines); omitted when
      // an event is unavailable, so a missing field means "not counted", never zero.
      if (before.ok && after.ok) {
        auto emit = [&](const char *name, double b, double a) {
          if (b >= 0 && a >= 0)
            std::cout << ",\"" << name << "\":" << (a - b);
        };
        emit("instructions", before.instructions, after.instructions);
        emit("ref_cycles", before.ref_cycles, after.ref_cycles);
        emit("dram_read_lines", before.dram_read_lines, after.dram_read_lines);
        emit("dram_write_lines", before.dram_write_lines, after.dram_write_lines);
      }
      // The chase's mean time per dependent load over this window (appended field).
      if (latency)
        std::cout << ",\"ns_per_load\":" << (operations ? (end - start) / double(operations) : -1.0);
      std::cout << '}';
    }
    perf.disable();
    // Chunked kernels check and sum only elements they actually wrote: the share of a
    // thread that never wrapped is visited up to its cursor.
    auto visited = [&](std::size_t i) {
      if (!stream_chunk_elements)
        return true;
      for (int t = 0; t < workers; ++t)
        if (stream_lo[t] <= i && i < stream_hi[t])
          return stream_wrapped[t] || i < stream_cursor[t];
      return false;
    };
    if (stream || sweep || copyk) {
      for (std::size_t i = 0; i < n; i += std::max<std::size_t>(1, n / 1024)) {
        if (!visited(i))
          continue;
        double expected = b[i];
        if (stream)
          expected += 3 * c[i];
        else if (sweep)
          for (int j = 0; j < k; ++j)
            expected = std::fma(expected, 1.000000000000001, 1e-12);
        valid &= std::isfinite(a[i]) && std::abs(a[i] - expected) < 1e-10;
        checksum += a[i];
      }
    }
    if (latency) {
      valid &= cursor >= links && cursor < links + n;
      checksum = cursor - links;
    }
    std::cout << ']';
    if (perf.active())
      std::cout << ",\"uncore_disable_ns\":[" << perf.disable_sent_ns << ','
                << perf.disable_ack_ns << ']';
    std::cout << ",\"checksum\":" << checksum
              << ",\"valid\":" << (valid ? "true" : "false")
              << ",\"init\":\"" << init_name << "\",\"thp\":\"" << thp_name
              << "\",\"chunk_bytes\":" << (stream_chunk_elements * stream_bytes_per_element)
              << ",\"chase_batch\":" << (latency ? chase_batch : 0)
              << ",\"thp_madvise_failures\":" << thp_madvise_failures.load()
              << ",\"anon_huge_kb\":" << anon_huge_kb() << "}\n";
    std::free(a);
    std::free(b);
    std::free(c);
    std::free(links);
    for (double *p : own)
      std::free(p);
    return valid ? 0 : 1;
  } catch (const std::exception &e) {
    std::cerr << e.what() << '\n';
    return 1;
  }
}
