"""Actual browser verification and optional capture of the retained compiler run."""

import argparse
import json
from pathlib import Path
import subprocess
import sys
import threading

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tilelab.compiler import ROOT
from tilelab.serve import server
from playwright.sync_api import sync_playwright, expect


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--capture", action="store_true")
    args = parser.parse_args()
    http = server(0)
    thread = threading.Thread(target=http.serve_forever, daemon=True)
    thread.start()
    checks = []
    errors = []
    screenshots = ROOT / "docs/screenshots"
    recordings = ROOT / "docs/recordings"
    cache = ROOT / ".cache/video"
    for folder in [screenshots, recordings, cache]:
        folder.mkdir(parents=True, exist_ok=True)

    def check(name, condition):
        if not condition:
            raise AssertionError(name)
        checks.append(name)

    def shot(page, name):
        if args.capture:
            page.wait_for_timeout(700)
            page.screenshot(path=str(screenshots / name), full_page=True)
            page.wait_for_timeout(1300)

    try:
        with sync_playwright() as p:
            browser = p.chromium.launch()
            options = {"viewport": {"width": 1500, "height": 1080}, "reduced_motion": "reduce"}
            if args.capture:
                options.update(
                    record_video_dir=str(cache), record_video_size={"width": 1500, "height": 1080}
                )
            context = browser.new_context(**options)
            page = context.new_page()
            page.on("pageerror", lambda error: errors.append(str(error)))
            page.goto(f"http://127.0.0.1:{http.server_port}")
            expect(page.locator("#right-code")).to_contain_text("vector.maskedload")
            check(
                "actual source kernel shown",
                "linalg.matmul" in page.locator("#left-code").inner_text(),
            )
            check(
                "actual lowered loops shown", "scf.for" in page.locator("#right-code").inner_text()
            )
            check(
                "lowered operation is no longer linalg.matmul",
                "linalg.matmul" not in page.locator("#right-code").inner_text(),
            )
            check(
                "four compiled configurations", page.locator("#configuration option").count() == 4
            )
            check(
                "recorded differential result visible",
                "416" in page.locator("#verified").inner_text(),
            )
            shot(page, "source-and-lowering.png")
            page.locator("#right-stage").select_option("kernel.s")
            expect(page.locator("#right-code")).to_contain_text("mulps")
            check(
                "real native SIMD assembly shown",
                "addps" in page.locator("#right-code").inner_text(),
            )
            page.locator("#left-stage").select_option("tiled.mlir")
            expect(page.locator("#left-code")).to_contain_text("vector.maskedload")
            page.locator("#left-code .code-line").filter(
                has_text="vector.maskedload"
            ).first.scroll_into_view_if_needed()
            page.locator("#right-code .code-line").filter(
                has_text="mulps"
            ).first.scroll_into_view_if_needed()
            shot(page, "ir-and-assembly.png")
            page.locator("#right-stage").select_option("kernel.ll")
            expect(page.locator("#right-code")).to_contain_text("llvm.masked.load")
            check(
                "LLVM arithmetic is unfused",
                "fadd <8 x float>" in page.locator("#right-code").inner_text()
                and "llvm.fma" not in page.locator("#right-code").inner_text(),
            )
            page.locator("#configuration").select_option("tile4")
            expect(page.locator("#right-code")).to_contain_text("fadd <4 x float>")
            check(
                "configuration switches actual artifact",
                "3 × 5 × 7" in page.locator("#configuration").inner_text(),
            )
            page.locator("#contract-open").click()
            check(
                "numerical contract opens",
                page.locator("#contract").get_attribute("open") is not None,
            )
            check(
                "artifact fingerprint exposed",
                "SHA-256" in page.locator("#artifact-hash").inner_text(),
            )
            page.get_by_role("button", name="Execution", exact=True).click()
            check(
                "all eight fixed benchmark shapes retained",
                page.locator(".benchmark-row").count() == 8,
            )
            check("all warm samples plotted", page.locator("#trial-chart circle").count() == 42)
            page.locator("#configuration").select_option("tile8")
            page.locator(".benchmark-row").nth(1).click()
            check(
                "case selection updates distribution",
                "3 × 5 × 7" == page.locator("#trial-title").inner_text(),
            )
            check(
                "both raw series remain visible", page.locator("#trial-chart circle").count() == 42
            )
            shot(page, "native-timing-review.png")
            page.locator(".distribution summary").click()
            check(
                "cache limitations disclosed",
                "neither guarantees a hardware cold cache"
                in page.locator("#timing-scope").inner_text(),
            )
            check(
                "native boundary included in scope",
                "including validation" in page.locator("#timing-scope").inner_text(),
            )
            page.get_by_role("button", name="Failures", exact=True).click()
            check(
                "all compiler diagnostics retained",
                page.locator(".diagnostic-button").count() == 14,
            )
            page.locator(".diagnostic-button").filter(has_text="unknown-inner-stride").click()
            check(
                "actual legality error visible",
                "unit inner stride" in page.locator("#diagnostic-output").inner_text(),
            )
            shot(page, "legality-diagnostic.png")
            page.locator(".fault-review").scroll_into_view_if_needed()
            check(
                "fault is explicitly controlled",
                "controlled fault injection"
                in page.locator(".fault-review").inner_text().casefold(),
            )
            check(
                "reduction includes zero-K witness",
                "K=0" in page.locator("#fault-witness").inner_text(),
            )
            check(
                "both crashes and non-crashes retained",
                page.locator(".reduction-step.pass").count() >= 2
                and page.locator(".reduction-step:not(.pass)").count() >= 3,
            )
            shot(page, "tail-fault-reduction.png")
            check(
                "desktop has no page overflow",
                page.evaluate("document.documentElement.scrollWidth <= innerWidth"),
            )
            video = page.video
            context.close()
            if args.capture and video:
                subprocess.run(
                    [
                        "ffmpeg",
                        "-y",
                        "-i",
                        video.path(),
                        "-c:v",
                        "libx264",
                        "-preset",
                        "medium",
                        "-crf",
                        "23",
                        "-pix_fmt",
                        "yuv420p",
                        "-movflags",
                        "+faststart",
                        str(recordings / "compiler-review-walkthrough.mp4"),
                    ],
                    check=True,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                )
            mobile = browser.new_page(
                viewport={"width": 390, "height": 844},
                reduced_motion="reduce",
                is_mobile=True,
                has_touch=True,
            )
            mobile.on("pageerror", lambda error: errors.append(str(error)))
            mobile.goto(f"http://127.0.0.1:{http.server_port}")
            expect(mobile.locator("#right-code")).to_contain_text("vector.maskedload")
            check(
                "mobile code contained within panes",
                mobile.evaluate("document.documentElement.scrollWidth <= innerWidth"),
            )
            shot(mobile, "mobile-lowering.png")
            mobile.get_by_role("button", name="Execution", exact=True).click()
            check(
                "mobile timing view no overflow",
                mobile.evaluate("document.documentElement.scrollWidth <= innerWidth"),
            )
            check(
                "mobile plot renders repeated data",
                mobile.locator("#trial-chart circle").count() == 42,
            )
            shape = mobile.locator(".benchmark-row").last.locator("span").first.bounding_box()
            ratio = mobile.locator(".benchmark-row").last.locator(".ratio-bar").bounding_box()
            check(
                "mobile longest shape does not overlap ratio",
                shape["x"] + shape["width"] <= ratio["x"],
            )
            shot(mobile, "mobile-execution.png")
            mobile.close()
            browser.close()
        check("no browser JavaScript errors", not errors)
        (ROOT / "reports/browser-checks.json").write_text(
            json.dumps(
                {
                    "passed": True,
                    "count": len(checks),
                    "checks": checks,
                    "errors": errors,
                    "captured": args.capture,
                    "report_run_id": http.report_run_id,
                    "report_sha256": http.report_sha256,
                },
                indent=2,
            )
            + "\n"
        )
        print("Passed", len(checks), "browser checks")
    finally:
        http.shutdown()
        http.server_close()
        thread.join(timeout=3)


if __name__ == "__main__":
    main()
