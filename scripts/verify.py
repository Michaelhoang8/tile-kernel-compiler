import argparse
from datetime import datetime, timezone
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tilelab.compiler import ROOT, CONFIGURATIONS, compile_kernel, command, sha
from tilelab.native import Kernel
from tilelab.verification import differential, boundary_checks, diagnostics, guarded_execution
from tilelab.faults import reduce_unmasked_tail
from tilelab.benchmark import run as benchmark


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--report", action="store_true")
    parser.add_argument("--verify", action="store_true")
    args = parser.parse_args()
    subprocess.run([sys.executable, str(ROOT / "scripts/build.py")], check=True)
    run_id = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    folder = ROOT / "runtime" / run_id
    folder.mkdir(parents=True)
    paths = {}
    compilations = {}
    kernels = {}
    for config in CONFIGURATIONS:
        files, record = compile_kernel(config, folder / config["id"])
        paths[config["id"]] = files
        compilations[config["id"]] = record
        kernels[config["id"]] = Kernel(
            files["kernel.so"], record["artifacts"]["kernel.so"]["sha256"]
        )
        check = ROOT / "tests/ir" / ("scalar.check" if config["id"] == "scalar" else "vector.check")
        command(["FileCheck", check, "--input-file=" + str(files["tiled.mlir"])])
        print("COMPILED", config["id"], flush=True)
    result = {
        "run_id": run_id,
        "started_at_utc": datetime.now(timezone.utc).isoformat(),
        "passed": True,
        "llvm_version": command(["mlir-opt", "--version"]).stdout.strip(),
        "target": "x86_64-pc-linux-gnu; generic CPU, FMA disabled",
        "cpu_limit": 2,
        "container_memory_limit": "4g",
        "network_during_execution": "none",
        "configurations": CONFIGURATIONS,
        "filecheck_passes": len(CONFIGURATIONS),
        "compilations": compilations,
        "differential": differential(kernels),
        "abi_checks": boundary_checks(kernels["tile8"]),
        "diagnostics": diagnostics(folder),
        "guard_pages": guarded_execution(paths),
        "measurement_boundary_checks": [
            {
                "configuration": name,
                **json.loads(
                    command(
                        [
                            sys.executable,
                            ROOT / "scripts/measure_boundary_probe.py",
                            files["kernel.so"],
                        ]
                    ).stdout
                ),
            }
            for name, files in paths.items()
        ],
        "fault_reduction": reduce_unmasked_tail(paths["tile8"], folder / "controlled-fault"),
        "fp_control_register": kernels["tile8"].library.tile_fp_control(),
    }
    if args.report:
        result["benchmark"] = benchmark(kernels)
    result["completed_at_utc"] = datetime.now(timezone.utc).isoformat()
    (folder / "results.json").write_text(json.dumps(result, indent=2, allow_nan=False) + "\n")
    print(
        "VERIFIED",
        len(result["differential"]),
        "differential",
        len(result["abi_checks"]),
        "ABI",
        len(result["diagnostics"]),
        "diagnostics",
        flush=True,
    )
    if args.report:
        report = ROOT / "reports" / "bundles" / run_id
        report.mkdir(parents=True)
        for name, files in paths.items():
            for kind, path in files.items():
                if kind.endswith(".so"):
                    continue
                target = report / "artifacts" / name / kind
                target.parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(path, target)
        (report / "results.json").write_bytes((folder / "results.json").read_bytes())
        shutil.copyfile("/toolchain-packages.tsv", report / "toolchain-packages.tsv")
        inventory = {
            p.relative_to(report).as_posix(): sha(p)
            for p in report.rglob("*")
            if p.is_file() and p.name != "inventory.json"
        }
        (report / "inventory.json").write_text(json.dumps(inventory, indent=2) + "\n")
        pointer = ROOT / "reports/current.json"
        temporary = pointer.with_suffix(".tmp")
        temporary.write_text(
            json.dumps(
                {"bundle": run_id, "inventory_sha256": sha(report / "inventory.json")}, indent=2
            )
            + "\n"
        )
        os.replace(temporary, pointer)


if __name__ == "__main__":
    main()
