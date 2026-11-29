"""Predeclared workloads. All but the attributed LLVM example are test fixtures."""

import numpy as np

SEED = 20261129
BENCHMARK_SHAPES = [
    (1, 1, 1),
    (3, 5, 7),
    (17, 19, 13),
    (32, 33, 31),
    (64, 64, 64),
    (96, 128, 64),
    (128, 192, 96),
    (256, 256, 128),
]


def cases():
    rng = np.random.default_rng(SEED)
    # Values and expected result adapted from the retained LLVM integration test.
    yield (
        "llvm-upstream-2x4x3",
        np.array([[1, 2, 3], [4, 5, 6]], np.float32),
        np.arange(1, 13, dtype=np.float32).reshape(3, 4),
        np.full((2, 4), 1000, np.float32),
        "LLVM upstream example",
    )
    shapes = [(0, 0, 0), (0, 5, 7), (3, 0, 7), (3, 5, 0), (1, 1, 1)]
    shapes += [
        (m, n, k)
        for m, n, k in [
            (1, 3, 1),
            (2, 4, 3),
            (3, 5, 7),
            (7, 7, 7),
            (8, 8, 8),
            (9, 9, 9),
            (15, 15, 15),
            (16, 16, 16),
            (17, 17, 17),
            (31, 33, 35),
            (33, 31, 32),
            (5, 65, 3),
        ]
    ]
    shapes += [tuple(int(v) for v in rng.integers(0, 49, size=3)) for _ in range(80)]
    for index, (m, n, k) in enumerate(shapes):
        yield (
            f"shape-{index:03d}-{m}x{n}x{k}",
            rng.normal(size=(m, k)).astype(np.float32),
            rng.normal(size=(k, n)).astype(np.float32),
            rng.normal(size=(m, n)).astype(np.float32),
            "Seeded generated shape fixture",
        )
    tiny = np.nextafter(np.float32(0), np.float32(1))
    for name, values in [
        ("signed-zero", [0.0, -0.0, 0.0, -0.0]),
        ("subnormal", [tiny, -tiny, tiny * 2, -tiny * 2]),
        ("cancellation", [1e20, 1.0, -1e20, 3.0]),
        ("overflow", [1e30, -1e30, 1e30, -1e30]),
        ("infinity", [np.inf, -np.inf, 1.0, 0.0]),
        ("quiet-nan", [np.nan, 1.0, -1.0, 0.0]),
    ]:
        a = np.tile(np.array(values, np.float32), (3, 1))
        b = np.array(
            [[1, 0, -1, 2, 0], [1, -1, 0, 1, -2], [1, 1, 1, -1, 3], [1, 0, -1, 1, 1]], np.float32
        )
        yield name, a, b, np.full((3, 5), -0.0, np.float32), "Controlled IEEE-754 fixture"
