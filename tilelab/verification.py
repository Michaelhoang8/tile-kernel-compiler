import ctypes as C
import hashlib
import json
import subprocess
import sys
import numpy as np

from .cases import cases
from .compiler import ROOT, command
from .native import Matrix, equivalent, ordered_reference


def differential(kernels):
    results = []
    for index, (name, a, b, initial, origin) in enumerate(cases()):
        expected = ordered_reference(a, b, initial)
        if name.startswith("llvm-upstream"):
            assert np.array_equal(
                expected, np.array([[1038, 1044, 1050, 1056], [1083, 1098, 1113, 1128]], np.float32)
            )
        digest = hashlib.sha256(a.tobytes() + b.tobytes() + initial.tobytes()).hexdigest()
        for config, kernel in kernels.items():
            aa, bb, cc = (
                Matrix(a, padding=index % 5, offset=index % 7),
                Matrix(b, padding=index % 3, offset=index % 11),
                Matrix(initial, padding=index % 4, offset=index % 13),
            )
            code = kernel.run(aa, bb, cc)
            if (
                code
                or not equivalent(cc.array, expected)
                or not aa.unchanged()
                or not bb.unchanged()
                or not cc.guards_intact()
            ):
                raise AssertionError(f"Differential failure {config}/{name}: ABI={code}")
            results.append(
                {
                    "case": name,
                    "configuration": config,
                    "shape": [a.shape[0], b.shape[1], a.shape[1]],
                    "origin": origin,
                    "input_sha256": digest,
                    "passed": True,
                    "non_nan_bits_equal": True,
                    "nan_classification_equal": True,
                    "input_unchanged": True,
                    "padding_canaries_intact": True,
                }
            )
    return results


def boundary_checks(kernel):
    a = Matrix(np.ones((2, 3), np.float32))
    b = Matrix(np.ones((3, 4), np.float32))
    c = Matrix(np.zeros((2, 4), np.float32))
    checks = []

    def attempt(name, mutation, expected):
        av, bv, cv = [type(item.view).from_buffer_copy(bytes(item.view)) for item in (a, b, c)]
        mutation(av, bv, cv)
        code = kernel.library.tile_run(C.byref(av), C.byref(bv), C.byref(cv))
        if code != expected or not c.unchanged():
            raise AssertionError(f"{name}: {code} != {expected}")
        checks.append({"name": name, "status": code, "output_unchanged": True})

    attempt("negative dimensions", lambda a, b, c: setattr(a, "rows", -1), 2)
    attempt("inconsistent K", lambda a, b, c: setattr(b, "rows", 2), 3)
    attempt(
        "insufficient capacity",
        lambda a, b, c: setattr(c, "capacity", 1),
        2 if c.view.offset > 1 else 4,
    )
    attempt("overlapping input/output", lambda a, b, c: setattr(c, "base", a.base), 5)
    attempt("overlapping read inputs", lambda a, b, c: setattr(b, "base", a.base), 5)
    attempt("row stride smaller than columns", lambda a, b, c: setattr(c, "rowStride", 1), 2)
    attempt("huge stride cannot overflow", lambda a, b, c: setattr(a, "rowStride", 2**63 - 1), 4)
    attempt("negative offset", lambda a, b, c: setattr(c, "offset", -1), 2)
    attempt(
        "null storage for nonempty matrix",
        lambda a, b, c: setattr(c, "base", C.POINTER(C.c_float)()),
        1,
    )
    attempt(
        "unaligned float pointer",
        lambda a, b, c: setattr(
            c, "base", C.cast(C.cast(c.base, C.c_void_p).value + 1, C.POINTER(C.c_float))
        ),
        4,
    )
    code = kernel.library.tile_run(None, C.byref(b.view), C.byref(c.view))
    assert code == 1
    checks.append(
        {"name": "null view descriptor", "status": code, "output_unchanged": c.unchanged()}
    )
    libc = C.CDLL(None)
    previous = libc.fegetround()
    try:
        assert libc.fesetround(0x400) == 0
        code = kernel.run(a, b, c)
        assert code == 6 and c.unchanged()
        checks.append(
            {
                "name": "non-nearest floating point environment",
                "status": code,
                "output_unchanged": True,
            }
        )
    finally:
        assert libc.fesetround(previous) == 0
    return checks


