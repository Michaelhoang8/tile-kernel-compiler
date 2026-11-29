# Interview walkthrough

## A conversational explanation

“This is a small compiler project focused on one transformation I could verify thoroughly. I wrote a C++ MLIR pass that takes a constrained matrix multiply, tiles it, vectorizes across output columns and lowers it through LLVM to executable CPU code. The interesting part was handling tails and preserving floating-point order, rather than just printing plausible-looking IR. I built a workbench where you can inspect the actual source, intermediate stages, assembly and measurements from the same run.”

## Why this design?

MLIR gives structured operations for expressing loops, buffers and vector masks; LLVM supplies the native backend. I chose a narrow buffer-based matmul contract so each legality condition and numerical promise could be tested. The project demonstrates a middle-end transformation and a real CPU backend path. It is not a complete new language or a substitute for an industrial tensor compiler.

Vectorizing output columns makes each lane an independent accumulator. Keeping K ascending avoids changing the reduction tree. Separate multiply and add, disabled contraction and exact non-NaN comparisons make the arithmetic promise explicit. I did not use an approximate comparison to excuse changed summation order.

## Show three pieces of evidence

1. In **Lowering**, select source and tiled IR, then native assembly. Point out the dynamic loop ends, vector load/store masks and actual CPU instructions. The compiler binary, source and artifacts have recorded hashes.
2. In **Execution**, select the eight-lane kernel. The `3×5×7` case is slower in the retained run, while larger matrices improve. Explain that small shapes pay for dynamic/mask overhead and that the measurement includes the checked ABI. Do not turn this observation into a universal speedup claim.
3. In **Failures**, inspect the unknown-inner-stride diagnostic, then the controlled mask fault. Deliberately enabling inactive load lanes caused a protected-page crash. Reducing the dimensions retained a `1×1×0` witness: even with no multiply steps, loading the initial C vector still needs a mask.

## A useful debugging story

Review found a boundary bug in the measurement wrapper: an empty logical matrix could pass validation with null backing storage and positive declared capacity, yet the measurement code copied the full capacity. The fix tightened positive-capacity ownership checks and guarded zero-size copies. Subprocess tests now exercise null zero-capacity success, null positive-capacity rejection and excessive backup rejection for all four compiled variants. This is separate from the deliberate mask-injection example.

The fault reducer only establishes a coordinate-minimal witness over the dimensions it exercised. It does not establish the globally smallest program or input. That distinction matters when discussing crash minimization.

## Questions to prepare for

**How is the oracle independent?** It loops over K in Python and calls separate NumPy float32 multiply/add operations. It does not reuse the pass's loop construction, use BLAS matmul or reduce across K. A second stdlib audit independently recalculates the timing summaries and checks artifact bindings. Neither check alone proves every possible compiler input.

**What is not bit-equivalent?** NaN sign/payload and FP exception status flags are outside the contract. Inactive lanes can set masked flags, so claiming flag equivalence would be wrong. Signaling-NaN and trapping semantics are not supported.

**How do you know a tail did not read too far?** Padding canaries detect writes but not necessarily reads. Protected-page subprocesses put the last accessible element next to an inaccessible page. The correct kernels pass, while the deliberate unmasked-load fixture faults.

**Is a checksum a sandbox?** No. It detects accidental modification relative to the expected locally built artifact. Loading native code still trusts the workspace and toolchain. Raw C pointers also require truthful allocations; the Python wrapper owns those buffers.

**Are the timing intervals statistical proof?** No. They summarize paired repeats from one shared local run. The first invocation is not a fresh process; the 64 MiB sweep is cache pressure, not guaranteed cold cache. CPU quota is not exclusive CPU affinity. The full set includes regressions.

**What would you improve next?** Investigate a legal full-tile fast path, explicit target selection and broader shape coverage while retaining the strict contract. For a broader compiler, add more operations and structured fuzzing before claiming generality. These are future directions, not implemented features.

## Resume wording supported by this repository

“Implemented a C++ MLIR matmul lowering pass with masked vector tails, a checked native ABI and an LLVM CPU execution pipeline; verified 416 differential executions plus compiler diagnostics, protected-page boundaries and deliberately injected fault reduction.”

“Built an IR/assembly review workbench and a reproducible benchmark that retains all configuration outcomes, with source/artifact integrity checks and independent timing reconciliation.”

Use wording you can explain and reproduce. Do not claim Intel employment, GPU implementation, production traffic or a performance result beyond the documented experiment.
