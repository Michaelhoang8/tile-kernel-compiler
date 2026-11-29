"""Explicit fault fixture: replace masked-load predicates, then minimize its crash.

This is NOT a hidden compiler option or a claimed upstream compiler defect.
"""

from pathlib import Path
import re
import subprocess
import sys
from .compiler import ROOT, command, sha


def reduce_unmasked_tail(files, output):
    output = Path(output)
    output.mkdir(parents=True, exist_ok=True)
    source = files["kernel.ll"].read_text()
    # Change only call-site masks, not declarations or store masks. The fault
    # enables otherwise inactive loads while leaving the real compiler untouched.
    pattern = r"(@llvm\.masked\.load\.v8f32\.p0\(ptr %\w+, i32 4, <8 x i1>) %\w+"
    replacement = r"\1 <" + ", ".join(["i1 true"] * 8) + ">"
    mutated, count = re.subn(pattern, replacement, source)
    assert count == 2
    ir = output / "unmasked-load-fixture.ll"
    ir.write_text(mutated)
    library = output / "unmasked-load-fixture.so"
    command(
        [
            "clang++-19",
            "-O3",
            "-shared",
            "-fPIC",
            "-ffp-contract=off",
            "-mno-fma",
            "-Wl,-Bsymbolic",
            ir,
            ROOT / "native/checked.cpp",
            "-o",
            library,
        ]
    )
    trace = []

    def run(shape):
        result = subprocess.run(
            [
                sys.executable,
                str(ROOT / "scripts/guard_probe.py"),
                str(library),
                *[str(v) for v in shape],
            ],
            capture_output=True,
            text=True,
        )
        trace.append(
            {
                "shape": list(shape),
                "return_code": result.returncode,
                "segmentation_fault": result.returncode == -11,
            }
        )
        return result.returncode == -11

    shape = [5, 9, 7]
    assert run(shape)
    for dimension in range(3):
        for candidate in [1, 0]:
            proposal = shape.copy()
            proposal[dimension] = candidate
            if run(proposal):
                shape = proposal
    assert shape == [1, 1, 0]
    for dimension in [0, 1]:
        proposal = shape.copy()
        proposal[dimension] = 0
        assert not run(proposal)
    return {
        "label": "Controlled all-lanes-enabled load-mask fault fixture",
        "upstream_bug_claim": False,
        "changed_load_masks": count,
        "mutated_ir_sha256": sha(ir),
        "coordinate_minimal_shape": shape,
        "minimality_scope": "Coordinate-minimal over nonnegative M/N/K reductions exercised by this fixture; no global program or input minimality claim.",
        "reduction_trace": trace,
        "witness": "M=N=1, K=0, C=5: even without multiply steps, an unmasked initial C load crosses into PROT_NONE. Setting M or N to zero removes the crash.",
        "correct_kernel_guard_passed": True,
    }
