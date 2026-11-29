# Tile kernel compiler

A C++ MLIR pass lowers a bounded `linalg.matmul` kernel to tiled loops and masked vector operations, then executes the resulting x86-64 code. The project keeps the source, intermediate representations, native assembly, failure diagnostics and measured results together in a local review workbench.

![Actual tiled MLIR and generated assembly](docs/screenshots/ir-and-assembly.png)

This project follows the compiler lowering, vectorization, regression and performance-debugging responsibilities in Intel's **Compiler Engineer for AI Tile-based DSL** posting in Toronto. The official posting was verified on 29 November 2026; [job evidence and scope](docs/job-source.json) distinguish this independent CPU project from Intel product work.

## What is implemented

- A real C++ MLIR pass, built against **LLVM/MLIR 19.1.1**, with legality checks for rank, element type, memory space, layout, canonical indexing/body, alias assumptions and tile options.
- An untiled scalar baseline and three tiled configurations with dynamic M/N/K tails, masked loads/stores, dynamic row strides and nonzero offsets.
- A checked native ABI that validates shape, capacity, alignment, overlapping ranges and the floating-point environment before dispatch.
- Ordered float32 accumulation: ascending K, separately rounded multiply and add, no fast-math or FMA. The oracle checks exact non-NaN bits and NaN classification, plus unchanged inputs and padding canaries.
- Executed diagnostics, FileCheck assertions, protected-page tests, a deliberately injected LLVM mask defect and a coordinate reduction of its crashing input.
- Immutable, hashed evidence bundles and a read-only browser workbench. The interface displays retained execution evidence; it does not accept or execute arbitrary source code.

## Run

Review the committed results with **Python 3.12+**, without Docker or a compiler installation:

```sh
python scripts/audit_report.py
python -m tilelab.serve --port 8871
```

Open **http://127.0.0.1:8871**. Stop the server with Ctrl+C.

To rebuild and execute the compiler, use Docker with a Linux x86-64 engine:

```sh
python run.py dependencies
python run.py verify
python run.py report
```

Dependency installation uses the network. Compilation, native checks and timing run in a container with **2 CPU quota, 4 GiB memory and no network**. `verify` leaves results under ignored `runtime/`; `report` also runs the fixed benchmark and atomically selects a new complete evidence bundle. See the [runbook](docs/RUNBOOK.md) for dependencies, direct CLI use and troubleshooting.

## Executed evidence

The retained run `20261129T061621Z` passed **416 differential executions**, **12 ABI rejection cases**, **14 compiler/verifier diagnostic cases**, **8 protected-page checks**, **4 FileCheck suites**, and **4 subprocess measurement-boundary probes with 3 checks each**. Ten Python evidence/HTTP tests exercise corruption, missing artifacts, path escapes and independent metric recalculation. Browser verification covers desktop and mobile interaction; the [validation record](docs/VALIDATION.md) describes the complete checks.

![All fixed benchmark shapes, including a slower case](docs/screenshots/native-timing-review.png)

The eight-lane configuration recorded four faster cases, two slower cases and two within a descriptive 10% band across the eight fixed shapes. For example, scalar-median / tiled-median was **0.83×** for `M=3, N=5, K=7` and **2.79×** for `M=256, N=256, K=128`. These are observations from one shared local machine, not universal speedups. All 32 configuration/shape rows and 864 measured invocations are retained. The timing scope includes the checked native call, excludes input reset/cache-pressure setup, and does not establish hardware-cold performance or production throughput.

![Actual rejected layout and controlled fault trace](docs/screenshots/tail-fault-reduction.png)

[Watch the recorded browser walkthrough](docs/recordings/compiler-review-walkthrough.mp4). Screenshots and the recording come from the working local interface; they are not mockups. [Additional desktop/mobile captures](docs/EVIDENCE.md) show the source, diagnostics and responsive views.

## Source and boundaries

One numerical example is adapted from the official LLVM 19.1.1 integration test, retained with its exact hash and **Apache-2.0 WITH LLVM-exception** licence. Randomized/adversarial cases and the deliberate mask mutation are labeled test fixtures. There is no production dataset or customer trace. See [provenance](docs/PROVENANCE.md) and [third-party notices](THIRD_PARTY_NOTICES.md).

This is a narrow CPU matmul-lowering project: no parser for a new language, GPU backend, autotuner, general tensor compiler or model inference framework. Floating-point exception status flags and NaN payload/sign are outside the equivalence contract. The raw C ABI trusts truthful allocation capacities; a hash does not sandbox native code. Cache pressure is not a guaranteed cold cache, and the reducer establishes only the exercised coordinate-minimal witness.

- [Architecture and pass decisions](docs/ARCHITECTURE.md)
- [Numerical and memory contract](docs/NUMERICAL_CONTRACT.md)
- [Validation and measurement methodology](docs/VALIDATION.md)
- [Interview walkthrough](docs/INTERVIEW.md)

Original project code is MIT licensed. LLVM-derived materials retain their separate licence.
