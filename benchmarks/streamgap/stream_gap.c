// STREAM-style Triad/Copy harness with selectable kernel variants, built to find out why the
// Triad of benchmarks/hardware.cpp is below the published Xeon Max STREAM Triad.
//
// It follows the STREAM method (each iteration timed on its own around one parallel region, bytes
// counted as 24 B per element for Triad and 16 B for Copy, the first iteration reported apart from
// the rest) but keeps every iteration time so best-of-N, median and the time course can all be
// computed afterwards. It is not a STREAM Run Rules submission: the vendored stream.c is for that.
//
//   --kernel triad|copy        --variant plain|u1|u4   (plain: compiler loop; u1/u4: AVX-512
//   --store reg|nt              intrinsics, 1 or 4 cache lines per iteration, local pointers)
//   --pf LINES  --hint 0|1      software prefetch of the two read streams LINES cache lines ahead,
//                               into L1 (0) or L2 (1); 0 lines = none
//   --init const|varied|random|zero
//                               const: b=2 c=0.5; varied: the arithmetic patterns of hardware.cpp
//                               (b=1+(i%17)e-3, c=2-(i%13)e-3); random: uniform in [1,2), a hash
//                               of the index; zero: all zero. Results are checked per element.
//   --kernel read               the read-only kernel of hardware.cpp (8 accumulators, 8 lines per
//                               iteration, one private array per thread); --elements is the total
//     --width 512|256           zmm (8 loads into 8 accumulators per 8 lines, the default) or ymm
//                               (16 loads into 16 accumulators per 8 lines, one per half line)
//     --pf LINES --hint 0|1     prefetch, for every line loaded, the line LINES lines ahead, into
//                               L1 (0) or L2 (1); 0 = none (the prefetch-free loop)
//     --streams 1|2|4|8         each thread cuts its array into that many equal segments (each a
//                               multiple of 64 doubles) and reads the j-th 8-line block of every
//                               segment in iteration j: that many sequential streams per core
//                               variant: p8, then w256, sS and pfLhH for every non-default value,
//                               in that order (p8w256, p8s4, p8pf32h1, p8w256s4pf32h1)
//   variant u1r (triad, nt)     u1 with the pointers reloaded every iteration, as in hardware.cpp
//   --kernel mix                E7, the search for the highest rate: one write stream and --reads K
//                               read streams (a = b0 + 3 (b1 + ... + b_{K-1}); K = 2 is Triad, K = 1
//                               Copy), with --unroll 1|2|4|8|16 cache lines per iteration,
//                               --width 512|256 (zmm or ymm vectors), --store reg|nt and --pad LINES,
//                               a stagger of LINES cache lines between the starting addresses of
//                               consecutive arrays (0 = every array starts on a 2 MiB boundary);
//                               --reads 0 is a write-only stream (a = 3.0, 8 B per element)
//   --kernel spin --spin pause|fma|tpause --seconds S
//                               no memory traffic: every thread runs for S seconds a loop of PAUSE,
//                               12 independent zmm FMA chains (a core-power heater, folded into a
//                               printed checksum) or TPAUSE C0.2 of 100000 TSC ticks; one record
//                               with the iterations of every thread
//   --elements E --ntimes N --label NAME
//
// Timing and placement in time, for every kernel:
//   --seconds S                 passes until the timed time reaches S seconds (at least 3 passes);
//                               --ntimes is then ignored
//   --burst ON,OFF,N            N cycles of [OFF seconds with every thread asleep, then passes until
//                               ON seconds have passed in the cycle]; overrides --seconds and --ntimes
//   --start-at T                after initialisation, sleep until T (CLOCK_REALTIME, epoch seconds);
//                               a T already past starts at once and is reported as late_start_s
//   --thp -1|0|1                leave as is (-1), MADV_NOHUGEPAGE (0) or MADV_HUGEPAGE (1) on every
//                               buffer before its first touch
//   --out PATH                  write the JSON line to PATH (one write) instead of stdout
// Every pass record ends with epoch0 (CLOCK_REALTIME at the start of the first pass), starts_s (the
// start of every pass after epoch0), omp_wait_policy, thp and pid, then seconds, start_at,
// late_start_s, burst and cycle (the cycle of every pass) where they apply, then the read kernel's
// width and streams. The fields before them are those of earlier versions, in the same order. The
// spin record has epoch0 at the start of spinning, omp_wait_policy, thp, pid and the start fields.
//
// Threads, placement and memory binding come from OMP_* and numactl, as for the campaign.
#define _GNU_SOURCE
#include <errno.h>
#include <immintrin.h>
#include <omp.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>
#include <x86intrin.h>

#define LINE 8 // doubles per 64-byte cache line

typedef void (*triad_fn)(double *restrict, const double *restrict, const double *restrict, size_t, size_t, size_t);
typedef void (*copy_fn)(double *restrict, const double *restrict, size_t, size_t, size_t);

#define REG(p, v) _mm512_store_pd((p), (v))
#define NTS(p, v) _mm512_stream_pd((p), (v))
#define PF0 _MM_HINT_T0
#define PF1 _MM_HINT_T1

// [l0, l1) is a range of cache lines, a multiple of U; `pfd` is the prefetch distance in lines
// (0 disables prefetching, tested outside the loop by choosing the PF-free function).
#define TRIAD(NAME, U, STORE, DOPF, HINT)                                                          \
  static void NAME(double *restrict a, const double *restrict b, const double *restrict c,         \
                   size_t l0, size_t l1, size_t pfd) {                                             \
    const __m512d s = _mm512_set1_pd(3.0);                                                         \
    for (size_t l = l0; l < l1; l += U) {                                                          \
      if (DOPF)                                                                                    \
        for (int u = 0; u < U; ++u) {                                                              \
          _mm_prefetch((const char *)(b + (l + u + pfd) * LINE), HINT);                            \
          _mm_prefetch((const char *)(c + (l + u + pfd) * LINE), HINT);                            \
        }                                                                                          \
      __m512d x[U], y[U];                                                                          \
      for (int u = 0; u < U; ++u) x[u] = _mm512_load_pd(b + (l + u) * LINE);                       \
      for (int u = 0; u < U; ++u) y[u] = _mm512_load_pd(c + (l + u) * LINE);                       \
      for (int u = 0; u < U; ++u) STORE(a + (l + u) * LINE, _mm512_fmadd_pd(s, y[u], x[u]));       \
    }                                                                                              \
  }

#define COPY(NAME, U, STORE, DOPF, HINT)                                                           \
  static void NAME(double *restrict a, const double *restrict b, size_t l0, size_t l1,             \
                   size_t pfd) {                                                                   \
    for (size_t l = l0; l < l1; l += U) {                                                          \
      if (DOPF)                                                                                    \
        for (int u = 0; u < U; ++u)                                                                \
          _mm_prefetch((const char *)(b + (l + u + pfd) * LINE), HINT);                            \
      __m512d x[U];                                                                                \
      for (int u = 0; u < U; ++u) x[u] = _mm512_load_pd(b + (l + u) * LINE);                       \
      for (int u = 0; u < U; ++u) STORE(a + (l + u) * LINE, x[u]);                                 \
    }                                                                                              \
  }

