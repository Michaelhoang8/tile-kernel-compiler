# Numerical and memory contract

The operation is `C[i,j] := C[i,j] + sum_k A[i,k] * B[k,j]`, with the sum specified as a sequence: start from the existing float32 C element, visit K in ascending order, round each float32 product, then separately round its addition to the accumulator. K=0 preserves C. M=0 or N=0 performs no element accesses.

## Floating point

- IEEE-754 float32 inputs and outputs; round-to-nearest, gradual underflow and masked exceptions.
- Non-NaN results must match the ordered oracle's bit patterns, including signed zeros and infinities. No relative/absolute tolerance is used to hide differences.
- NaN classification must match. NaN sign and payload are unspecified. Signaling-NaN behavior is not a supported contract.
- Exception **status flags are outside equivalence**. Inactive vector lanes can perform arithmetic such as `0 * Inf`, setting a masked invalid-operation flag even though the output lane is never stored. Trapping behavior and flag equivalence are not claimed.
- Generated LLVM IR is checked for FMA and fast/contract/reassociation markers. Native compilation disables contraction and FMA. The CPU wrapper checks RNE and MXCSR rounding, FTZ/DAZ and exception-mask control fields before dispatch.

The independent oracle uses a Python loop over K and separate NumPy float32 `multiply` and `add` calls. It does not use `matmul`, BLAS or a vector reduction. Tests include cancellation, subnormals, signed zeros, overflow, infinities, quiet NaNs and nonzero initial C. Compiler regressions that preserve a loose tolerance but change ordered bits are failures.

## Memory

Each C descriptor contains a backing pointer, capacity in float elements, nonnegative offset, rows, columns and row stride. Last-dimension stride is one. The implementation validates dimensions up to 2^20 and capacities up to 2^30 elements, overflow-safe extent calculations, pointer arithmetic, float alignment and shape compatibility. Positive capacity requires a non-null pointer even for an empty logical matrix. Zero-capacity empty matrices may use null storage.

The A, B and C accessed bounding intervals must be disjoint. Callers must supply truthful capacities referring to live allocations; portable C++ cannot establish whether an arbitrary raw pointer actually owns the asserted storage. The Python wrapper provides this ownership for ordinary project use. Calling `_mlir_ciface_matmul` directly bypasses the checked ABI and its guarantees.

`tile_measure` additionally bounds repetitions to 1–100, cache pressure to 128 MiB, and C backup to 64 MiB. It skips empty backup/copy operations and reports allocation failure without throwing across the C boundary. Its output sample pointer must refer to at least the requested number of doubles and must be separate from matrix storage; it is an internal trusted measurement API, not an untrusted buffer-validation service.

| Status | Meaning |
| --- | --- |
| 0 | Success |
| 1 | Null descriptor or required backing pointer |
| 2 | Invalid dimensions, stride, offset or capacity bounds |
| 3 | Matrix dimensions disagree |
| 4 | Extent, alignment or address arithmetic violation |
| 5 | Overlapping accessed ranges |
| 6 | Unsupported floating-point environment |
| 7 | Invalid or excessive measurement request |
| 8 | Measurement allocation failure |

Rejected requests are checked before generated-kernel writes. Retained ABI tests verify unchanged output storage. Protected-page tests place the final accessible element immediately before a `PROT_NONE` page; this detects overreads that ordinary padding would hide.