def diagnostics(folder):
    source = (ROOT / "kernels/matmul.mlir").read_text()
    mutations = [
        ("missing-noalias", source.replace(", tile.noalias", ""), "tile.noalias"),
        (
            "non-unit-noalias",
            source.replace("tile.noalias", "tile.noalias = false"),
            "unit attribute",
        ),
        ("wrong-element-type", source.replace("xf32", "xf64"), "rank-2 f32"),
        ("unknown-inner-stride", source.replace("[?, 1]", "[?, ?]"), "unit inner stride"),
        ("wrong-memory-space", source.replace("offset: ?>>", "offset: ?>, 1>"), "CPU memrefs"),
        ("malformed-syntax", source.replace("return", "not_an_operation"), "error:"),
        (
            "tensor-semantics",
            "module {func.func @f(%a:tensor<2x3xf32>,%b:tensor<3x4xf32>,%c:tensor<2x4xf32>) -> tensor<2x4xf32> attributes {tile.noalias} { %r=linalg.matmul ins(%a,%b:tensor<2x3xf32>,tensor<3x4xf32>) outs(%c:tensor<2x4xf32>) -> tensor<2x4xf32> return %r:tensor<2x4xf32> }}",
            "buffer semantics",
        ),
    ]
    generic = command(["mlir-opt", ROOT / "kernels/matmul.mlir", "--mlir-print-op-generic"]).stdout
    mutations.append(
        ("noncanonical-body", generic.replace('"arith.addf"', '"arith.subf"'), "expected add/mul")
    )
    mutations.append(
        (
            "fast-math-body",
            generic.replace("#arith.fastmath<none>", "#arith.fastmath<fast>"),
            "forbids fast-math",
        )
    )
    mutations.append(
        (
            "changed-indexing-map",
            generic.replace(
                "affine_map<(d0, d1, d2) -> (d0, d2)>", "affine_map<(d0, d1, d2) -> (d2, d0)>"
            ),
            "canonical i-k/k-j/i-j",
        )
    )
    results = []
    for name, body, expected in mutations:
        path = folder / f"{name}.mlir"
        path.write_text(body)
        output = folder / f"{name}-output.mlir"
        result = subprocess.run(
            [str(ROOT / "build/tile-opt"), str(path), "--tile-matmul", "-o", str(output)],
            text=True,
            capture_output=True,
        )
        if result.returncode == 0 or expected not in result.stderr or output.exists():
            raise AssertionError(f"Bad rejection {name}: {result.stderr}")
        results.append(
            {
                "name": name,
                "expected": expected,
                "return_code": result.returncode,
                "stderr": result.stderr,
                "source": body,
                "no_output_artifact": True,
            }
        )
    for option in ["tile-m=0", "tile-n=257", "tile-k=-1", "width=3"]:
        result = subprocess.run(
            [
                str(ROOT / "build/tile-opt"),
                str(ROOT / "kernels/matmul.mlir"),
                "--tile-matmul=" + option,
            ],
            capture_output=True,
            text=True,
        )
        assert result.returncode != 0 and "tile extents must" in result.stderr
        results.append(
            {
                "name": option,
                "return_code": result.returncode,
                "stderr": result.stderr,
                "no_output_artifact": not result.stdout,
            }
        )
    return results


def guarded_execution(paths):
    results = []
    for configuration, files in paths.items():
        for shape in [(1, 1, 1), (1, 1, 0)]:
            result = command(
                [
                    sys.executable,
                    ROOT / "scripts/guard_probe.py",
                    files["kernel.so"],
                    *[str(v) for v in shape],
                ]
            )
            results.append({"configuration": configuration, **json.loads(result.stdout)})
    return results
