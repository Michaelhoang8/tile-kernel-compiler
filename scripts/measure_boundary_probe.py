"""Subprocess regression: empty logical matrices still need truthful storage."""

import ctypes as C
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tilelab.native import Kernel, MatrixView
from tilelab.compiler import sha

kernel = Kernel(sys.argv[1], sha(sys.argv[1]))
empty = MatrixView(C.POINTER(C.c_float)(), 0, 0, 0, 0, 0)
sample = (C.c_double * 1)()
args = [C.byref(empty)] * 3
assert kernel.library.tile_run(*args) == 0
assert kernel.library.tile_measure(*args, 1, 0, sample) == 0
assert sample[0] >= 0
bad = MatrixView(C.POINTER(C.c_float)(), 100, 0, 0, 0, 0)
assert kernel.library.tile_validate(C.byref(empty), C.byref(empty), C.byref(bad)) == 1
assert kernel.library.tile_measure(C.byref(empty), C.byref(empty), C.byref(bad), 1, 0, sample) == 1
storage = (C.c_float * 1)(0)
oversized = MatrixView(C.cast(storage, C.POINTER(C.c_float)), 16 * 1024 * 1024 + 1, 0, 0, 0, 0)
# Deliberately false capacity is never dereferenced: measurement rejects its
# resource bound before attempting a backup. Not a valid production view.
assert (
    kernel.library.tile_measure(C.byref(empty), C.byref(empty), C.byref(oversized), 1, 0, sample)
    == 7
)
print(
    json.dumps(
        {
            "passed": True,
            "checks": [
                "null zero-capacity empty measurement",
                "null positive-capacity rejected",
                "measurement backing bound checked before copying",
            ],
        }
    )
)
