# Architecture

## Compilation path

```text
kernels/matmul.mlir
    │ actual C++ --tile-matmul pass, MLIR verifier
    ▼
SCF loops + arith + memref + masked vector operations
    │ standard MLIR conversion passes
    ▼
LLVM dialect → mlir-translate → LLVM IR
    │ clang++-19 -O3 -ffp-contract=off -mno-fma
    ├── native assembly
    └── shared library + checked C ABI
            │ ctypes, owned float32 buffers
            ▼
NumPy ordered oracle / protected pages / measurements
            │ complete immutable report + hash inventory
            ▼
loopback read-only review server
```

`src/TileMatmulPass.cpp` operates on MLIR operations and builders. It does not print replacement IR strings. `tile-opt` is an actual `MlirOptMain` driver linked to MLIR and LLVM. The full standard conversion sequence and exact native commands are retained for each configuration in the selected report.

## Transformation

The accepted operation is a canonical buffer `linalg.matmul` with f32 rank-two host memrefs, inner stride statically one, and a unit `tile.noalias` function attribute. Canonical indexing maps and the multiply/accumulate body are checked explicitly. This avoids silently transforming a named operation whose cached maps or scalar body have been altered. LLVM/MLIR's own verifier rejects some malformed bodies before the custom pass runs; evidence identifies the actual diagnostic rather than attributing every rejection to custom code.

The scalar reference lowering uses i/j/k loops. Tiled lowering iterates tile-M, tile-N, row, vector-column, tile-K and K. Dynamic ends use unsigned minima. Each output vector is loaded from C once, carried through ascending K, then stored once. Width-sized predicates mask the active N lanes for both initial C and B loads and the final C store. M and K use scalar loop boundaries. Tiles do not need to be multiples of the vector width: the 3×5×7 / 4-lane configuration exercises that boundary.

No reduction tree, reassociation or FMA is introduced. The vectorization is across independent output columns, not across the reduction dimension. This preserves the specified accumulation order while allowing LLVM's CPU backend to select instructions. Width 8 or 16 in MLIR does not assert an AVX instruction width: the generic x86-64 backend may legalize to narrower SIMD operations. The workbench exposes the actual assembly.

## Safety boundaries

Compiler legality checks prove only the declared input subset. The function attribute is a caller promise when invoking generated MLIR directly. The public checked native wrapper validates disjoint accessed ranges, dimensions, offsets, strides, capacities, alignment and the FP environment. It conservatively treats each matrix's accessed bounding interval as a span, including row padding between active elements; some non-overlapping strided layouts are therefore rejected.

Python owns separate backing arrays and checks unchanged inputs/padding after execution. Protected-page subprocesses exercise masked tails without relying only on canaries. The injected bad LLVM IR runs only as an explicit test fixture in child processes; it is not a selectable production pass mode.

The ctypes loader verifies the expected library hash before loading a locally built artifact. It does not accept uploaded libraries and is not a security sandbox. Concurrent hostile replacement, fabricated hash manifests and arbitrary native pointers are outside the trusted-local-workspace boundary.

## Evidence lifecycle

Compilation and verification write to ignored `runtime/<run-id>`. A report run copies textual artifacts and results to a new `reports/bundles/<run-id>` directory, creates an inventory, and atomically replaces `reports/current.json` only after completion. A crash before pointer replacement leaves the last accepted bundle selected; an incomplete new directory may remain for inspection. Runtime native binaries and Docker layers are not committed.

The server validates the pointer, exact artifact set and every SHA-256, then caches that bundle in memory. It remains consistent if another process publishes a new bundle. Restarting selects the newly accepted bundle. Corrupt or incomplete data prevents startup; the server does not fall back silently. It binds only loopback and serves an explicit path whitelist. There is no compile endpoint, file upload, arbitrary filesystem route or remote authentication claim.

`scripts/audit_report.py` independently recomputes medians, the 21-sample p90, baseline ratios and outcome labels with Python's standard library, and binds artifacts back to compiler sources. This verifies internal consistency, not authenticity against a malicious author. Actual native execution is independently exercised by CI rather than inferred from JSON.

## Deliberate scope choices

The baseline and all tiled kernels share the same strict arithmetic contract and checked call boundary. No external BLAS comparison is claimed. Unconditional masking and dynamic loops add overhead on small matrices; those regressions remain in the benchmark. A full-tile fast path or target-specific tuning would be plausible follow-up work, but neither is represented as implemented.
