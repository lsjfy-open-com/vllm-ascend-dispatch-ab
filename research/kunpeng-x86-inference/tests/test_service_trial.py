"""Exercise the HTTP adapter against a local streaming fixture, without an accelerator."""
import hashlib
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json
import os
from pathlib import Path
import socket
import subprocess
import sys
import tempfile
import unittest


ADAPTER = Path(__file__).resolve().parents[1] / "tools" / "service_trial.py"


class Handler(BaseHTTPRequestHandler):
    def send_data(self, data, mime):
        self.send_response(200)
        self.send_header("Content-Type", mime)
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        obj = {"data": [{"id": "research-model"}]} if self.path == "/v1/models" else {}
        self.send_data(json.dumps(obj).encode(), "application/json")

    def do_POST(self):
        body = self.rfile.read(int(self.headers.get("Content-Length", "0")))
        if self.path in ("/start_profile", "/stop_profile"):
            with (Path(os.environ["BENCH_TRIAL_DIR"]) / "fixture-profile.log").open("a") as handle:
                print(self.path, file=handle)
            self.send_data(b"{}", "application/json")
            return
        assert self.path == "/v1/completions"
        prompt = json.loads(body)
        assert prompt["return_token_ids"] and prompt["max_tokens"] == 4
        seed = prompt["prompt"][0]
        chunks = [[seed], [seed + 1], [seed + 2, seed + 3]]
        incomplete = os.environ.get("FIXTURE_MODE") == "incomplete"
        stream = b"".join(b"data: " + json.dumps({"choices": [{"index": 0, "token_ids": chunk, "finish_reason": "length" if i == 2 else None}]}).encode()
                          + b"\n\n" for i, chunk in enumerate(chunks))
        self.send_data(stream if incomplete else stream+b"data: [DONE]\n\n", "text/event-stream")


class ServiceTrialTest(unittest.TestCase):
    def run_adapter(self, directory, mode, profile):
        with socket.socket() as sock:
            sock.bind(("127.0.0.1", 0))
            port = str(sock.getsockname()[1])
        result = subprocess.run([sys.executable, str(ADAPTER), "--port", port, "--batch", "2",
                                 "--rounds", "2", "--input-len", "4", "--output-len", "4",
                                 "--startup-timeout", "8", "--timeout", "3", "--",
                                 sys.executable, __file__, "fixture", port],
                                capture_output=True, text=True, timeout=15,
                                env={**os.environ, "BENCH_TRIAL_DIR": str(directory),
                                     "BENCH_PROFILE": profile, "BENCH_TRACE_DIR": str(directory/"trace"),
                                     "FIXTURE_MODE": mode})
        with socket.socket() as check:
            self.assertNotEqual(check.connect_ex(("127.0.0.1", int(port))), 0)
        return result

    def test_profile_window_and_output(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            result = self.run_adapter(directory, "ok", "torch-npu")
            self.assertEqual(result.returncode, 0, result.stderr)
            metrics = json.loads((directory / "service-metrics.json").read_text())
            rows = [json.loads(s) for s in (directory / "requests.jsonl").read_text().splitlines()]
            self.assertEqual([r["request_index"] for r in rows], [0, 1, 2, 3])
            output = [r["token_ids"] for r in rows]
            self.assertEqual(metrics["correctness_digest"],
                             hashlib.sha256(json.dumps(output, separators=(",", ":")).encode()).hexdigest())
            self.assertEqual(metrics["output_tokens"], 16)
            self.assertEqual(len(metrics["itl_ms"]), 4)
            self.assertEqual((directory/"fixture-profile.log").read_text().splitlines(),
                             ["/start_profile", "/stop_profile"])
            self.assertEqual(len(json.loads((directory/"startup-metrics.json").read_text())["warmup_ttft_ms"]), 2)

    def test_incomplete_stream_is_excluded(self):
        with tempfile.TemporaryDirectory() as temp:
            directory = Path(temp)
            result = self.run_adapter(directory, "incomplete", "none")
            self.assertNotEqual(result.returncode, 0)
            self.assertIn("Incomplete SSE", result.stderr)
            self.assertFalse((directory / "service-metrics.json").exists())


if __name__ == "__main__":
    if sys.argv[1:2] == ["fixture"]:
        ThreadingHTTPServer(("127.0.0.1", int(sys.argv[2])), Handler).serve_forever()
    else:
        unittest.main()