TRIAD(t_u1_reg, 1, REG, 0, PF0) TRIAD(t_u1_nt, 1, NTS, 0, PF0)
TRIAD(t_u4_reg, 4, REG, 0, PF0) TRIAD(t_u4_nt, 4, NTS, 0, PF0)
TRIAD(t_u4_reg_p0, 4, REG, 1, PF0) TRIAD(t_u4_nt_p0, 4, NTS, 1, PF0)
TRIAD(t_u4_reg_p1, 4, REG, 1, PF1) TRIAD(t_u4_nt_p1, 4, NTS, 1, PF1)
COPY(c_u1_reg, 1, REG, 0, PF0) COPY(c_u1_nt, 1, NTS, 0, PF0)
COPY(c_u4_reg, 4, REG, 0, PF0) COPY(c_u4_nt, 4, NTS, 0, PF0)
COPY(c_u4_reg_p0, 4, REG, 1, PF0) COPY(c_u4_nt_p0, 4, NTS, 1, PF0)
COPY(c_u4_reg_p1, 4, REG, 1, PF1) COPY(c_u4_nt_p1, 4, NTS, 1, PF1)

// The loop of hardware.cpp reaches a, b, c through a lambda that captured them by reference, so the
// compiler reloads the three pointers from memory on every iteration. Variant u1r reproduces that.
struct Ptrs { double *a, *b, *c; };
static struct Ptrs G;
static void t_u1r_nt(double *restrict a_, const double *restrict b_, const double *restrict c_,
                     size_t l0, size_t l1, size_t pfd) {
  (void)a_; (void)b_; (void)c_; (void)pfd;
  const __m512d s = _mm512_set1_pd(3.0);
  volatile struct Ptrs *g = (volatile struct Ptrs *)&G;
  for (size_t l = l0; l < l1; ++l) {
    double *a = g->a, *b = g->b, *c = g->c;
    _mm512_stream_pd(a + l * LINE, _mm512_fmadd_pd(s, _mm512_load_pd(c + l * LINE), _mm512_load_pd(b + l * LINE)));
  }
}

static int g_thp = -1; // --thp: -1 leave, 0 MADV_NOHUGEPAGE, 1 MADV_HUGEPAGE

static double *grab(size_t bytes) {
  const size_t huge = 2u << 20;
  bytes = (bytes + huge - 1) / huge * huge;
  void *p = aligned_alloc(huge, bytes);
  if (!p) {
    perror("aligned_alloc");
    exit(2);
  }
  // Before the first touch, so the advice decides how the pages are first faulted in.
  if (g_thp >= 0 && madvise(p, bytes, g_thp ? MADV_HUGEPAGE : MADV_NOHUGEPAGE)) perror("madvise");
  return p;
}

static int cmp(const void *x, const void *y) {
  double d = *(const double *)x - *(const double *)y;
  return (d > 0) - (d < 0);
}

static long anon_huge_kb(void) {
  FILE *f = fopen("/proc/self/smaps_rollup", "r");
  if (!f) return -1;
  char line[256];
  long kb = -1;
  while (fgets(line, sizeof line, f))
    if (sscanf(line, "AnonHugePages: %ld kB", &kb) == 1) break;
  fclose(f);
  return kb;
}

enum { INIT_CONST, INIT_VARIED, INIT_RANDOM, INIT_ZERO };

static inline uint64_t splitmix(uint64_t x) {
  x += 0x9e3779b97f4a7c15ull;
  x = (x ^ (x >> 30)) * 0xbf58476d1ce4e5b9ull;
  x = (x ^ (x >> 27)) * 0x94d049bb133111ebull;
  return x ^ (x >> 31);
}

// Initial value of element i of array `which` (1 = b, 2 = c, 3 = the read array).
static inline double fill(int mode, int which, size_t i) {
  switch (mode) {
  case INIT_ZERO: return 0.0;
  case INIT_RANDOM: return 1.0 + (double)(splitmix(i * 4 + which) >> 11) * (1.0 / 9007199254740992.0);
  case INIT_VARIED: return which == 2 ? 2 - (i % 13) * .001 : 1 + (i % 17) * .001;
  default: return which == 2 ? 0.5 : 2.0;
  }
}

// ---- The pass schedule: a fixed count, a duration, or bursts, after an optional common start. ----
// One pass is one call of a pass function (one parallel region over every thread's share), timed
// around the call as before; the run keeps the duration, the start and the burst cycle of each.
struct Plan {
  int ntimes;            // --ntimes, the count when neither --seconds nor --burst is given
  double seconds;        // --seconds, 0 = off
  double start_at;       // --start-at, CLOCK_REALTIME epoch seconds, 0 = off
  double on, off;        // --burst ON,OFF,N
  int cycles;            // N, 0 = no bursts
};
static struct Plan P = {100, 0, 0, 0, 0, 0};

struct Run {
  int n, cap;
  double *times, *starts; // pass durations; pass starts after the first one's (omp_get_wtime)
  int *cycle;             // burst cycle of every pass (0 without bursts)
  double epoch0, first;   // CLOCK_REALTIME and omp_get_wtime at the start of the first pass
  double late;            // seconds past --start-at when it was reached already, < 0 otherwise
};

typedef void (*pass_fn)(void *);

static double realtime(void) {
  struct timespec ts;
  clock_gettime(CLOCK_REALTIME, &ts);
  return (double)ts.tv_sec + ts.tv_nsec * 1e-9;
}

// The master thread sleeps outside any parallel region; the pool's workers block in the runtime
// (with OMP_WAIT_POLICY=passive they sleep instead of spinning).
static void sleep_for(double s) {
  if (s <= 0) return;
  struct timespec end;
  clock_gettime(CLOCK_MONOTONIC, &end);
  const long long ns = (long long)(s * 1e9) + end.tv_nsec;
  end.tv_sec += ns / 1000000000;
  end.tv_nsec = ns % 1000000000;
  while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &end, 0) == EINTR) {}
}

static void wait_start(struct Run *r) {
  r->late = -1;
  if (P.start_at <= 0) return;
  const double now = realtime();
  if (now >= P.start_at) {
    r->late = now - P.start_at;
    return;
  }
  struct timespec ts;
  ts.tv_sec = (time_t)P.start_at;
  ts.tv_nsec = (long)((P.start_at - (double)ts.tv_sec) * 1e9);
  if (ts.tv_nsec > 999999999) ts.tv_nsec = 999999999;
  while (clock_nanosleep(CLOCK_REALTIME, TIMER_ABSTIME, &ts, 0) == EINTR) {}
}

