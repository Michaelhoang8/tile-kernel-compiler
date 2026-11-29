# Runbook

## Review without a toolchain

From the repository root, Python 3.12+ can verify and serve the committed evidence using only the standard library:

```sh
python scripts/audit_report.py
python -m unittest discover -s tests -v
python -m tilelab.serve --port 8871
```

Open http://127.0.0.1:8871. The server binds loopback only. Ctrl+C stops it. Compilation files shown in the UI are the actual retained source/IR/assembly, not a live editing session.

## Build and execute

Use Docker Desktop in Linux-container mode on Windows, or a Linux Docker engine, targeting x86-64. Allow at least 4 GiB for the owned container plus enough capacity for the Docker engine and other work. Dependency installation needs network access and several GiB of local image/build space. The toolchain uses prebuilt packages; it does not rebuild LLVM.

```sh
python run.py dependencies
python run.py build
python run.py verify
python run.py report
```

`build` creates `build/tile-opt`. `verify` rebuilds changed C++ sources and runs the native suite. `report` repeats the native suite, measures every fixed benchmark shape/configuration, then publishes a new complete report. Execution uses an owned `tile-kernel-compiler-run` container with `--rm --cpus=2 --memory=4g --network=none`. Run one invocation at a time because the container name is deliberately fixed. No host service or database is required.

Each run writes a timestamped directory under ignored `runtime/`, including locally compiled libraries and complete results. Generated reports use UTC run IDs. Do not launch two report commands within the same second. Existing accepted evidence is never overwritten in place; inspect a partial unselected bundle after a failed report rather than treating it as accepted evidence.

For direct CLI exploration after `build`, this command works in PowerShell or a POSIX shell from the root:

```sh
docker run --rm --cpus=2 --memory=4g --network=none --mount "type=bind,source=${PWD},target=/workspace" tile-kernel-compiler-toolchain:19.1.1 /workspace/build/tile-opt /workspace/kernels/matmul.mlir "--tile-matmul=tile-m=8 tile-n=32 tile-k=32 width=8" --verify-each
```

Tile extents must be 1–256 and vector width one of 1, 4, 8 or 16. `--tile-matmul=scalar=true` chooses the untiled baseline. The generated function expects its declared contract; ordinary use should go through the checked native wrapper rather than invoking the raw MLIR ABI.

## Browser verification and recording

```sh
python -m pip install -r requirements-dev.txt
python -m playwright install chromium
python scripts/browser_check.py
python scripts/browser_check.py --capture
```

An optional virtual environment can be created with `python -m venv .venv`. Activate it before the commands above, or invoke its Python explicitly (`.venv/Scripts/python` on Windows, `.venv/bin/python` on Linux). `--capture` additionally requires `ffmpeg` on PATH. The script creates a temporary loopback server, exercises the real UI, records actual browser interaction, converts to H.264 MP4 and closes its server/browser. It does not fabricate screenshots or replay a slide deck.

## Failure interpretation

- **Docker unavailable / architecture mismatch:** select a running Linux x86-64 engine. This project does not modify another project's containers.
- **Pinned apt package unavailable:** stop and document the dependency change; do not silently substitute another LLVM major version and reuse the old results.
- **CMake build cache from another path/toolchain:** inspect and remove only this repository's ignored `build/`, then rebuild. Do not delete unrelated directories.
- **Integrity failure while serving:** inspect `reports/current.json` and its selected inventory. Rebuild an accepted report or restore the exact committed evidence. Do not disable verification.
- **Numerical failure:** retain the run directory, shape, input hash, IR and compiler versions. Inspect order, masks, FP environment and alias assumptions before loosening assertions.
- **Timing regression:** retain all cases. Compare native code and raw samples; rerun under a stated resource policy if needed. CI intentionally has no speedup threshold.
- **Controlled SIGSEGV in the fault suite:** expected only for the explicitly mutated mask fixture, verified from child return codes. A crash from the correct compiler's guard-page case is a test failure.

To refresh documentation screenshots after a new report, rerun the audit, tests and capture script, then update any quoted measurements. Keep the selected report and captures aligned.
