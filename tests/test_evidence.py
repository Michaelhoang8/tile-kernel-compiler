import hashlib
import json
from pathlib import Path
import shutil
import tempfile
import threading
import unittest
from urllib.error import HTTPError
from urllib.request import urlopen, Request

from scripts.audit_report import audit
from tilelab.compiler import ROOT
from tilelab.serve import verified_report, server


class EvidenceTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        pointer = json.loads((ROOT / "reports/current.json").read_bytes())
        self.bundle = self.root / "reports/bundles" / pointer["bundle"]
        shutil.copytree(ROOT / "reports/bundles" / pointer["bundle"], self.bundle)
        shutil.copyfile(ROOT / "reports/current.json", self.root / "reports/current.json")

    def rewrite_inventory(self, mutation):
        path = self.bundle / "inventory.json"
        inventory = json.loads(path.read_bytes())
        mutation(inventory)
        path.write_text(json.dumps(inventory))
        pointer = self.root / "reports/current.json"
        data = json.loads(pointer.read_bytes())
        data["inventory_sha256"] = hashlib.sha256(path.read_bytes()).hexdigest()
        pointer.write_text(json.dumps(data))

    def test_actual_evidence_reconciles(self):
        self.assertEqual(audit()["benchmark_rows"], 32)

    def test_inventory_corruption_fails_closed(self):
        with (self.bundle / "inventory.json").open("ab") as stream:
            stream.write(b" ")
        with self.assertRaisesRegex(ValueError, "inventory integrity"):
            verified_report(self.root)

    def test_artifact_corruption_fails_closed(self):
        (self.bundle / "artifacts/tile8/kernel.ll").write_text("changed IR")
        with self.assertRaisesRegex(ValueError, "Artifact integrity"):
            verified_report(self.root)

    def test_incomplete_inventory_rejected_even_with_recomputed_hash(self):
        self.rewrite_inventory(lambda data: data.pop("artifacts/tile8/kernel.ll"))
        with self.assertRaisesRegex(ValueError, "artifact set"):
            verified_report(self.root)

    def test_extra_path_rejected_even_with_recomputed_hash(self):
        self.rewrite_inventory(lambda data: data.update({"../../secret": "0" * 64}))
        with self.assertRaisesRegex(ValueError, "artifact set"):
            verified_report(self.root)

    def test_pointer_path_escape_rejected(self):
        (self.root / "reports/current.json").write_text(json.dumps({"bundle": "../../etc"}))
        with self.assertRaisesRegex(ValueError, "Invalid report bundle"):
            verified_report(self.root)

    def test_modified_ratio_detected_independently(self):
        report_file = self.bundle / "results.json"
        report = json.loads(report_file.read_bytes())
        report["benchmark"]["cases"][1]["scalar_over_variant_ratio"] += 0.1
        report_file.write_text(json.dumps(report))
        self.rewrite_inventory(
            lambda data: data.update(
                {"results.json": hashlib.sha256(report_file.read_bytes()).hexdigest()}
            )
        )
        # Copy the compiler/source files needed to reach the independent metric checks.
        for folder in ["src", "native", "kernels", "docs", "third_party"]:
            shutil.copytree(
                ROOT / folder,
                self.root / folder,
                ignore=shutil.ignore_patterns("screenshots", "recordings"),
            )
        shutil.copyfile(ROOT / "CMakeLists.txt", self.root / "CMakeLists.txt")
        with self.assertRaisesRegex(ValueError, "ratio disagreement"):
            audit(self.root)


class HttpTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.http = server(0)
        cls.thread = threading.Thread(target=cls.http.serve_forever, daemon=True)
        cls.thread.start()
        cls.url = f"http://127.0.0.1:{cls.http.server_port}"

    @classmethod
    def tearDownClass(cls):
        cls.http.shutdown()
        cls.http.server_close()
        cls.thread.join(timeout=3)

    def test_report_and_security_headers(self):
        with urlopen(self.url + "/api/results.json") as response:
            self.assertTrue(json.load(response)["passed"])
            self.assertEqual(response.headers["X-Content-Type-Options"], "nosniff")
            self.assertIn("frame-ancestors 'none'", response.headers["Content-Security-Policy"])

    def test_paths_are_whitelisted(self):
        for path in ["/../Dockerfile", "/%2e%2e/Dockerfile", "/runtime/secret.so"]:
            with self.subTest(path=path), self.assertRaises(HTTPError) as error:
                urlopen(self.url + path)
            self.assertEqual(error.exception.code, 404)

    def test_execution_endpoint_does_not_exist(self):
        with self.assertRaises(HTTPError) as error:
            urlopen(Request(self.url + "/compile", data=b"arbitrary source", method="POST"))
        self.assertEqual(error.exception.code, 501)


if __name__ == "__main__":
    unittest.main()