static void one_pass(struct Run *r, pass_fn f, void *ctx, int cycle) {
  if (r->n == r->cap) {
    r->cap = r->cap ? 2 * r->cap : 128;
    r->times = realloc(r->times, sizeof(double) * r->cap);
    r->starts = realloc(r->starts, sizeof(double) * r->cap);
    r->cycle = realloc(r->cycle, sizeof(int) * r->cap);
    if (!r->times || !r->starts || !r->cycle) {
      perror("realloc");
      exit(2);
    }
  }
  if (r->n == 0) r->epoch0 = realtime();
  const double t0 = omp_get_wtime();
  f(ctx);
  r->times[r->n] = omp_get_wtime() - t0;
  if (r->n == 0) r->first = t0;
  r->starts[r->n] = t0 - r->first;
  r->cycle[r->n] = cycle;
  ++r->n;
}

static void run_plan(struct Run *r, pass_fn f, void *ctx) {
  wait_start(r);
  if (P.cycles > 0) {
    for (int c = 0; c < P.cycles; ++c) {
      sleep_for(P.off);
      const double c0 = omp_get_wtime();
      do one_pass(r, f, ctx, c);
      while (omp_get_wtime() - c0 < P.on);
    }
  } else if (P.seconds > 0) {
    double timed = 0;
    while (r->n < 3 || timed < P.seconds) {
      one_pass(r, f, ctx, 0);
      timed += r->times[r->n - 1];
    }
  } else {
    for (int it = 0; it < P.ntimes; ++it) one_pass(r, f, ctx, 0);
  }
}

static void free_run(struct Run *r) {
  free(r->times);
  free(r->starts);
  free(r->cycle);
}

// The record is built in memory and written in one piece, to stdout or to the --out file, so two
// processes of one launch never interleave their lines.
static FILE *J;
static char *jbuf;
static size_t jlen;
static const char *g_out; // --out PATH, 0 = stdout

static void json_begin(void) {
  J = open_memstream(&jbuf, &jlen);
  if (!J) {
    perror("open_memstream");
    exit(2);
  }
}

static void json_end(void) {
  fclose(J);
  FILE *f = g_out ? fopen(g_out, "w") : stdout;
  if (!f) {
    perror(g_out);
    exit(2);
  }
  fwrite(jbuf, 1, jlen, f);
  if (g_out) fclose(f);
  else fflush(stdout);
  free(jbuf);
}

// A JSON string value without the characters that would need escaping.
static void put_str(const char *s) {
  fputc('"', J);
  for (; *s; ++s)
    if (*s != '"' && *s != '\\' && (unsigned char)*s >= 0x20) fputc(*s, J);
  fputc('"', J);
}

// The fields every record gains after those of earlier versions.
static void report_tail(const struct Run *r) {
  const char *wait = getenv("OMP_WAIT_POLICY");
  fprintf(J, ",\"epoch0\":%.6f", r ? r->epoch0 : 0.0);
  if (r) {
    fprintf(J, ",\"starts_s\":[");
    for (int i = 0; i < r->n; ++i) fprintf(J, "%s%.6f", i ? "," : "", r->starts[i]);
    fprintf(J, "]");
  }
  fprintf(J, ",\"omp_wait_policy\":");
  put_str(wait ? wait : "");
  fprintf(J, ",\"thp\":%d,\"pid\":%ld", g_thp, (long)getpid());
  if (P.seconds > 0 && P.cycles == 0) fprintf(J, ",\"seconds\":%.6g", P.seconds);
  if (P.start_at > 0) fprintf(J, ",\"start_at\":%.6f", P.start_at);
  if (r && r->late >= 0) fprintf(J, ",\"late_start_s\":%.6f", r->late);
  if (r && P.cycles > 0) {
    fprintf(J, ",\"burst\":{\"on_s\":%.6g,\"off_s\":%.6g,\"cycles\":%d},\"cycle\":[", P.on, P.off, P.cycles);
    for (int i = 0; i < r->n; ++i) fprintf(J, "%s%d", i ? "," : "", r->cycle[i]);
    fprintf(J, "]");
  }
}

// `extra` goes before times_s as in earlier versions; `tail` (empty or starting with a comma) after
// the common appended fields.
static void report_ext(const char *label, const char *kernel, const char *variant, const char *store,
                       size_t pf, int hint, const char *init, size_t elements, int threads,
                       const struct Run *r, size_t wrong, double per_iter, const char *extra,
                       const char *tail) {
  const int ntimes = r->n;
  const double *times = r->times;
  // Statistics over the passes after the first, as before; a single pass (a short burst) is its own.
  const int k = ntimes > 1 ? ntimes - 1 : 1;
  double *sorted = malloc(sizeof(double) * k);
  memcpy(sorted, ntimes > 1 ? times + 1 : times, sizeof(double) * k);
  qsort(sorted, k, sizeof(double), cmp);
  json_begin();
  fprintf(J, "{\"label\":\"%s\",\"kernel\":\"%s\",\"variant\":\"%s\",\"store\":\"%s\",\"pf_lines\":%zu,"
         "\"pf_hint\":%d,\"init\":\"%s\",\"elements\":%zu,\"threads\":%d,\"ntimes\":%d,\"anon_huge_kb\":%ld,"
         "\"wrong\":%zu,\"bytes_per_iter\":%.0f,\"best_gbs\":%.2f,\"median_gbs\":%.2f,"
         "\"first_gbs\":%.2f,%s\"times_s\":[",
         label, kernel, variant, store, pf, hint, init, elements, threads, ntimes, anon_huge_kb(), wrong,
         per_iter, per_iter / sorted[0] / 1e9, per_iter / sorted[k / 2] / 1e9,
         per_iter / times[0] / 1e9, extra);
  for (int i = 0; i < ntimes; ++i) fprintf(J, "%s%.6f", i ? "," : "", times[i]);
  fprintf(J, "]");
  report_tail(r);
  fprintf(J, "%s}\n", tail);
  json_end();
  free(sorted);
}

static void report(const char *label, const char *kernel, const char *variant, const char *store,
                   size_t pf, int hint, const char *init, size_t elements, int threads,
                   const struct Run *r, size_t wrong, double per_iter) {
  report_ext(label, kernel, variant, store, pf, hint, init, elements, threads, r, wrong, per_iter, "", "");
}

