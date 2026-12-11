"""Run a paired prompt-length and concurrency sweep against a local SGLang service."""

import argparse
from concurrent.futures import ThreadPoolExecutor
import http.client
import json
from pathlib import Path
import threading
import time


LENGTHS = (64, 256, 1024)
CONCURRENCIES = (1, 2, 4, 8)
PROFILE_CELLS = ((64, 1), (256, 4), (1024, 8))
WARMUP = 2
BATCHES = 8
OUTPUT_TOKENS = 16
PASSAGES = {
    "english": (
        "A valley transport survey records road closures, passenger counts, bus arrival times, "
        "and flood warnings. Explain what evidence would justify rescheduling the next shuttle."
    ),
    "chinese": (
        "社区档案记录了公共交通、市场营业时间和暴雨预警。请区分已经核实的事实、"
        "仍需确认的线索，以及下一步需要跟进的问题。"
    ),
    "code": (
        'Review this Python fragment and explain its error-handling behavior.\n'
        'def summarize(items):\n    counts = {}\n    for item in items:\n'
        '        key = item.get("category", "unknown")\n'
        '        counts[key] = counts.get(key, 0) + 1\n    return counts\n'
    ),
}


def build_manifest(tokenizer_path, destination):
    from tokenizers import Tokenizer

    tokenizer = Tokenizer.from_file(str(tokenizer_path))
    count = (WARMUP + BATCHES) * max(CONCURRENCIES)
    catalog = {}
    for target in LENGTHS:
        cases = []
        for index in range(count):
            kind, passage = list(PASSAGES.items())[index % len(PASSAGES)]
            text = f"{target}-{index:03d} | {kind}\n" + "\n".join(
                f"{item + 1}. {passage}" for item in range(target // 10 + 2)
            )
            ids = tokenizer.encode(text, add_special_tokens=False).ids
            for cutoff in range(target, target - 8, -1):
                prompt = tokenizer.decode(ids[:cutoff], skip_special_tokens=False)
                size = len(tokenizer.encode(prompt, add_special_tokens=False).ids)
                if len(ids) >= target and target - 3 <= size <= target:
                    break
            else:
                raise ValueError(f"Cannot generate {target}-token case {index}")
            cases.append(dict(id=f"{target}-{index:03d}", kind=kind, tokens=size, text=prompt))
        catalog[str(target)] = cases
    destination.write_text(json.dumps(catalog, ensure_ascii=False) + "\n")


def post(port, endpoint, body, key):
    conn = http.client.HTTPConnection("127.0.0.1", port, timeout=180)
    try:
        conn.request("POST", "/" + endpoint, json.dumps(body), {
            "Authorization": "Bearer " + key, "Content-Type": "application/json",
        })
        response = conn.getresponse()
        data = response.read().decode()
        if response.status != 200:
            raise RuntimeError(f"{endpoint}: HTTP {response.status}: {data[:240]}")
        return data
    finally:
        conn.close()


def generate(port, case, gate):
    body = json.dumps({
        "text": case["text"], "stream": True,
        "sampling_params": {"temperature": 0, "max_new_tokens": OUTPUT_TOKENS, "ignore_eos": True},
    })
    conn = http.client.HTTPConnection("127.0.0.1", port, timeout=180)
    gate.wait()
    start = time.perf_counter_ns()
    finish = first = prompt_tokens = cached_tokens = None
    output = []
    try:
        conn.request("POST", "/generate", body, {"Content-Type": "application/json"})
        response = conn.getresponse()
        if response.status != 200:
            raise RuntimeError(f"{case['id']}: HTTP {response.status}: {response.read(240)!r}")
        for line in response:
            if not line.startswith(b"data: "):
                continue
            payload = line[6:].strip()
            if payload == b"[DONE]":
                break
            packet = json.loads(payload)
            meta = packet.get("meta_info") or {}
            ids = packet.get("output_ids") or []
            if ids:
                if first is None:
                    first = time.perf_counter_ns()
                count = meta["completion_tokens"]
                if len(ids) == count:
                    output = ids
                elif len(output) + len(ids) == count:
                    output.extend(ids)
                else:
                    raise ValueError(f"Unexpected streaming token count for {case['id']}")
            prompt_tokens = meta.get("prompt_tokens", prompt_tokens)
            cached_tokens = meta.get("cached_tokens", cached_tokens)
            finish = meta.get("finish_reason")
            if finish:
                break
        end = time.perf_counter_ns()
    finally:
        conn.close()
    if first is None or not finish or len(output) != OUTPUT_TOKENS or prompt_tokens != case["tokens"]:
        raise ValueError(f"Incomplete or mismatched response for {case['id']}: {prompt_tokens}, {len(output)}, {finish}")
    return {
        "id": case["id"], "kind": case["kind"], "prompt_tokens": prompt_tokens,
        "cached_tokens": cached_tokens, "output_ids": output,
        "ttft_ms": (first - start) / 1e6, "e2e_ms": (end - start) / 1e6, "end_ns": end,
    }


def wave(pool, port, prompts):
    started = []
    gate = threading.Barrier(len(prompts) + 1, action=lambda: started.append(time.perf_counter_ns()))
    futures = [pool.submit(generate, port, case, gate) for case in prompts]
    gate.wait(timeout=20)
    requests = [future.result() for future in futures]
    wall_ms = (max(request.pop("end_ns") for request in requests) - started[0]) / 1e6
    return {"wall_ms": wall_ms, "requests": requests}


def run(port, directory, manifest, reverse):
    catalog = json.loads(manifest.read_text())
    key = (directory / "admin").read_text().strip()
    cells = [(n, c) for n in LENGTHS for c in CONCURRENCIES]
    if reverse:
        cells.reverse()
    with ThreadPoolExecutor(max_workers=max(CONCURRENCIES)) as pool:
        with (directory / "matrix.jsonl").open("w") as records:
            for length, concurrency in cells:
                post(port, "flush_cache", {}, key)
                cases = catalog[str(length)]
                for index in range(WARMUP + BATCHES):
                    offset = index * concurrency
                    result = wave(pool, port, cases[offset:offset + concurrency])
                    print(json.dumps(dict(length=length, concurrency=concurrency, index=index,
                                          warmup=index < WARMUP, **result)), file=records, flush=True)
                print(f"Measured {length} tokens, concurrency {concurrency}", flush=True)


def profile(port, directory, manifest, cells=PROFILE_CELLS, repeats=1):
    catalog = json.loads(manifest.read_text())
    key = (directory / "admin").read_text().strip()
    with ThreadPoolExecutor(max_workers=max(CONCURRENCIES)) as pool:
        for length, concurrency in cells:
            cases = catalog[str(length)]
            for repeat in range(repeats):
                suffix = f"-r{repeat + 1}" if repeats > 1 else ""
                trace = directory / f"trace-{length}-c{concurrency}{suffix}"
                post(port, "flush_cache", {}, key)
                post(port, "start_profile", {
                    "output_dir": str(trace.resolve()), "activities": ["CPU", "GPU"],
                    "with_stack": False, "record_shapes": False,
                }, key)
                try:
                    offset = len(cases) - (repeat + 1) * concurrency
                    result = wave(pool, port, cases[offset:offset + concurrency])
                finally:
                    post(port, "stop_profile", {}, key)
                if not list(trace.rglob("trace_view.json")):
                    raise RuntimeError(f"Missing profiler timeline for {trace}")
                print(json.dumps(dict(length=length, concurrency=concurrency, repeat=repeat, **result)),
                      flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    manifest = sub.add_parser("manifest")
    manifest.add_argument("tokenizer", type=Path)
    manifest.add_argument("destination", type=Path)
    for name in ("run", "profile"):
        action = sub.add_parser(name)
        action.add_argument("manifest", type=Path)
        action.add_argument("directory", type=Path)
        action.add_argument("--port", type=int, required=True)
        if name == "run":
            action.add_argument("--reverse", action="store_true")
        else:
            action.add_argument("--focus", nargs=2, metavar=("LENGTH", "CONCURRENCY"), type=int)
            action.add_argument("--repeats", choices=range(1, 4), type=int, default=1)
    options = parser.parse_args()
    if options.command == "manifest":
        build_manifest(options.tokenizer, options.destination)
    elif options.command == "run":
        run(options.port, options.directory, options.manifest, options.reverse)
    else:
        cells = PROFILE_CELLS
        if options.focus:
            length, concurrency = options.focus
            if length not in LENGTHS or concurrency not in CONCURRENCIES:
                parser.error("Invalid length or concurrency for --focus")
            cells = [(length, concurrency)]
        profile(options.port, options.directory, options.manifest, cells, options.repeats)


if __name__ == "__main__":
    main()
