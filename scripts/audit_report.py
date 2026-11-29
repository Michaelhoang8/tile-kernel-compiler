"""Independent standard-library reconciliation of retained execution evidence.

Does not use the benchmark implementation, NumPy or the UI's calculations.
It verifies measurements and artifact identity, not the truth of a forged run.
"""

import hashlib
import json
import math
from pathlib import Path
from statistics import median
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tilelab.compiler import ROOT
from tilelab.serve import verified_report


def require(condition, message):
    if not condition:
        raise ValueError(message)


def audit(root=ROOT):
    files = verified_report(root)
    report = json.loads(files["/api/results.json"])
    configurations = {"scalar", "tile4", "tile8", "tile16"}
    shapes = {
        (1, 1, 1),
        (3, 5, 7),
        (17, 19, 13),
        (32, 33, 31),
        (64, 64, 64),
        (96, 128, 64),
        (128, 192, 96),
        (256, 256, 128),
    }
    require(report["passed"] is True, "Run failed")
    require(set(report["compilations"]) == configurations, "Configuration coverage")
    for configuration, compilation in report["compilations"].items():
        for path, expected in compilation["source_sha256"].items():
            source = (root / path).resolve()
            require(source.is_relative_to(root.resolve()), "Source path escape")
            require(
                hashlib.sha256(source.read_bytes()).hexdigest() == expected,
                f"Changed compiler source: {path}",
            )
        for name in ["source.mlir", "tiled.mlir", "llvm.mlir", "kernel.ll", "kernel.s"]:
            data = files[f"/api/artifacts/{configuration}/{name}"]
            expected = compilation["artifacts"][name]
            require(len(data) == expected["bytes"], "Compilation artifact size")
            require(
                hashlib.sha256(data).hexdigest() == expected["sha256"], "Compilation artifact hash"
            )
        llvm = files[f"/api/artifacts/{configuration}/kernel.ll"].decode()
        require(
            not any(marker in llvm for marker in ["llvm.fma", " fast ", " contract ", " reassoc "]),
            "Relaxed floating-point artifact",
        )
    differential = report["differential"]
    require(len(differential) == 416, "Differential coverage")
    require(
        len({(r["case"], r["configuration"]) for r in differential}) == 416,
        "Duplicate differential case",
    )
    fixture_keys = [
        "passed",
        "non_nan_bits_equal",
        "nan_classification_equal",
        "input_unchanged",
        "padding_canaries_intact",
    ]
    for row in differential:
        require(all(row[key] is True for key in fixture_keys), "Failed differential case")
    for configuration in configurations:
        require(
            sum(r["configuration"] == configuration for r in differential) == 104,
            "Differential configuration omission",
        )
    require(
        len(report["abi_checks"]) == 12
        and all(r["status"] != 0 and r["output_unchanged"] for r in report["abi_checks"]),
        "ABI rejection coverage",
    )
    require(
        len(report["diagnostics"]) == 14
        and all(r["return_code"] != 0 for r in report["diagnostics"]),
        "Diagnostic coverage",
    )
    require(report["filecheck_passes"] == 4, "FileCheck coverage")
    require(
        len(report["guard_pages"]) == 8 and all(r["passed"] for r in report["guard_pages"]),
        "Guard-page coverage",
    )
    require(
        len(report["measurement_boundary_checks"]) == 4
        and all(
            r["passed"] and len(r["checks"]) == 3 for r in report["measurement_boundary_checks"]
        ),
        "Measurement boundaries",
    )
    fault = report["fault_reduction"]
    require(
        fault["upstream_bug_claim"] is False and fault["coordinate_minimal_shape"] == [1, 1, 0],
        "Fault fixture scope",
    )
    require(
        all(
            row["segmentation_fault"] == (row["return_code"] == -11)
            for row in fault["reduction_trace"]
        ),
        "Fault return-code disagreement",
    )
    rows = report["benchmark"]["cases"]
    require(
        len(rows) == 32
        and {(r["configuration"], tuple(r["shape"])) for r in rows}
        == {(c, shape) for c in configurations for shape in shapes},
        "Benchmark omissions",
    )
    baselines = {tuple(r["shape"]): r for r in rows if r["configuration"] == "scalar"}
    outcomes = {
        name: {"faster": 0, "slower": 0, "within 10% band": 0, "baseline": 0}
        for name in configurations
    }
    for row in rows:
        warm, pressure = row["warm_samples_ns"], row["cache_pressure_samples_ns"]
        require(len(warm) == 21 and len(pressure) == 5, "Repeated-sample coverage")
        require(
            all(math.isfinite(v) and v > 0 for v in warm + pressure + [row["first_invocation_ns"]]),
            "Invalid timing sample",
        )
        expected_median = median(warm)
        # With 21 samples, NumPy's default linear 90th percentile is ordered index 18.
        require(
            expected_median == row["warm_median_ns"]
            and sorted(warm)[18] == row["warm_p90_ns"]
            and median(pressure) == row["pressure_median_ns"],
            "Timing summary disagreement",
        )
        base = baselines[tuple(row["shape"])]
        require(row["input_sha256"] == base["input_sha256"], "Unpaired inputs")
        ratio = median(base["warm_samples_ns"]) / expected_median
        require(ratio == row["scalar_over_variant_ratio"], "Timing ratio disagreement")
        expected = (
            "baseline"
            if row["configuration"] == "scalar"
            else ("faster" if ratio > 1.1 else "slower" if ratio < 0.9 else "within 10% band")
        )
        require(row["descriptive_outcome"] == expected, "Outcome label disagreement")
        require(row["result_bits_verified"] is True, "Unverified benchmark output")
        interval = row["paired_ratio_bootstrap_interval_95"]
        require(
            len(interval) == 2 and 0 < interval[0] <= interval[1] < math.inf,
            "Invalid descriptive interval",
        )
        outcomes[row["configuration"]][expected] += 1
    upstream = json.loads((root / "docs/upstream.json").read_bytes())
    require(
        hashlib.sha256((root / "third_party/llvm/test-tensor-matmul.mlir").read_bytes()).hexdigest()
        == upstream["sha256"],
        "Upstream source hash",
    )
    return {
        "passed": True,
        "run_id": report["run_id"],
        "artifacts": len(files),
        "differential_cases": 416,
        "benchmark_rows": len(rows),
        "timing_samples": 32 * 27,
        "outcomes": outcomes,
        "scope": "Independent stdlib recalculation of medians, p90s, ratios, outcomes and hashes; numerical correctness is exercised by the separate native differential suite.",
    }


if __name__ == "__main__":
    result = audit()
    (ROOT / "reports/independent-audit.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