// The read pass of hardware.cpp (read_passes): 8 independent accumulators, 8 cache lines per
// iteration. Each thread owns an array it first-touched itself; one timed iteration is one pass of
// every thread over its array. The sum of every pass must equal the sum of the initial values.
static double read_pass(const double *p, size_t n) {
  __m512d a0 = _mm512_setzero_pd(), a1 = a0, a2 = a0, a3 = a0, a4 = a0, a5 = a0, a6 = a0, a7 = a0;
  for (size_t i = 0; i < n; i += 64) {
    a0 = _mm512_add_pd(a0, _mm512_load_pd(p + i));
    a1 = _mm512_add_pd(a1, _mm512_load_pd(p + i + 8));
    a2 = _mm512_add_pd(a2, _mm512_load_pd(p + i + 16));
    a3 = _mm512_add_pd(a3, _mm512_load_pd(p + i + 24));
    a4 = _mm512_add_pd(a4, _mm512_load_pd(p + i + 32));
    a5 = _mm512_add_pd(a5, _mm512_load_pd(p + i + 40));
    a6 = _mm512_add_pd(a6, _mm512_load_pd(p + i + 48));
    a7 = _mm512_add_pd(a7, _mm512_load_pd(p + i + 56));
  }
  return _mm512_reduce_add_pd(_mm512_add_pd(_mm512_add_pd(_mm512_add_pd(a0, a1), _mm512_add_pd(a2, a3)),
                                            _mm512_add_pd(_mm512_add_pd(a4, a5), _mm512_add_pd(a6, a7))));
}

// ---- Read kernel variants: width, software prefetch and streams per core. ----
// rd_W_sS[_pH](p, n, pfd): n doubles at p (a multiple of 64 S) cut into S segments of n/S; iteration
// i reads the 8 lines at offset i of every segment in turn, each segment's 8 lines preceded (pH) by a
// prefetch of each line pfd lines ahead into L1 (p0) or L2 (p1). zmm: 8 loads into a0..a7 per 8
// lines, as read_pass; ymm: 16 loads into b0..b15, one accumulator per half line, so every load
// still feeds its own dependency chain once per segment. The default (zmm, 1 stream, no prefetch)
// is read_pass itself.
//
// Disassembly (objdump -d of the campaign build line, gcc 11.4.1), instructions in each function's
// innermost loop:
//   rd_512_s1 (read_pass)       8 vaddpd mem,zmm and nothing else vector: the loop the read kernel
//                               had when read_pass was inlined in run_read
//   rd_512_sS                   8S vaddpd mem,zmm (16 / 32 / 64 for S = 2 / 4 / 8)
//   rd_256_sS                   16S vaddpd mem,ymm (16 / 32 / 64 / 128 for S = 1 / 2 / 4 / 8)
//   rd_W_sS_p0, rd_W_sS_p1      the same adds and 8S prefetcht0 / prefetcht1 (one per line); no
//                               prefetch instruction anywhere in the other rd_ functions
//   mw_512_nt_uU, mw_256_nt_uU  U / 2U vmovntpd zmm / ymm and no loads; mw_*_reg_uU the same count
//                               of vmovapd stores
//   run_spin._omp_fn.0          (the spin loops inlined) a pause loop, a loop of 12 vfmadd zmm and
//                               a loop of rdtsc + tpause
// The triad, copy and mix functions of earlier versions compile to the same instructions as before.
typedef double (*read_fn)(const double *, size_t, size_t);

static double rd_512_s1(const double *p, size_t n, size_t pfd) {
  (void)pfd;
  return read_pass(p, n);
}

#define RD_512_ACC __m512d a0 = _mm512_setzero_pd(), a1 = a0, a2 = a0, a3 = a0, a4 = a0, a5 = a0, a6 = a0, a7 = a0;
#define RD_512_LINES(r)                                                                            \
  a0 = _mm512_add_pd(a0, _mm512_load_pd((r)));                                                     \
  a1 = _mm512_add_pd(a1, _mm512_load_pd((r) + 8));                                                 \
  a2 = _mm512_add_pd(a2, _mm512_load_pd((r) + 16));                                                \
  a3 = _mm512_add_pd(a3, _mm512_load_pd((r) + 24));                                                \
  a4 = _mm512_add_pd(a4, _mm512_load_pd((r) + 32));                                                \
  a5 = _mm512_add_pd(a5, _mm512_load_pd((r) + 40));                                                \
  a6 = _mm512_add_pd(a6, _mm512_load_pd((r) + 48));                                                \
  a7 = _mm512_add_pd(a7, _mm512_load_pd((r) + 56));
#define RD_512_SUM                                                                                 \
  _mm512_reduce_add_pd(_mm512_add_pd(_mm512_add_pd(_mm512_add_pd(a0, a1), _mm512_add_pd(a2, a3)), \
                                     _mm512_add_pd(_mm512_add_pd(a4, a5), _mm512_add_pd(a6, a7))))

static inline double hsum256(__m256d v) {
  __m128d x = _mm_add_pd(_mm256_castpd256_pd128(v), _mm256_extractf128_pd(v, 1));
  return _mm_cvtsd_f64(_mm_add_sd(x, _mm_unpackhi_pd(x, x)));
}
#define RD_256_ACC                                                                                 \
  __m256d b0 = _mm256_setzero_pd(), b1 = b0, b2 = b0, b3 = b0, b4 = b0, b5 = b0, b6 = b0, b7 = b0, \
          b8 = b0, b9 = b0, b10 = b0, b11 = b0, b12 = b0, b13 = b0, b14 = b0, b15 = b0;
#define RD_256_LINES(r)                                                                            \
  b0 = _mm256_add_pd(b0, _mm256_load_pd((r)));                                                     \
  b1 = _mm256_add_pd(b1, _mm256_load_pd((r) + 4));                                                 \
  b2 = _mm256_add_pd(b2, _mm256_load_pd((r) + 8));                                                 \
  b3 = _mm256_add_pd(b3, _mm256_load_pd((r) + 12));                                                \
  b4 = _mm256_add_pd(b4, _mm256_load_pd((r) + 16));                                                \
  b5 = _mm256_add_pd(b5, _mm256_load_pd((r) + 20));                                                \
  b6 = _mm256_add_pd(b6, _mm256_load_pd((r) + 24));                                                \
  b7 = _mm256_add_pd(b7, _mm256_load_pd((r) + 28));                                                \
  b8 = _mm256_add_pd(b8, _mm256_load_pd((r) + 32));                                                \
  b9 = _mm256_add_pd(b9, _mm256_load_pd((r) + 36));                                                \
  b10 = _mm256_add_pd(b10, _mm256_load_pd((r) + 40));                                              \
  b11 = _mm256_add_pd(b11, _mm256_load_pd((r) + 44));                                              \
  b12 = _mm256_add_pd(b12, _mm256_load_pd((r) + 48));                                              \
  b13 = _mm256_add_pd(b13, _mm256_load_pd((r) + 52));                                              \
  b14 = _mm256_add_pd(b14, _mm256_load_pd((r) + 56));                                              \
  b15 = _mm256_add_pd(b15, _mm256_load_pd((r) + 60));
