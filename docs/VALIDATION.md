# Validation

The accepted native run is **20261129T061621Z**, executed on 29 November 2026 with LLVM/MLIR 19.1.1 in the bounded Linux container. `reports/current.json` selects its immutable bundle. All textual artifacts, source identities and results are hash-checked before review. Local validation does not imply that a hosted CI run has already completed; the workflow re-executes the compiler after publication.

| Executed check | Result |
| --- | --- |
| Ordered numerical, input-preservation and padding checks | 104 cases × 4 compiled configurations = 416 passes |
| Compiler/verifier rejection fixtures | 14 passes, actual stderr and nonzero return codes retained |
| Native ABI rejection fixtures | 12 passes, output unchanged |
| FileCheck on generated IR | 4 passes |
| Correct-kernel protected-page subprocesses | 8 passes |
| Empty-storage/backup-limit measurement subprocesses | 4 configurations × 3 checks |
| Controlled mask-fault reduction | 9 actual subprocess observations; coordinate witness 1×1×0 |
| Independent stdlib report reconciliation | 22 retained files and 32 benchmark rows checked |
| Evidence corruption and actual HTTP tests | 10 passes |
| Desktop/mobile browser interaction | 27 passes; no JavaScript errors |

Formatting uses Ruff 0.12.12 and clang-format 19.1.7. The latter is independently version-asserted in CI, separate from the pinned native compiler version. The Docker dependency image, CMake build, direct documented `tile-opt` command, native suite, evidence audit, HTTP tests and browser captures have actually run locally.

## Native execution coverage

The correctness fixtures cover one attributed LLVM example, empty dimensions, width/tile boundaries, odd tails, nonzero C, padded rows/nonzero offsets, 80 fixed-seed random shapes and IEEE-754 edge cases. Every configuration sees the same case definitions. Result comparison uses the separately written NumPy ordered oracle, not another emitted scalar library alone.

The ABI tests deliberately violate sizes, shape agreement, capacity, overlap, stride, offset, null storage/descriptors, alignment and RNE control. A review-discovered measurement bug was fixed by rejecting null positive-capacity storage and avoiding null/zero-length C++ ranges; subprocess checks prevent an unsafe regression from terminating the main harness.

The guard-page probes place the last accessible element directly before a protected page. Correct kernels pass for K=1 and K=0. The separate deliberately mutated LLVM artifact forces on two masked loads, then actually faults with SIGSEGV. Its reduction tests zero-coordinate neighbours and labels the result **coordinate-minimal over exercised M/N/K reductions**, not globally minimal. It is not an upstream compiler bug discovery.

## Measurement protocol

Eight fixed M/N/K shapes are measured for scalar, 4-lane, 8-lane and 16-lane configurations. For each case, the protocol retains one first invocation, five untimed warm-ups, 21 measured warm repetitions and five measured cache-pressure repetitions. Configuration order is shuffled within repeated rounds using a fixed seed. Initial C is restored outside each timed invocation; every final output is validated and input/padding checks remain active.

The 32 rows contain **864 measured calls** (32 × 27), plus 160 unreported warm-up calls. Native `steady_clock` measures the checked ABI and generated kernel. It excludes Python dispatch, C reset and cache-pressure setup. The first invocation belongs to a new allocation in an already running process. The 64 MiB sweep adds cache pressure but does not guarantee hardware-cold caches.

Median and p90 summarize raw nanosecond samples. Ratios are scalar median divided by selected median. A separate paired-repetition bootstrap resamples the 21 scalar/selected round ratios 2,000 times and retains a descriptive 95% interval; it is a different statistic from ratio-of-medians. Neither an interval nor the ±10% label establishes universal speedup or statistical equivalence. Shared host load, frequency scaling, scheduling and cache topology are not controlled as in a dedicated performance laboratory.

In this retained run, eight-lane outcomes are four faster, two slower and two within the 10% band. No shapes or regressions were excluded. The stdlib auditor independently recomputes medians, p90s, ratios and labels from all raw samples. It checks interval shape/range but does not claim an independent bootstrap implementation.

## Evidence and failure handling

Ten stdlib tests include changed inventory bytes, changed IR, missing artifacts, extra/traversal paths, a manipulated ratio with a recomputed inventory, actual HTTP headers, path whitelisting and rejection of an attempted compile POST. These demonstrate fail-closed integrity and server behavior under the documented trusted-workspace model, not cryptographic author authentication.

The browser script verifies real code text, configuration switching, diagnostics, numerical-contract controls, raw timing plots, mobile overflow and absence of browser errors. The capture run records seven PNGs and an actual H.264 walkthrough. The browser record binds to the exact result bytes served. `reports/final-validation.json` records command outcomes and final media hashes when the local delivery check is run.

CI on Ubuntu 24.04 installs pinned review dependencies, independently audits committed evidence, builds the real toolchain image, runs the native suite with networking disabled, and exercises the browser. It does not benchmark for a speedup threshold or replace committed local timing evidence with variable runner timings.
