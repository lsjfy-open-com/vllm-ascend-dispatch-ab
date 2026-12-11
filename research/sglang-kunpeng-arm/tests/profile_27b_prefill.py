"""Collect Ascend PyTorch CPU trace and output IDs for a fixed diagnostic request."""
import argparse
import json
import os
from pathlib import Path
import time
from urllib.request import Request, urlopen


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--port", type=int, default=31287)
parser.add_argument("--directory", type=Path, default=Path.cwd())
parser.add_argument("--with-stack", action="store_true")
parser.add_argument("--with-device", action="store_true")
parser.add_argument("--flush-cache", action="store_true")
args = parser.parse_args()
base = f"http://127.0.0.1:{args.port}/"
pid = int((args.directory / "pid").read_text())
key = (args.directory / "admin").read_text().strip()
for _ in range(150):
    try:
        with urlopen(base + "health", timeout=2):
            break
    except OSError:
        os.kill(pid, 0)
        time.sleep(2)
else:
    raise TimeoutError("Service remained unhealthy")


def post(endpoint, body):
    request = Request(base + endpoint, json.dumps(body).encode(), {
        "Authorization": "Bearer " + key, "Content-Type": "application/json",
    })
    with urlopen(request, timeout=90) as response:
        return response.read()


if args.flush_cache:
    post("flush_cache", {})

trace_dir = "trace-device" if args.with_device else "trace"
trace = (args.directory / trace_dir).resolve()
activities = ["CPU", "GPU"] if args.with_device else ["CPU"]
print(post("start_profile", {
    "output_dir": str(trace), "activities": activities,
    "with_stack": args.with_stack, "record_shapes": False,
}).decode().strip())
try:
    response = json.loads(post("generate", {
        "input_ids": [203] + [9707, 11] * 128,
        "sampling_params": {"max_new_tokens": 4, "temperature": 0},
    }))
    print(json.dumps({"output_ids": response["output_ids"]}))
finally:
    print(post("stop_profile", {}).decode().strip())
for path in trace.rglob("trace_view.json"):
    print(path, path.stat().st_size)