#define RD_256_SUM                                                                                 \
  hsum256(_mm256_add_pd(                                                                           \
      _mm256_add_pd(_mm256_add_pd(_mm256_add_pd(b0, b1), _mm256_add_pd(b2, b3)),                   \
                    _mm256_add_pd(_mm256_add_pd(b4, b5), _mm256_add_pd(b6, b7))),                  \
      _mm256_add_pd(_mm256_add_pd(_mm256_add_pd(b8, b9), _mm256_add_pd(b10, b11)),                 \
                    _mm256_add_pd(_mm256_add_pd(b12, b13), _mm256_add_pd(b14, b15)))))

#define READK(NAME, W, S, DOPF, HINT)                                                              \
  static double NAME(const double *p, size_t n, size_t pfd) {                                      \
    const size_t seg = n / S;                                                                      \
    RD_##W##_ACC                                                                                   \
    for (size_t i = 0; i < seg; i += 64) {                                                         \
      _Pragma("GCC unroll 8") for (int s = 0; s < S; ++s) {                                        \
        const double *r = p + (size_t)s * seg + i;                                                 \
        if (DOPF)                                                                                  \
          _Pragma("GCC unroll 8") for (int u = 0; u < 8; ++u)                                      \
            _mm_prefetch((const char *)(r + (pfd + u) * LINE), HINT);                              \
        RD_##W##_LINES(r)                                                                          \
      }                                                                                            \
    }                                                                                              \
    return RD_##W##_SUM;                                                                           \
  }

#define READ_PF(W, S) READK(rd_##W##_s##S##_p0, W, S, 1, PF0) READK(rd_##W##_s##S##_p1, W, S, 1, PF1)
READK(rd_512_s2, 512, 2, 0, PF0) READK(rd_512_s4, 512, 4, 0, PF0) READK(rd_512_s8, 512, 8, 0, PF0)
READK(rd_256_s1, 256, 1, 0, PF0) READK(rd_256_s2, 256, 2, 0, PF0) READK(rd_256_s4, 256, 4, 0, PF0)
READK(rd_256_s8, 256, 8, 0, PF0)
READ_PF(512, 1) READ_PF(512, 2) READ_PF(512, 4) READ_PF(512, 8)
READ_PF(256, 1) READ_PF(256, 2) READ_PF(256, 4) READ_PF(256, 8)

#define READ_ROW(W, S) {rd_##W##_s##S, rd_##W##_s##S##_p0, rd_##W##_s##S##_p1}
// [width 512|256][streams 1,2,4,8][prefetch none|L1|L2]
static const read_fn READ_TABLE[2][4][3] = {
    {READ_ROW(512, 1), READ_ROW(512, 2), READ_ROW(512, 4), READ_ROW(512, 8)},
    {READ_ROW(256, 1), READ_ROW(256, 2), READ_ROW(256, 4), READ_ROW(256, 8)}};

struct ReadCtx {
  read_fn fn;
  double **own, *acc;
  size_t m, pf;
};

static void read_all(void *v) {
  const struct ReadCtx *c = v;
#pragma omp parallel
  {
    const int t = omp_get_thread_num();
    c->acc[t] += c->fn(c->own[t], c->m, c->pf);
  }
}

static int run_read(const char *label, int mode, const char *init, size_t total, int width, size_t pf,
                    int hint, int streams) {
  int si = -1;
  const int stream_counts[] = {1, 2, 4, 8};
  for (int i = 0; i < 4; ++i)
    if (stream_counts[i] == streams) si = i;
  if (si < 0 || (width != 512 && width != 256) || (pf && hint != 0 && hint != 1)) return 2;
  const int threads = omp_get_max_threads();
  const size_t unit = 64 * (size_t)streams; // every segment whole 8-line iterations
  const size_t m = total / threads / unit * unit; // doubles per thread
  double **own = calloc(threads, sizeof *own);
  double *ref = calloc(threads, sizeof *ref), *acc = calloc(threads, sizeof *acc);
#pragma omp parallel
  {
    const int t = omp_get_thread_num();
    double *p = grab(m * sizeof(double));
    double sum = 0;
    for (size_t i = 0; i < m; ++i) {
      p[i] = fill(mode, 3, i + (size_t)t * m);
      sum += p[i];
    }
    own[t] = p;
    ref[t] = sum;
  }
  struct ReadCtx ctx = {READ_TABLE[width == 256][si][pf ? 1 + (hint == 1) : 0], own, acc, m, pf};
  struct Run run = {0};
  run_plan(&run, read_all, &ctx);
  const int ntimes = run.n;
  size_t wrong = 0;
  for (int t = 0; t < threads; ++t) {
    const double want = ref[t] * ntimes, err = acc[t] - want;
    wrong += !(err <= want * 1e-9 && err >= -want * 1e-9) && want != 0;
    if (want == 0 && acc[t] != 0) ++wrong;
  }
  char variant[64] = "p8", tail[64];
  if (width == 256) strcat(variant, "w256");
  if (streams > 1) snprintf(variant + strlen(variant), sizeof variant - strlen(variant), "s%d", streams);
  if (pf) snprintf(variant + strlen(variant), sizeof variant - strlen(variant), "pf%zuh%d", pf, hint);
  snprintf(tail, sizeof tail, ",\"width\":%d,\"streams\":%d", width, streams);
  report_ext(label, "read", variant, "none", pf, pf ? hint : 0, init, m * threads, threads, &run, wrong,
             8.0 * m * threads, "", tail);
  free_run(&run);
  return wrong ? 1 : 0;
}

// E7 kernels: one write stream and K read streams, U cache lines per iteration, zmm or ymm vectors.
// Every read stream is loaded before the first store, so the stores never wait on the loads of the
// same iteration; `bs` holds the K read pointers and the loop copies them to locals.
typedef void (*mix_fn)(double *restrict, const double *const *, size_t, size_t);

#define MIXK(NAME, VT, VL, LOADF, STOREF, FMAF, SET1F, U, K)                                       \
  static void NAME(double *restrict a, const double *const *bs, size_t l0, size_t l1) {            \
    enum { NV = U * (LINE / VL) };                                                                 \
    const VT s = SET1F(3.0);                                                                       \
    const double *p[K];                                                                            \
    for (int k = 0; k < K; ++k) p[k] = bs[k];                                                      \
    for (size_t l = l0; l < l1; l += U) {                                                          \
      VT x[NV];                                                                                    \
      _Pragma("GCC unroll 32") for (int v = 0; v < NV; ++v) x[v] = LOADF(p[0] + l * LINE + v * VL); \
      _Pragma("GCC unroll 4") for (int k = 1; k < K; ++k)                                          \
        _Pragma("GCC unroll 32") for (int v = 0; v < NV; ++v)                                      \
          x[v] = FMAF(s, LOADF(p[k] + l * LINE + v * VL), x[v]);                                   \
      _Pragma("GCC unroll 32") for (int v = 0; v < NV; ++v) STOREF(a + l * LINE + v * VL, x[v]);   \
    }                                                                                              \
  }

