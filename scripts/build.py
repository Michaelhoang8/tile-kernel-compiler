from pathlib import Path
import subprocess

root = Path(__file__).resolve().parents[1]
subprocess.run(
    [
        "cmake",
        "-S",
        str(root),
        "-B",
        str(root / "build"),
        "-G",
        "Ninja",
        "-DCMAKE_BUILD_TYPE=Release",
        "-DCMAKE_C_COMPILER=clang-19",
        "-DCMAKE_CXX_COMPILER=clang++-19",
    ],
    check=True,
)
subprocess.run(["cmake", "--build", str(root / "build"), "--parallel", "2"], check=True)
