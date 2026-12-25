"""Read-only review server. Verifies and caches one immutable compiler report."""

import argparse
import hashlib
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json
import re
from urllib.parse import urlsplit
from .compiler import ROOT

WALL = "/wall/"
SAME_ORIGIN = "default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; frame-ancestors 'none'"
# The wall page is one closed file: its own script and fonts, and no way to talk to anything.
ONE_FILE = "default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src data:; font-src data:; base-uri 'none'; frame-ancestors 'none'"


def verified_report(root=ROOT):
    pointer = json.loads((root / "reports/current.json").read_bytes())
    if not re.fullmatch(r"[0-9]{8}T[0-9]{6}Z", pointer["bundle"]):
        raise ValueError("Invalid report bundle")
    folder = root / "reports/bundles" / pointer["bundle"]
    raw = (folder / "inventory.json").read_bytes()
    if hashlib.sha256(raw).hexdigest() != pointer["inventory_sha256"]:
        raise ValueError("Report inventory integrity failure")
    inventory = json.loads(raw)
    required = {"results.json", "toolchain-packages.tsv"} | {
        f"artifacts/{configuration}/{kind}"
        for configuration in ["scalar", "tile4", "tile8", "tile16"]
        for kind in ["source.mlir", "tiled.mlir", "llvm.mlir", "kernel.ll", "kernel.s"]
    }
    if set(inventory) != required:
        raise ValueError("Incomplete or unexpected report artifact set")
    files = {}
    for name, digest in inventory.items():
        if not re.fullmatch(
            r"(?:results\.json|toolchain-packages\.tsv|artifacts/(?:scalar|tile4|tile8|tile16)/(?:source\.mlir|tiled\.mlir|llvm\.mlir|kernel\.ll|kernel\.s))",
            name,
        ):
            raise ValueError("Unexpected report artifact")
        data = (folder / name).read_bytes()
        if hashlib.sha256(data).hexdigest() != digest:
            raise ValueError(f"Artifact integrity failure: {name}")
        files["/api/" + name] = data
    return files


def server(port):
    files = verified_report()
    for name in ["index.html", "style.css", "app.js"]:
        files["/" if name == "index.html" else "/" + name] = (ROOT / "ui" / name).read_bytes()

    files[WALL] = (ROOT / "wall/index.html").read_bytes()
    for name in ["Rozha.woff2", "Albert.woff2"]:
        files["/wall/page/" + name] = (ROOT / "wall/page" / name).read_bytes()

    class Handler(BaseHTTPRequestHandler):
        def do_GET(self):
            path = urlsplit(self.path).path
            data = files.get(path)
            if data is None:
                self.send_error(404)
                return
            kind = (
                "application/json"
                if path.endswith(".json")
                else "text/javascript"
                if path.endswith(".js")
                else "text/css"
                if path.endswith(".css")
                else "text/html"
                if path in ("/", WALL)
                else "font/woff2"
                if path.endswith(".woff2")
                else "text/plain"
            )
            self.send_response(200)
            self.send_header(
                "Content-Type", kind + ("" if kind.startswith("font") else "; charset=utf-8")
            )
            self.send_header("Content-Length", str(len(data)))
            self.send_header("X-Content-Type-Options", "nosniff")
            self.send_header("Cache-Control", "no-store")
            self.send_header(
                "Content-Security-Policy",
                ONE_FILE if path == WALL else SAME_ORIGIN,
            )
            self.end_headers()
            self.wfile.write(data)

        def log_message(self, *args):
            pass

    http = ThreadingHTTPServer(("127.0.0.1", port), Handler)
    http.report_sha256 = hashlib.sha256(files["/api/results.json"]).hexdigest()
    http.report_run_id = json.loads(files["/api/results.json"])["run_id"]
    return http


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--port", type=int, default=8871)
    args = parser.parse_args()
    http = server(args.port)
    print(f"Tile compiler review http://127.0.0.1:{http.server_port}", flush=True)
    try:
        http.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        http.server_close()
