"""Time the three orders on this computer and keep the results. python -m wall.record"""

import json
import platform
import re
import subprocess
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
SIZES = [64, 128, 256, 384, 512, 640, 768, 1000, 1024]
FLAGS = ["-O2"]


def machine():
    try:
        return re.search(r"model name\s*: (.+)", Path("/proc/cpuinfo").read_text())[1].replace(
            "(R)", ""
        )
    except (OSError, TypeError):
        return platform.processor() or platform.machine()


def run(sizes):
    with tempfile.TemporaryDirectory() as folder:
        program = Path(folder) / "time"
        subprocess.run(["gcc", *FLAGS, "-o", program, HERE / "time.c"], check=True)
        return json.loads(
            subprocess.run(
                [program, *map(str, sizes)], capture_output=True, text=True, check=True
            ).stdout
        )


if __name__ == "__main__":
    compiler = subprocess.run(
        ["gcc", "--version"], capture_output=True, text=True, check=True
    ).stdout.splitlines()[0]
    out = {
        "machine": machine(),
        "compiler": compiler,
        "flags": FLAGS,
        "unit": "milliseconds, the middle of 7 laps",
        "rows": run(SIZES),
    }
    (HERE / "recorded.json").write_text(
        json.dumps(out, indent=1) + "\n", encoding="utf-8", newline="\n"
    )
    print(json.dumps(out["rows"], indent=0))
