#!/usr/bin/env python3
"""Measure one fresh loopback vLLM server under run_trial.py (Linux or macOS)."""
import argparse
from datetime import datetime, timezone
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import random
import signal
import socket
import subprocess
import sys
import time
from urllib.error import URLError
from urllib.request import Request, urlopen


def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(",", ":")).encode()).hexdigest()


def prompt_for(seed, index, length):
    # Explicit IDs avoid tokenizer differences. Qwen3.5 contains IDs 256..4095.
    rng = random.Random(f"{seed}/{index}")
    return [rng.randrange(256, 4096) for _ in range(length)]


def completion(url, model, prompt, output_len, timeout):
    payload = dict(model=model, prompt=prompt, temperature=0, max_tokens=output_len,
                   ignore_eos=True, stream=True, return_token_ids=True)
    req = Request(url + "/v1/completions", data=json.dumps(payload).encode(),
                  headers={"Content-Type": "application/json"})
    started = time.monotonic_ns()
    tokens, chunk_times, chunk_sizes = [], [], []
    finish_reason = None
    with urlopen(req, timeout=timeout) as response:
        for raw in response:
            when = time.monotonic_ns()
            if not raw.startswith(b"data:"):
                continue
            body = raw[5:].strip()
            if body == b"[DONE]":
                break
            event = json.loads(body)
            if "error" in event:
                raise RuntimeError(str(event["error"]))
            for choice in event.get("choices", []):
                if choice.get("finish_reason") is not None:
                    finish_reason = choice["finish_reason"]
                ids = choice.get("token_ids") or []
                if not ids:
                    continue
                if choice.get("index", 0) != 0 or not all(type(x) is int for x in ids):
                    raise ValueError("Unexpected completion index or token IDs")
                chunk_times.append((when-started)/1e6)
                chunk_sizes.append(len(ids))
                tokens.extend(ids)
        else:
            raise ValueError("Incomplete SSE stream (no DONE event)")
    if len(tokens) != output_len:
        raise ValueError(f"Expected {output_len} output IDs, received {len(tokens)}; check return_token_ids support")
    if finish_reason != "length":
        raise ValueError(f"Expected a length-limited completion, received {finish_reason!r}")
    itl = [chunk_times[i] - chunk_times[i-1] for i in range(1, len(chunk_times))
           if chunk_sizes[i-1] == chunk_sizes[i] == 1]
    return dict(token_ids=tokens, finish_reason=finish_reason, ttft_ms=chunk_times[0],
                tpot_ms=(chunk_times[-1]-chunk_times[0])/(len(tokens)-1) if len(tokens)>1 else None,
                itl_ms=itl, chunk_sizes=chunk_sizes, chunk_arrival_ms=chunk_times,
                request_begin_monotonic_ns=started)


def cpu_snapshot(parent):
    """Read CPU ticks of live server descendants and reaped children at two boundaries."""
    if not Path("/proc/self/stat").is_file():
        return None
    seen, todo, ticks = set(), [parent], 0
    try:
        while todo:
            pid = todo.pop()
            stat = Path(f"/proc/{pid}/stat").read_text().rsplit(")", 1)[1].split()
            identity = (pid, stat[19])  # starttime disambiguates recycled PIDs
            if identity in seen:
                continue
            seen.add(identity)
            ticks += sum(int(t) for t in stat[11:15])
            for task in Path(f"/proc/{pid}/task").iterdir():
                todo.extend(map(int, (task/"children").read_text().split()))
        return seen, ticks / os.sysconf("SC_CLK_TCK")
    except (OSError, ValueError, IndexError):
        return None


def save_json(path, value):
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(json.dumps(value, indent=2) + "\n")
    tmp.replace(path)


def stop_server(proc):
    # Descendant NPU workers can outlive a failed launcher.
    try:
        os.killpg(proc.pid, signal.SIGTERM)
        proc.wait(timeout=4)
    except (ProcessLookupError, subprocess.TimeoutExpired):
        pass
    try:
        os.killpg(proc.pid, signal.SIGKILL)
    except ProcessLookupError:
        pass
    proc.wait()


def post(url, timeout):
    with urlopen(Request(url, data=b"", method="POST"), timeout=timeout) as response:
        response.read()


