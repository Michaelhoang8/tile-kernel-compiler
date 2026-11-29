"""Owned ndarray storage and the checked C ABI; no untrusted native-artifact loader."""

import ctypes as C
from pathlib import Path
import numpy as np
from .compiler import sha


class MatrixView(C.Structure):
    _fields_ = [
        ("base", C.POINTER(C.c_float)),
        ("capacity", C.c_int64),
        ("offset", C.c_int64),
        ("rows", C.c_int64),
        ("cols", C.c_int64),
        ("rowStride", C.c_int64),
    ]


class Matrix:
    def __init__(self, values, padding=0, offset=3):
        values = np.asarray(values)
        if values.dtype != np.float32 or values.ndim != 2:
            raise ValueError("Matrix requires a two-dimensional float32 array")
        if type(padding) is not int or type(offset) is not int or padding < 0 or offset < 0:
            raise ValueError("Non-negative integer padding and offset required")
        rows, cols = values.shape
        stride = cols + padding
        length = offset + max(0, rows - 1) * stride + (cols if rows else 0) + 17
        self.storage = np.full(length, np.float32(-12345.5))
        self.array = np.ndarray(
            values.shape,
            dtype=np.float32,
            buffer=self.storage,
            offset=offset * 4,
            strides=(stride * 4, 4),
        )
        self.array[:] = values
        self.view = MatrixView(
            self.storage.ctypes.data_as(C.POINTER(C.c_float)), length, offset, rows, cols, stride
        )
        occupied = np.zeros(length, dtype=bool)
        for row in range(rows):
            occupied[offset + row * stride : offset + row * stride + cols] = True
        self.guard_indices = np.where(~occupied)[0]
        self.before = self.storage.view(np.uint32).copy()

    def unchanged(self):
        return np.array_equal(self.storage.view(np.uint32), self.before)

    def guards_intact(self):
        return np.array_equal(
            self.storage.view(np.uint32)[self.guard_indices], self.before[self.guard_indices]
        )


class Kernel:
    def __init__(self, library, expected_sha256):
        library = Path(library).resolve()
        # These artifacts are compiled locally by this project. A digest detects
        # accidental modification; it is not a signature or a trust sandbox.
        if sha(library) != expected_sha256:
            raise ValueError("Native artifact hash mismatch")
        self.library = C.CDLL(str(library), mode=C.RTLD_LOCAL)
        pointers = [C.POINTER(MatrixView)] * 3
        self.library.tile_run.argtypes = pointers
        self.library.tile_run.restype = C.c_int
        self.library.tile_validate.argtypes = pointers
        self.library.tile_validate.restype = C.c_int
        self.library.tile_fp_control.restype = C.c_uint32
        self.library.tile_measure.argtypes = pointers + [C.c_int, C.c_int, C.POINTER(C.c_double)]
        self.library.tile_measure.restype = C.c_int

    def run(self, a, b, c):
        return self.library.tile_run(C.byref(a.view), C.byref(b.view), C.byref(c.view))

    def measure(self, a, b, c, repetitions, pressure_bytes=0):
        samples = np.zeros(repetitions, dtype=np.float64)
        code = self.library.tile_measure(
            C.byref(a.view),
            C.byref(b.view),
            C.byref(c.view),
            repetitions,
            pressure_bytes,
            samples.ctypes.data_as(C.POINTER(C.c_double)),
        )
        if code:
            raise ValueError(f"Benchmark ABI rejection {code}")
        return samples.tolist()


def ordered_reference(a, b, initial):
    """Independent NumPy oracle: separately rounded multiply then add, ascending K."""
    result = initial.copy()
    with np.errstate(all="ignore"):
        for k in range(a.shape[1]):
            product = np.multiply(a[:, k : k + 1], b[k : k + 1, :], dtype=np.float32)
            result = np.add(result, product, dtype=np.float32)
    return result


def equivalent(actual, expected):
    # NaN payload/sign is outside the contract; finite values and signed zeros
    # must match their float32 bit patterns, not just a tolerance.
    actual_nan, expected_nan = np.isnan(actual), np.isnan(expected)
    return np.array_equal(actual_nan, expected_nan) and np.array_equal(
        actual.view(np.uint32)[~actual_nan], expected.view(np.uint32)[~expected_nan]
    )