#define MIX_ALL(U, K)                                                                              \
  MIXK(mx_512_reg_u##U##_k##K, __m512d, 8, _mm512_load_pd, _mm512_store_pd, _mm512_fmadd_pd,       \
       _mm512_set1_pd, U, K)                                                                       \
  MIXK(mx_512_nt_u##U##_k##K, __m512d, 8, _mm512_load_pd, _mm512_stream_pd, _mm512_fmadd_pd,       \
       _mm512_set1_pd, U, K)                                                                       \
  MIXK(mx_256_reg_u##U##_k##K, __m256d, 4, _mm256_load_pd, _mm256_store_pd, _mm256_fmadd_pd,       \
       _mm256_set1_pd, U, K)                                                                       \
  MIXK(mx_256_nt_u##U##_k##K, __m256d, 4, _mm256_load_pd, _mm256_stream_pd, _mm256_fmadd_pd,       \
       _mm256_set1_pd, U, K)

#define MIX_U(U) MIX_ALL(U, 1) MIX_ALL(U, 2) MIX_ALL(U, 3) MIX_ALL(U, 4)
MIX_U(1) MIX_U(2) MIX_U(4) MIX_U(8) MIX_U(16)

#define MIX_ROW(W, ST, U) {mx_##W##_##ST##_u##U##_k1, mx_##W##_##ST##_u##U##_k2, \
                           mx_##W##_##ST##_u##U##_k3, mx_##W##_##ST##_u##U##_k4}
#define MIX_UROWS(W, ST) {MIX_ROW(W, ST, 1), MIX_ROW(W, ST, 2), MIX_ROW(W, ST, 4), MIX_ROW(W, ST, 8), \
                          MIX_ROW(W, ST, 16)}
// [width 512|256][store reg|nt][unroll 1,2,4,8,16][reads 1..4]
static const mix_fn MIX_TABLE[2][2][5][4] = {{MIX_UROWS(512, reg), MIX_UROWS(512, nt)},
                                              {MIX_UROWS(256, reg), MIX_UROWS(256, nt)}};

// --reads 0: the write stream alone, every element set to 3.0 (U cache lines per iteration).
#define MIXW(NAME, VT, VL, STOREF, SET1F, U)                                                       \
  static void NAME(double *restrict a, const double *const *bs, size_t l0, size_t l1) {            \
    (void)bs;                                                                                      \
    enum { NV = U * (LINE / VL) };                                                                 \
    const VT s = SET1F(3.0);                                                                       \
    for (size_t l = l0; l < l1; l += U)                                                            \
      _Pragma("GCC unroll 32") for (int v = 0; v < NV; ++v) STOREF(a + l * LINE + v * VL, s);      \
  }