def measure(args, run_dir, proc, url, started, profile):
    deadline = time.monotonic() + args.startup_timeout
    while True:
        if proc.poll() is not None:
            raise RuntimeError(f"Server exited with {proc.returncode}; inspect server.log")
        try:
            with urlopen(url + "/health", timeout=1) as response:
                if response.status == 200:
                    break
        except (OSError, URLError):
            pass
        if time.monotonic() >= deadline:
            raise TimeoutError("Timed out waiting for /health")
        time.sleep(.25)
    ready = time.monotonic() - started
    with urlopen(url + "/v1/models", timeout=args.timeout) as resp:
        names = [m["id"] for m in json.load(resp)["data"]]
    if args.model_name not in names:
        raise ValueError(f"Expected served name {args.model_name!r}, got {names!r}")
    config = dict(version="token-id-waves-v1", seed=args.seed, batch=args.batch,
                  input_len=args.input_len, output_len=args.output_len, rounds=args.rounds,
                  temperature=0, ignore_eos=True, model_name=args.model_name)
    prompts = [prompt_for(args.seed, i, args.input_len) for i in range(args.batch * args.rounds)]
    def request_tokens(prompt):
        return completion(url, args.model_name, prompt, args.output_len, args.timeout)
    with ThreadPoolExecutor(max_workers=args.batch) as pool:
        # Distinct deterministic warmup wave. Its TTFT is recorded separately.
        warm = list(pool.map(request_tokens, [prompt_for(args.seed, -i-1, args.input_len)
                                              for i in range(args.batch)]))
        save_json(run_dir/"startup-metrics.json", dict(ready_s=ready, ready_scope="spawn_to_http_health",
                  warmup_ttft_ms=[r["ttft_ms"] for r in warm], polling_interval_s=.25))
        if profile:
            post(url+"/start_profile", args.timeout)
        before = cpu_snapshot(proc.pid)
        start_utc = datetime.now(timezone.utc).isoformat()
        window_begin = time.monotonic_ns()
        results = []
        try:
            for offset in range(0, len(prompts), args.batch):
                results.extend(pool.map(request_tokens, prompts[offset:offset+args.batch]))
        finally:
            window_end = time.monotonic_ns()
            end_utc = datetime.now(timezone.utc).isoformat()
            after = cpu_snapshot(proc.pid)
            if profile and proc.poll() is None:
                post(url+"/stop_profile", args.timeout)
    cpu_s = None
    if before and after and before[0] == after[0] and after[1] >= before[1]:
        cpu_s = after[1]-before[1]
    with (run_dir/"requests.jsonl").open("x") as out:
        for i, (prompt, r) in enumerate(zip(prompts, results)):
            out.write(json.dumps(dict(request_index=i, input_ids=prompt, **r))+"\n")
    tokens = [r["token_ids"] for r in results]
    metrics = dict(ready_s=ready, elapsed_s=(window_end-window_begin)/1e9,
                   window_start_monotonic_ns=window_begin, window_end_monotonic_ns=window_end,
                   window_start_utc=start_utc, window_end_utc=end_utc,
                   request_count=len(tokens), output_tokens=sum(map(len,tokens)), cpu_s=cpu_s,
                   cpu_scope="server_process_tree", ttft_ms=[r["ttft_ms"] for r in results],
                   tpot_ms=[r["tpot_ms"] for r in results if r["tpot_ms"] is not None],
                   itl_ms=[v for r in results for v in r["itl_ms"]],
                   itl_scope="adjacent_single_token_chunks", correctness_digest=digest(tokens),
                   workload=config, workload_digest=digest([config,prompts]))
    save_json(run_dir/"service-metrics.json", metrics)
    print(f"Completed {len(results)} requests, {metrics['output_tokens']} output tokens; ready {ready:.3f} s")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=8000)
    parser.add_argument("--model-name", default="research-model")
    parser.add_argument("--batch", type=int, default=8)
    parser.add_argument("--input-len", type=int, default=64)
    parser.add_argument("--output-len", type=int, default=32)
    parser.add_argument("--rounds", type=int, default=4)
    parser.add_argument("--seed", type=int, default=920)
    parser.add_argument("--timeout", type=int, default=180, help="socket timeout and profile flush timeout, seconds")
    parser.add_argument("--startup-timeout", type=int, default=900)
    parser.add_argument("command", nargs=argparse.REMAINDER)
    args = parser.parse_args()
    cmd = args.command[1:] if args.command[:1] == ["--"] else args.command
    if not cmd or min(args.batch,args.input_len,args.output_len,args.rounds,args.timeout,args.startup_timeout) < 1:
        parser.error("A server command and positive workload sizes/timeouts are required")
    if args.output_len < 2:
        parser.error("Use at least two output tokens to measure TPOT")
    if not os.getenv("BENCH_TRIAL_DIR"):
        parser.error("Launch through run_trial.py or set BENCH_TRIAL_DIR to an empty trial directory")
    run_dir = Path(os.environ["BENCH_TRIAL_DIR"]).resolve()
    profile = os.environ.get("BENCH_PROFILE") == "torch-npu"
    if profile and not any(arg.split("=")[0] == "--profiler-config" for arg in cmd):
        cmd += ["--profiler-config", json.dumps({"profiler":"torch", "torch_profiler_dir":os.environ["BENCH_TRACE_DIR"],
                                                 "torch_profiler_with_stack":False})]
    with socket.socket() as sock:
        sock.setsockopt(socket.SOL_SOCKET,socket.SO_REUSEADDR,1)
        sock.bind(("127.0.0.1",args.port))  # reject an occupied port before spawn
    if (run_dir/"server-command.json").exists():
        parser.error("This directory already contains a service trial. Use a fresh trial ID.")
    save_json(run_dir/"server-command.json", cmd)
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(143))
    with (run_dir/"server.log").open("x") as log:
        started = time.monotonic()
        proc = subprocess.Popen(cmd, stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
        try:
            measure(args, run_dir, proc, f"http://127.0.0.1:{args.port}", started, profile)
        finally:
            stop_server(proc)


if __name__ == "__main__":
    main()
