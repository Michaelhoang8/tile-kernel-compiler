"""Resource-bounded, pinned LLVM/MLIR toolchain runner."""

import argparse
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parent
IMAGE = "tile-kernel-compiler-toolchain:19.1.1"


def dependencies():
    subprocess.run(["docker", "build", "-t", IMAGE, str(ROOT)], check=True)


def execute(command):
    subprocess.run(
        [
            "docker",
            "run",
            "--rm",
            "--name",
            "tile-kernel-compiler-run",
            "--cpus=2",
            "--memory=4g",
            "--network=none",
            "--mount",
            f"type=bind,source={ROOT},target=/workspace",
            "--workdir",
            "/workspace",
            IMAGE,
            *command,
        ],
        check=True,
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("command", choices=["dependencies", "build", "verify", "report"])
    args = parser.parse_args()
    if args.command == "dependencies":
        dependencies()
    elif args.command == "build":
        execute(["python3", "scripts/build.py"])
    else:
        execute(
            ["python3", "scripts/verify.py", "--report" if args.command == "report" else "--verify"]
        )