#define MIXW_ALL(U)                                                                                \
  MIXW(mw_512_reg_u##U, __m512d, 8, _mm512_store_pd, _mm512_set1_pd, U)                            \
  MIXW(mw_512_nt_u##U, __m512d, 8, _mm512_stream_pd, _mm512_set1_pd, U)                            \
  MIXW(mw_256_reg_u##U, __m256d, 4, _mm256_store_pd, _mm256_set1_pd, U)                            \
  MIXW(mw_256_nt_u##U, __m256d, 4, _mm256_stream_pd, _mm256_set1_pd, U)
MIXW_ALL(1) MIXW_ALL(2) MIXW_ALL(4) MIXW_ALL(8) MIXW_ALL(16)

#define MIXW_ROW(W, ST) {mw_##W##_##ST##_u1, mw_##W##_##ST##_u2, mw_##W##_##ST##_u4, mw_##W##_##ST##_u8, \
                         mw_##W##_##ST##_u16}
// [width 512|256][store reg|nt][unroll 1,2,4,8,16]
static const mix_fn MIX0_TABLE[2][2][5] = {{MIXW_ROW(512, reg), MIXW_ROW(512, nt)},
                                            {MIXW_ROW(256, reg), MIXW_ROW(256, nt)}};

struct MixCtx {
  mix_fn fn;
  double *a;
  const double *const *bs;
  size_t blocks, unit;
  int threads, nt;
};

static void mix_all(void *v) {
  const struct MixCtx *c = v;
#pragma omp parallel
  {
    const int t = omp_get_thread_num();
    c->fn(c->a, c->bs, c->blocks * t / c->threads * c->unit, c->blocks * (t + 1) / c->threads * c->unit);
    if (c->nt) _mm_sfence();
  }
}

static int run_mix(const char *label, int mode, const char *init, size_t elements, int reads, int unroll,
                   int width, int nt, size_t pad) {
  int ui = -1;
  const int unrolls[] = {1, 2, 4, 8, 16};
  for (int i = 0; i < 5; ++i)
    if (unrolls[i] == unroll) ui = i;
  if (ui < 0 || reads < 0 || reads > 4 || (width != 512 && width != 256)) return 2;
  const mix_fn fn = reads ? MIX_TABLE[width == 256][nt][ui][reads - 1] : MIX0_TABLE[width == 256][nt][ui];
  const size_t unit = 16; // lines, so every unroll sees whole iterations in every thread's block
  const size_t lines = elements / LINE / unit * unit;
  elements = lines * LINE;
  const size_t bytes = elements * sizeof(double), slack = (size_t)(reads + 1) * pad * 64;
  double *base[5], *arr[5]; // arr[0] is the written array, arr[1..reads] the read ones
  for (int j = 0; j <= reads; ++j) {
    base[j] = grab(bytes + slack);
    arr[j] = base[j] + (size_t)j * pad * LINE;
  }
  const double *bs[4] = {0};
  for (int k = 0; k < reads; ++k) bs[k] = arr[k + 1];
  const int threads = omp_get_max_threads();
  const size_t blocks = lines / unit;

#pragma omp parallel
  {
    const int t = omp_get_thread_num();
    const size_t l0 = blocks * t / threads * unit, l1 = blocks * (t + 1) / threads * unit;
    for (size_t i = l0 * LINE; i < l1 * LINE; ++i) {
      arr[0][i] = 0.0;
      for (int k = 0; k < reads; ++k) arr[k + 1][i] = fill(mode, k < 2 ? k + 1 : 3, i);
    }
  }

  struct MixCtx ctx = {fn, arr[0], bs, blocks, unit, threads, nt};
  struct Run run = {0};
  run_plan(&run, mix_all, &ctx);

  size_t wrong = 0;
  if (reads == 0) {
#pragma omp parallel for schedule(static) reduction(+ : wrong)
    for (size_t i = 0; i < elements; ++i) wrong += arr[0][i] != 3.0;
  } else {
#pragma omp parallel for schedule(static) reduction(+ : wrong)
    for (size_t i = 0; i < elements; ++i) {
      double want = bs[0][i];
      for (int k = 1; k < reads; ++k) want += 3.0 * bs[k][i];
      const double err = arr[0][i] - want;
      wrong += err > 1e-12 || err < -1e-12;
    }
  }

  char variant[32], extra[160];
  snprintf(variant, sizeof variant, "w%du%dk%d", width, unroll, reads);
  snprintf(extra, sizeof extra, "\"reads\":%d,\"unroll\":%d,\"width\":%d,\"pad_lines\":%zu,", reads, unroll,
           width, pad);
  report_ext(label, "mix", variant, nt ? "nt" : "reg", 0, 0, init, elements, threads, &run, wrong,
             8.0 * (reads + 1) * elements, extra, "");
  for (int j = 0; j <= reads; ++j) free(base[j]);
  free_run(&run);
  return wrong ? 1 : 0;
}

// ---- --kernel spin: power without memory traffic, for idle cores beside a bandwidth process. ----
// Every thread loops until a common deadline; an iteration is 256 PAUSEs (counted as 256), one
// 12-chain zmm FMA step (12 FMAs; the chains converge to 1, so no overflow or denormals) or one
// TPAUSE in C0.2 of at most 100000 TSC ticks. The deadline is checked between batches.
#ifdef __WAITPKG__
#define WAITPKG_FN
#else
#define WAITPKG_FN __attribute__((target("waitpkg")))
#endif

static unsigned long long spin_pause(double until) {
  unsigned long long n = 0;
  do {
    for (int i = 0; i < 256; ++i) _mm_pause();
    n += 256;
  } while (omp_get_wtime() < until);
  return n;
}

#define FMA12                                                                                      \
  x0 = _mm512_fmadd_pd(x0, m, c); x1 = _mm512_fmadd_pd(x1, m, c); x2 = _mm512_fmadd_pd(x2, m, c);  \
  x3 = _mm512_fmadd_pd(x3, m, c); x4 = _mm512_fmadd_pd(x4, m, c); x5 = _mm512_fmadd_pd(x5, m, c);  \
  x6 = _mm512_fmadd_pd(x6, m, c); x7 = _mm512_fmadd_pd(x7, m, c); x8 = _mm512_fmadd_pd(x8, m, c);  \
  x9 = _mm512_fmadd_pd(x9, m, c); x10 = _mm512_fmadd_pd(x10, m, c); x11 = _mm512_fmadd_pd(x11, m, c);

static unsigned long long spin_fma(double until, double *checksum) {
  const __m512d m = _mm512_set1_pd(0.999999), c = _mm512_set1_pd(1e-6);
  __m512d x0 = _mm512_set1_pd(1.0), x1 = _mm512_set1_pd(1.01), x2 = _mm512_set1_pd(1.02),
          x3 = _mm512_set1_pd(1.03), x4 = _mm512_set1_pd(1.04), x5 = _mm512_set1_pd(1.05),
          x6 = _mm512_set1_pd(1.06), x7 = _mm512_set1_pd(1.07), x8 = _mm512_set1_pd(1.08),
          x9 = _mm512_set1_pd(1.09), x10 = _mm512_set1_pd(1.10), x11 = _mm512_set1_pd(1.11);
  unsigned long long n = 0;
  do {
    for (int i = 0; i < 1024; ++i) { FMA12 }
    n += 1024;
  } while (omp_get_wtime() < until);
  const __m512d s = _mm512_add_pd(
      _mm512_add_pd(_mm512_add_pd(_mm512_add_pd(x0, x1), _mm512_add_pd(x2, x3)),
                    _mm512_add_pd(_mm512_add_pd(x4, x5), _mm512_add_pd(x6, x7))),
      _mm512_add_pd(_mm512_add_pd(x8, x9), _mm512_add_pd(x10, x11)));
  *checksum = _mm512_reduce_add_pd(s);
  return n;
}

WAITPKG_FN static unsigned long long spin_tpause(double until) {
  unsigned long long n = 0;
  do {
    _tpause(0 /* C0.2 */, __rdtsc() + 100000);
    ++n;
  } while (omp_get_wtime() < until);
  return n;
}

static int run_spin(const char *label, const char *type) {
  const int kind = !strcmp(type, "pause") ? 0 : !strcmp(type, "fma") ? 1 : !strcmp(type, "tpause") ? 2 : -1;
  if (kind < 0 || P.seconds <= 0) return 2;
  const int threads = omp_get_max_threads();
  unsigned long long *count = calloc(threads, sizeof *count);
  double *sums = calloc(threads, sizeof *sums);
  struct Run run = {0};
  wait_start(&run);
  const double epoch0 = realtime(), t0 = omp_get_wtime(), until = t0 + P.seconds;
#pragma omp parallel
  {
    const int t = omp_get_thread_num();
    if (kind == 0) count[t] = spin_pause(until);
    else if (kind == 1) count[t] = spin_fma(until, &sums[t]);
    else count[t] = spin_tpause(until);
  }
  const double elapsed = omp_get_wtime() - t0;
  unsigned long long total = 0;
  double checksum = 0;
  for (int t = 0; t < threads; ++t) {
    total += count[t];
    checksum += sums[t];
  }
  run.epoch0 = epoch0;
  json_begin();
  fprintf(J, "{\"label\":");
  put_str(label);
  fprintf(J, ",\"kernel\":\"spin\",\"spin\":\"%s\",\"threads\":%d,\"seconds\":%.6g,\"wrong\":0,"
         "\"iterations\":%llu,\"iterations_per_thread\":[",
         type, threads, P.seconds, total);
  for (int t = 0; t < threads; ++t) fprintf(J, "%s%llu", t ? "," : "", count[t]);
  fprintf(J, "],\"checksum\":%.17g,\"elapsed_s\":%.6f,\"epoch0\":%.6f,\"omp_wait_policy\":", checksum, elapsed,
         epoch0);
  const char *wait = getenv("OMP_WAIT_POLICY");
  put_str(wait ? wait : "");
  fprintf(J, ",\"thp\":%d,\"pid\":%ld", g_thp, (long)getpid());
  if (P.start_at > 0) fprintf(J, ",\"start_at\":%.6f", P.start_at);
  if (run.late >= 0) fprintf(J, ",\"late_start_s\":%.6f", run.late);
  fprintf(J, "}\n");
  json_end();
  free(count);
  free(sums);
  return 0;
}

// ---- Triad and Copy (the original kernels), one pass as a pass function. ----
struct TriadCtx {
  triad_fn tf;
  copy_fn cf;
  double *a, *b, *c;
  size_t elements, lines, unit, pf;
  int threads, triad, plain, nt;
};

static void triad_all(void *v) {
  const struct TriadCtx *x = v;
  double *a = x->a, *b = x->b, *c = x->c;
  const size_t elements = x->elements;
  if (x->plain) {
    if (x->triad) {
#pragma omp parallel for schedule(static)
      for (size_t i = 0; i < elements; ++i) a[i] = b[i] + 3.0 * c[i];
    } else {
#pragma omp parallel for schedule(static)
      for (size_t i = 0; i < elements; ++i) a[i] = b[i];
    }
  } else {
#pragma omp parallel
    {
      const int t = omp_get_thread_num();
      const size_t blocks = x->lines / x->unit;
      const size_t l0 = blocks * t / x->threads * x->unit, l1 = blocks * (t + 1) / x->threads * x->unit;
      if (x->triad) x->tf(a, b, c, l0, l1, x->pf);
      else x->cf(a, b, l0, l1, x->pf);
      if (x->nt) _mm_sfence();
    }
  }
}

int main(int argc, char **argv) {
  const char *kernel = "triad", *variant = "u4", *store = "nt", *label = "run", *init = "const";
  const char *spin = "pause";
  size_t elements = 160000000, pf = 0;
  int ntimes = 100, hint = 0, reads = 2, unroll = 8, width = 512, streams = 1;
  size_t pad = 0;
  for (int i = 1; i + 1 < argc; i += 2) {
    const char *k = argv[i], *v = argv[i + 1];
    if (!strcmp(k, "--kernel")) kernel = v;
    else if (!strcmp(k, "--variant")) variant = v;
    else if (!strcmp(k, "--store")) store = v;
    else if (!strcmp(k, "--label")) label = v;
    else if (!strcmp(k, "--elements")) elements = strtoull(v, 0, 10);
    else if (!strcmp(k, "--ntimes")) ntimes = atoi(v);
    else if (!strcmp(k, "--pf")) pf = strtoull(v, 0, 10);
    else if (!strcmp(k, "--hint")) hint = atoi(v);
    else if (!strcmp(k, "--init")) init = v;
    else if (!strcmp(k, "--reads")) reads = atoi(v);
    else if (!strcmp(k, "--unroll")) unroll = atoi(v);
    else if (!strcmp(k, "--width")) width = atoi(v);
    else if (!strcmp(k, "--pad")) pad = strtoull(v, 0, 10);
    else if (!strcmp(k, "--seconds")) P.seconds = strtod(v, 0);
    else if (!strcmp(k, "--start-at")) P.start_at = strtod(v, 0);
    else if (!strcmp(k, "--streams")) streams = atoi(v);
    else if (!strcmp(k, "--spin")) spin = v;
    else if (!strcmp(k, "--out")) g_out = v;
    else if (!strcmp(k, "--thp")) {
      g_thp = atoi(v);
      if (g_thp < -1 || g_thp > 1) return 2;
    } else if (!strcmp(k, "--burst")) {
      if (sscanf(v, "%lf,%lf,%d", &P.on, &P.off, &P.cycles) != 3 || !(P.on > 0) || !(P.off >= 0) ||
          P.cycles < 1)
        return 2;
    } else { fprintf(stderr, "unknown option %s\n", k); return 2; }
  }
  P.ntimes = ntimes;
  if (P.seconds < 0 || P.start_at < 0) return 2;
  if (!strcmp(kernel, "spin")) return run_spin(label, spin);
  int mode = -1;
  const char *modes[] = {"const", "varied", "random", "zero"};
  for (int m = 0; m < 4; ++m)
    if (!strcmp(init, modes[m])) mode = m;
  const int counted = P.seconds == 0 && P.cycles == 0; // --ntimes sets the count
  if (mode < 0 || (counted && ntimes < 3)) return 2;
  if (!strcmp(kernel, "read")) return run_read(label, mode, init, elements, width, pf, hint, streams);
  if (!strcmp(kernel, "mix"))
    return run_mix(label, mode, init, elements, reads, unroll, width, !strcmp(store, "nt"), pad);
  const int triad = !strcmp(kernel, "triad"), nt = !strcmp(store, "nt");
  const int plain = !strcmp(variant, "plain"), u4 = !strcmp(variant, "u4");
  if (!triad && strcmp(kernel, "copy")) return 2;
  const int u1r = !strcmp(variant, "u1r");
  if (!plain && !u4 && !u1r && strcmp(variant, "u1")) return 2;
  if (u1r && (!triad || !nt)) return 2;
  if (plain && nt) return 2; // the compiler loop has no non-temporal form
  if (counted && ntimes < 3) return 2;
  const size_t unit = 4; // lines, so every variant sees whole iterations
  const size_t lines = elements / LINE / unit * unit;
  elements = lines * LINE;
  const size_t bytes = elements * sizeof(double);
  double *a = grab(bytes), *b = grab(bytes), *c = triad ? grab(bytes) : 0;
  const int threads = omp_get_max_threads();

  // Static partition in units of `unit` lines, the same one the timed loop uses, so each page is
  // first touched by the thread that will stream it.
#pragma omp parallel
  {
    const int t = omp_get_thread_num();
    const size_t blocks = lines / unit;
    const size_t l0 = blocks * t / threads * unit, l1 = blocks * (t + 1) / threads * unit;
    for (size_t i = l0 * LINE; i < l1 * LINE; ++i) {
      a[i] = 0.0;
      b[i] = fill(mode, 1, i);
      if (c) c[i] = fill(mode, 2, i);
    }
  }

  triad_fn tf = 0;
  copy_fn cf = 0;
  G.a = a; G.b = b; G.c = c;
  if (u1r) tf = t_u1r_nt;
  else if (!plain) {
    const int idx = (u4 ? 2 : 0) + (nt ? 1 : 0);
    if (triad) {
      static triad_fn plainset[] = {t_u1_reg, t_u1_nt, t_u4_reg, t_u4_nt};
      static triad_fn p0[] = {t_u4_reg_p0, t_u4_nt_p0}, p1[] = {t_u4_reg_p1, t_u4_nt_p1};
      tf = plainset[idx];
      if (pf) tf = (hint ? p1 : p0)[nt];
    } else {
      static copy_fn plainset[] = {c_u1_reg, c_u1_nt, c_u4_reg, c_u4_nt};
      static copy_fn p0[] = {c_u4_reg_p0, c_u4_nt_p0}, p1[] = {c_u4_reg_p1, c_u4_nt_p1};
      cf = plainset[idx];
      if (pf) cf = (hint ? p1 : p0)[nt];
    }
    if (pf && !u4) return 2; // prefetch variants are 4-line only
  }

  struct TriadCtx ctx = {tf, cf, a, b, c, elements, lines, unit, pf, threads, triad, plain, nt};
  struct Run run = {0};
  run_plan(&run, triad_all, &ctx);

  // Every element of a must hold the kernel's result (3.5 for Triad, 2.0 for Copy).
  size_t wrong = 0;
#pragma omp parallel for schedule(static) reduction(+ : wrong)
  for (size_t i = 0; i < elements; ++i) {
    const double want = triad ? b[i] + 3.0 * c[i] : b[i];
    const double err = a[i] - want;
    wrong += err > 1e-12 || err < -1e-12;
  }

  report(label, kernel, variant, store, pf, hint, init, elements, threads, &run, wrong,
         (triad ? 24.0 : 16.0) * elements);
  free_run(&run);
  return wrong ? 1 : 0;
}
