from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[1]
LOWERING = [
    "--convert-vector-to-llvm",
    "--convert-scf-to-cf",
    "--expand-strided-metadata",
    "--lower-affine",
    "--convert-arith-to-llvm",
    "--finalize-memref-to-llvm",
    "--convert-func-to-llvm",
    "--convert-cf-to-llvm",
    "--reconcile-unrealized-casts",
]
CONFIGURATIONS = [
    {"id": "scalar", "options": "scalar=true", "label": "Untiled scalar"},
    {
        "id": "tile4",
        "options": "tile-m=3 tile-n=5 tile-k=7 width=4",
        "label": "3 × 5 × 7 / 4 lanes",
    },
    {
        "id": "tile8",
        "options": "tile-m=8 tile-n=32 tile-k=32 width=8",
        "label": "8 × 32 × 32 / 8 lanes",
    },
    {
        "id": "tile16",
        "options": "tile-m=8 tile-n=64 tile-k=32 width=16",
        "label": "8 × 64 × 32 / 16 lanes",
    },
]


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def command(args, **kwargs):
    result = subprocess.run([str(a) for a in args], text=True, capture_output=True, **kwargs)
    if result.returncode:
        raise RuntimeError(f"Command failed: {args}\n{result.stderr}")
    return result


def compile_kernel(configuration, directory, source=None):
    directory = Path(directory)
    directory.mkdir(parents=True, exist_ok=True)
    source = Path(source or ROOT / "kernels/matmul.mlir")
    paths = {
        name: directory / name
        for name in ["source.mlir", "tiled.mlir", "llvm.mlir", "kernel.ll", "kernel.s", "kernel.so"]
    }
    paths["source.mlir"].write_bytes(source.read_bytes())
    commands = [
        [
            ROOT / "build/tile-opt",
            source,
            "--tile-matmul=" + configuration["options"],
            "--verify-each",
            "-o",
            paths["tiled.mlir"],
        ],
        ["mlir-opt", paths["tiled.mlir"], *LOWERING, "--verify-each", "-o", paths["llvm.mlir"]],
        ["mlir-translate", "--mlir-to-llvmir", paths["llvm.mlir"], "-o", paths["kernel.ll"]],
        [
            "clang++-19",
            "-O3",
            "-S",
            "-ffp-contract=off",
            "-mno-fma",
            paths["kernel.ll"],
            "-o",
            paths["kernel.s"],
        ],
        [
            "clang++-19",
            "-O3",
            "-shared",
            "-fPIC",
            "-ffp-contract=off",
            "-mno-fma",
            "-Wl,-Bsymbolic",
            paths["kernel.ll"],
            ROOT / "native/checked.cpp",
            "-o",
            paths["kernel.so"],
        ],
    ]
    for args in commands:
        command(args)
    llvm = paths["kernel.ll"].read_text()
    if "llvm.fma" in llvm or " fast " in llvm or " contract " in llvm or " reassoc " in llvm:
        raise ValueError("Numerical contract violated by generated LLVM IR")
    record = {
        "configuration": configuration,
        "compiler_sha256": sha(ROOT / "build/tile-opt"),
        "source_sha256": {
            path.relative_to(ROOT).as_posix(): sha(path)
            for path in [
                ROOT / "CMakeLists.txt",
                ROOT / "src/TileMatmulPass.cpp",
                ROOT / "src/TileMatmulPass.h",
                ROOT / "src/tile-opt.cpp",
                ROOT / "native/checked.cpp",
                source,
            ]
        },
        "commands": [[str(a) for a in args] for args in commands],
        "artifacts": {
            name: {"sha256": sha(path), "bytes": path.stat().st_size}
            for name, path in paths.items()
        },
    }
    (directory / "compilation.json").write_text(json.dumps(record, indent=2) + "\n")
    return paths, record
