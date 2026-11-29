"""Fixed workload set, all outcomes retained. Measurements are descriptive."""

import hashlib
import platform
import numpy as np
from .cases import SEED, BENCHMARK_SHAPES
from .native import Matrix, ordered_reference, equivalent


def run(kernels):
    rng = np.random.default_rng(SEED + 1)
    rows = []
    for m, n, k in BENCHMARK_SHAPES:
        a = rng.uniform(-1, 1, size=(m, k)).astype(np.float32)
        b = rng.uniform(-1, 1, size=(k, n)).astype(np.float32)
        c = rng.uniform(-1, 1, size=(m, n)).astype(np.float32)
        inputs = hashlib.sha256(a.tobytes() + b.tobytes() + c.tobytes()).hexdigest()
        matrices = {name: (Matrix(a), Matrix(b), Matrix(c)) for name in kernels}
        samples = {name: [] for name in kernels}
        pressure = {name: [] for name in kernels}
        first = {}

        def measure(name, repetitions, pressure_bytes=0):
            matrices[name][2].array[:] = c
            return kernels[name].measure(*matrices[name], repetitions, pressure_bytes)

        for name, kernel in kernels.items():
            first[name] = measure(name, 1)[0]
            measure(name, 5)
        # Randomized order within each repetition reduces a fixed-order bias.
        for repeat in range(21):
            for name in rng.permutation(list(kernels)):
                samples[name].extend(measure(name, 1))
        for repeat in range(5):
            for name in rng.permutation(list(kernels)):
                pressure[name].extend(measure(name, 1, 64 * 1024 * 1024))
        expected = ordered_reference(a, b, c)
        for name, (aa, bb, cc) in matrices.items():
            if (
                not equivalent(cc.array, expected)
                or not aa.unchanged()
                or not bb.unchanged()
                or not cc.guards_intact()
            ):
                raise AssertionError(f"Benchmark result validation failed: {name}/{m, n, k}")
        baseline = float(np.median(samples["scalar"]))
        for name in kernels:
            median = float(np.median(samples[name]))
            ratio = baseline / median
            paired = np.array(samples["scalar"]) / np.array(samples[name])
            bootstrap = np.median(
                rng.choice(paired, size=(2000, len(paired)), replace=True), axis=1
            )
            rows.append(
                {
                    "shape": [m, n, k],
                    "configuration": name,
                    "input_sha256": inputs,
                    "result_bits_verified": True,
                    "first_invocation_ns": first[name],
                    "warm_samples_ns": samples[name],
                    "cache_pressure_samples_ns": pressure[name],
                    "warm_median_ns": median,
                    "warm_p90_ns": float(np.percentile(samples[name], 90)),
                    "pressure_median_ns": float(np.median(pressure[name])),
                    "scalar_over_variant_ratio": ratio,
                    "paired_ratio_bootstrap_interval_95": [
                        float(v) for v in np.percentile(bootstrap, [2.5, 97.5])
                    ],
                    "descriptive_outcome": "baseline"
                    if name == "scalar"
                    else "faster"
                    if ratio > 1.1
                    else "slower"
                    if ratio < 0.9
                    else "within 10% band",
                }
            )
    return {
        "seed": SEED + 1,
        "warmups": 5,
        "warm_repeats": 21,
        "cache_pressure_repeats": 5,
        "cache_pressure_bytes": 64 * 1024 * 1024,
        "timing_scope": "Native checked ABI call including validation; excludes input reset and cache-pressure setup. No Python dispatch in timed region.",
        "cache_scope": "Repeated same-array warm measurements and a 64 MiB cache-pressure sweep; neither guarantees a hardware cold cache.",
        "first_scope": "First native invocation for each new case/allocation in this process, not a fresh process or guaranteed cold start.",
        "interval_scope": "Descriptive paired-repetition bootstrap, not independent-system trials or evidence of universal speedup.",
        "machine": platform.platform(),
        "cases": rows,
    }
