// Checked CPU boundary for generated MLIR kernels. All sizes are element counts.
#include <algorithm>
#include <cfenv>
#include <chrono>
#include <cstdint>
#include <cstring>
#include <limits>
#include <new>
#include <vector>
#include <xmmintrin.h>

struct MatrixView {
  float *base;
  int64_t capacity, offset, rows, cols, rowStride;
};

struct Descriptor {
  float *allocated, *aligned;
  int64_t offset, sizes[2], strides[2];
};

extern "C" void _mlir_ciface_matmul(Descriptor *, Descriptor *, Descriptor *);

namespace {
struct Span {
  uintptr_t begin, end;
};

int validateOne(const MatrixView &v, Span &span) {
  constexpr int64_t maxDimension = 1 << 20;
  constexpr int64_t maxCapacity = 1LL << 30;
  if (v.rows < 0 || v.cols < 0 || v.rows > maxDimension || v.cols > maxDimension ||
      v.rowStride < v.cols || v.rowStride < 0 || v.offset < 0 || v.capacity < 0 ||
      v.capacity > maxCapacity || v.offset > v.capacity)
    return 2;
  uint64_t count = 0;
  if (v.rows && v.cols) {
    // Bound before multiply. A caller-provided capacity must describe real storage.
    if (v.rows > 1 &&
        static_cast<uint64_t>(v.rowStride) > static_cast<uint64_t>(v.capacity) / (v.rows - 1))
      return 4;
    count = static_cast<uint64_t>(v.rows - 1) * v.rowStride + v.cols;
  }
  if (count > static_cast<uint64_t>(v.capacity - v.offset))
    return 4;
  if (v.capacity && !v.base)
    return 1;
  uintptr_t address = reinterpret_cast<uintptr_t>(v.base);
  if (address % alignof(float))
    return 4;
  if (static_cast<uint64_t>(v.capacity) >
      (std::numeric_limits<uintptr_t>::max() - address) / sizeof(float))
    return 4;
  uint64_t endElements = static_cast<uint64_t>(v.offset) + count;
  if (endElements > (std::numeric_limits<uintptr_t>::max() - address) / sizeof(float))
    return 4;
  span = {address + static_cast<uintptr_t>(v.offset) * sizeof(float),
          address + static_cast<uintptr_t>(endElements) * sizeof(float)};
  return 0;
}

bool overlaps(Span a, Span b) {
  return a.begin != a.end && b.begin != b.end && a.begin < b.end && b.begin < a.end;
}

Descriptor descriptor(const MatrixView &v) {
  return {v.base, v.base, v.offset, {v.rows, v.cols}, {v.rowStride, 1}};
}
} // namespace

extern "C" int tile_validate(const MatrixView *a, const MatrixView *b, const MatrixView *c) {
  if (!a || !b || !c)
    return 1;
  Span sa, sb, sc;
  for (auto pair : {std::make_pair(a, &sa), std::make_pair(b, &sb), std::make_pair(c, &sc)})
    if (int status = validateOne(*pair.first, *pair.second))
      return status;
  if (a->cols != b->rows || a->rows != c->rows || b->cols != c->cols)
    return 3;
  if (overlaps(sa, sb) || overlaps(sa, sc) || overlaps(sb, sc))
    return 5;
  unsigned control = _mm_getcsr();
  if (std::fegetround() != FE_TONEAREST || (control & 0x8040) != 0 || (control & 0x6000) != 0 ||
      (control & 0x1f80) != 0x1f80)
    return 6;
  return 0;
}

extern "C" int tile_run(const MatrixView *a, const MatrixView *b, const MatrixView *c) {
  int status = tile_validate(a, b, c);
  if (status)
    return status;
  auto da = descriptor(*a), db = descriptor(*b), dc = descriptor(*c);
  _mlir_ciface_matmul(&da, &db, &dc);
  return 0;
}

extern "C" uint32_t tile_fp_control() { return _mm_getcsr(); }

// Benchmarks include validation and native dispatch, exclude reset/pressure setup.
// Caller provides a measurement buffer of at least repetitions doubles.
extern "C" int tile_measure(const MatrixView *a, const MatrixView *b, const MatrixView *c,
                            int repetitions, int pressureBytes, double *nanoseconds) {
  if (repetitions < 1 || repetitions > 100 || pressureBytes < 0 ||
      pressureBytes > 128 * 1024 * 1024 || !nanoseconds)
    return 7;
  int status = tile_validate(a, b, c);
  if (status)
    return status;
  if (c->capacity > 16 * 1024 * 1024)
    return 7; // Measurement backup is bounded to 64 MiB.
  std::vector<float> original;
  std::vector<unsigned char> pressure;
  try {
    if (c->capacity)
      original.assign(c->base, c->base + c->capacity);
    pressure.assign(pressureBytes, 1);
  } catch (const std::bad_alloc &) {
    return 8;
  }
  volatile unsigned char sink = 0;
  for (int r = 0; r < repetitions; ++r) {
    if (c->capacity)
      std::memcpy(c->base, original.data(), c->capacity * sizeof(float));
    for (size_t i = 0; i < pressure.size(); i += 64) {
      pressure[i] = static_cast<unsigned char>(pressure[i] + r + 1);
      sink ^= pressure[i];
    }
    auto begin = std::chrono::steady_clock::now();
    status = tile_run(a, b, c);
    auto end = std::chrono::steady_clock::now();
    nanoseconds[r] = std::chrono::duration<double, std::nano>(end - begin).count();
    if (status)
      return status;
  }
  (void)sink;
  return 0;
}
