"""Run local delivery checks and bind the resulting record to source and media."""

from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tilelab.compiler import ROOT
from scripts.audit_report import audit


def main():
    reconciliation = audit()
    commands = []
    for argv in [
        [sys.executable, "-m", "ruff", "check", "."],
        [sys.executable, "-m", "ruff", "format", "--check", "."],
        [sys.executable, "-m", "unittest", "discover", "-s", "tests", "-v"],
    ]:
        result = subprocess.run(argv, cwd=ROOT, capture_output=True, text=True)
        print(result.stdout, end="")
        print(result.stderr, end="", file=sys.stderr)
        if result.returncode:
            raise RuntimeError(f"Delivery check failed: {argv[1:]}")
        commands.append(
            {
                "command": ["python", *argv[1:]],
                "exit_code": result.returncode,
                "output": result.stdout + result.stderr,
            }
        )
    browser = json.loads((ROOT / "reports/browser-checks.json").read_bytes())
    pointer = json.loads((ROOT / "reports/current.json").read_bytes())
    results = ROOT / "reports/bundles" / pointer["bundle"] / "results.json"
    digest = hashlib.sha256(results.read_bytes()).hexdigest()
    if not browser["passed"] or not browser["captured"] or browser["report_sha256"] != digest:
        raise ValueError("Capture evidence must match the accepted native run")
    media = {}
    for folder in ["docs/screenshots", "docs/recordings"]:
        for path in sorted((ROOT / folder).iterdir()):
            if path.is_file():
                media[path.relative_to(ROOT).as_posix()] = {
                    "bytes": path.stat().st_size,
                    "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                }
    if len(media) != 8:
        raise ValueError("Expected seven PNGs and one recording")
    video = subprocess.run(
        [
            "ffprobe",
            "-v",
            "error",
            "-show_entries",
            "format=duration,size",
            "-show_entries",
            "stream=codec_name,width,height,pix_fmt",
            "-of",
            "json",
            str(ROOT / "docs/recordings/compiler-review-walkthrough.mp4"),
        ],
        capture_output=True,
        text=True,
        check=True,
    )
    record = {
        "verified_at_utc": datetime.now(timezone.utc).isoformat(),
        "passed": True,
        "accepted_run": pointer["bundle"],
        "results_sha256": digest,
        "audit": reconciliation,
        "commands": commands,
        "browser_checks": browser["count"],
        "media": media,
        "recording_probe": json.loads(video.stdout),
        "hosted_ci_status": "Not inferred from this local record; inspect the actual GitHub Actions run after publication.",
    }
    (ROOT / "reports/final-validation.json").write_text(json.dumps(record, indent=2) + "\n")
    print("Local delivery record written")


if __name__ == "__main__":
    main()
