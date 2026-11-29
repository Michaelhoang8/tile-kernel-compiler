"""A child process places the final logical float directly before PROT_NONE."""

import ctypes as C
import json
import mmap
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tilelab.native import Kernel, MatrixView
from tilelab.compiler import sha


def main():
    kernel = Kernel(sys.argv[1], sha(sys.argv[1]))
    pages = []
    views = []
    m, n, k = [int(v) for v in sys.argv[2:5]] if len(sys.argv) >= 5 else [1, 1, 1]
    libc = C.CDLL(None)
    libc.mprotect.argtypes = [C.c_void_p, C.c_size_t, C.c_int]
    for value, rows, cols in [(2.0, m, k), (3.0, k, n), (5.0, m, n)]:
        count = rows * cols
        assert count * 4 <= mmap.PAGESIZE
        block = mmap.mmap(-1, 2 * mmap.PAGESIZE, prot=mmap.PROT_READ | mmap.PROT_WRITE)
        address = C.addressof(C.c_char.from_buffer(block))
        assert libc.mprotect(address + mmap.PAGESIZE, mmap.PAGESIZE, 0) == 0
        pointer = C.cast(address + mmap.PAGESIZE - count * 4, C.POINTER(C.c_float))
        for index in range(count):
            pointer[index] = value
        views.append(MatrixView(pointer, count, 0, rows, cols, cols))
        pages.append(block)
    code = kernel.library.tile_run(*(C.byref(v) for v in views))
    assert code == 0 and all(views[2].base[index] == 5.0 + 6.0 * k for index in range(m * n))
    print(
        json.dumps(
            {
                "passed": True,
                "shape": [m, n, k],
                "output": views[2].base[0] if m * n else None,
                "guard": "next page PROT_NONE",
            }
        ),
        flush=True,
    )


if __name__ == "__main__":
    main()
