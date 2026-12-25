# Third-party materials

LLVM and MLIR are licensed under **Apache-2.0 WITH LLVM-exception**. The full licence is retained at `third_party/llvm/LICENSE.TXT`.

`third_party/llvm/test-tensor-matmul.mlir` is an unmodified upstream integration test from LLVM tag `llvmorg-19.1.1`. Its original Git blob SHA-1 is `698191577efe319cb900f33bc795daacfc754330`. Exact provenance and SHA-256 appear in `docs/upstream.json`. The project adapts its matrix values and initial accumulator into a checked native test case; it does not claim to execute the original transform schedule unchanged. The custom C++ pass and review interface are original project code.

Ubuntu distributes the pinned LLVM/MLIR 19.1.1 packages. The recorded toolchain package inventory retains the versions actually used. Operating-system packages retain their own licences. NumPy (BSD-3-Clause) provides the independent numerical oracle. Playwright (Apache-2.0), Ruff (MIT) and clang-format (LLVM licence) are development tools. No third-party native binaries or Docker layers are committed.

All randomized shapes, IEEE-754 edge cases, cache-pressure workloads and mask mutations are explicitly generated test fixtures. They are not observed customer traffic or real-world model training data.

## Fonts

Rozha One and Albert Sans come from [Fontsource](https://fontsource.org) under the SIL Open Font License. Their licences are beside them in `wall/page/`.
