# Provenance and reproducibility

## Upstream example

The repository retains the unmodified official LLVM integration test [`test-tensor-matmul.mlir`](../third_party/llvm/test-tensor-matmul.mlir) from tag **llvmorg-19.1.1**:

https://github.com/llvm/llvm-project/blob/llvmorg-19.1.1/mlir/test/Integration/Dialect/Linalg/CPU/test-tensor-matmul.mlir

The exact 2,498-byte file has SHA-256 `c775718400aa3c21438cf138c1d085970eb4880271f209329ecfd9c31e5028dd` and Git blob SHA-1 `698191577efe319cb900f33bc795daacfc754330`. The complete Apache-2.0 WITH LLVM-exception licence is in `third_party/llvm/LICENSE.TXT`.

Its 2×3 and 3×4 matrix values and initial accumulator of 1000 supply one attributed native differential example. The expected result is `[[1038,1044,1050,1056],[1083,1098,1113,1128]]`. The upstream transform schedule is retained for attribution, not claimed as executed unchanged. Original custom lowering code lives in `src/`.

All other shapes, pseudorandom values, IEEE edge cases, diagnostic inputs, guard-page layouts and mask mutations are deliberate fixtures. Correctness seed is **20261129**; benchmark seed is **20261130**. There are no scraped workloads, personal records, customer traces or inferred production distributions.

## Toolchain

The Docker base is Ubuntu 24.04 amd64, pinned by digest:

`ubuntu@sha256:9a04f13b3f80ef056361e30868593b1cfd2279fe19e4081cb93a90bf56819d6a`

LLVM/MLIR/clang/lld packages are pinned to `1:19.1.1-1ubuntu1~24.04.2`. The accepted report retains the complete actual `dpkg-query -W` output. Transitive operating-system/build packages are version-recorded rather than all individually hash-pinned; a future package repository change can affect rebuild availability. The project does not claim byte-identical toolchain rebuilds on arbitrary future hosts.

The local execution image was built and used, rather than substituting generated IR text for a compiler. The resulting `tile-opt` binary hash, input/C++ source hashes, each command and every generated artifact hash are retained in the report. Native shared libraries, full build trees and Docker images are ignored and re-created locally. The interface uses only retained text artifacts and results.

Python development dependencies are pinned in `requirements-dev.txt`. Native correctness uses the NumPy version distributed inside the recorded container. The reference suite and benchmark run with a two-CPU quota and 4 GiB memory limit, without a network. A quota is not CPU affinity or exclusive host access; other local work may affect timings.

## Job reference

The coordinating agent verified Intel's official Workday JSON at 05:49 UTC on 29 November 2026. [The job-source record](job-source.json) includes the response hash, exact official URLs, requisition, location, role classification and a factual summary. It explicitly states that a raw response archive was not retained. This repository demonstrates related skills; it does not imply employer affiliation, interview endorsement or eligibility.
