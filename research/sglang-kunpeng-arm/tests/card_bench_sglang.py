"""Benchmark client for a running sglang server: first-token latency and per-token interval.

Same request shape and same metrics as the vLLM line's tools/service_trial.py, so the two frameworks can be compared:
  - the prompt is given as explicit token ids (random ids in 256..4095), so the token count is exact and no tokenizer
    is involved;
  - greedy decoding, a fixed output length, the end-of-sequence token ignored;
  - first-token latency = time until the first token arrives;
  - per-token interval = (arrival of the last token - arrival of the first) / (number of tokens - 1).
Each configuration runs several rounds; every request is written to the output file, the summary reports the median
over all requests of the rounds.

Example (Kunpeng, with a card):
  python card_bench_sglang.py --url http://127.0.0.1:30000 --out results/bench-4B-base.jsonl
  python card_bench_sglang.py --url http://127.0.0.1:30000 --concurrency 4 --rounds 6 --label 27B-patched
"""
import argparse
import json
import random
import statistics
import threading
import time
from urllib.request import Request, urlopen


def prompt_for(seed, index, length):
    rng = random.Random(f"{seed}/{index}")
    return [rng.randrange(256, 4096) for _ in range(length)]


def completion(url, model, prompt, output_len, timeout):
    payload = dict(model=model, prompt=prompt, temperature=0, max_tokens=output_len,
                   ignore_eos=True, stream=True, return_token_ids=True)
    req = Request(url + "/v1/completions", data=json.dumps(payload).encode(),
                  headers={"Content-Type": "application/json"})
    started = time.monotonic_ns()
    tokens, chunk_times = [], []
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
                ids = (choice.get("logprobs") or {}).get("token_ids") or choice.get("token_ids") or []
                if isinstance(ids, int):
                    ids = [ids]
                if not ids:
                    continue
                chunk_times.append(when)
                tokens.extend(ids)
        else:
            raise ValueError("Incomplete stream (no DONE event)")
    ms = [(t - started) / 1e6 for t in chunk_times]
    if len(tokens) != output_len:
        raise ValueError(f"Expected {output_len} output ids, received {len(tokens)}")
    return dict(token_ids=tokens, finish_reason=finish_reason, ttft_ms=ms[0],
                tpot_ms=(ms[-1] - ms[0]) / (len(tokens) - 1) if len(tokens) > 1 else None, chunk_ms=ms)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--url", default="http://127.0.0.1:30000")
    ap.add_argument("--model", default=None)
    ap.add_argument("--input", type=int, default=64)
    ap.add_argument("--output", type=int, default=16)
    ap.add_argument("--concurrency", type=int, nargs="+", default=[1, 4])
    ap.add_argument("--rounds", type=int, default=6)
    ap.add_argument("--timeout", type=int, default=600)
    ap.add_argument("--label", default="")
    ap.add_argument("--out", required=True)
    args = ap.parse_args()
    with urlopen(args.url + "/v1/models", timeout=args.timeout) as resp:
        model = args.model or json.load(resp)["data"][0]["id"]
    rows = []
    with open(args.out, "a", encoding="utf-8") as f:
        # Warm-up: two requests, not recorded.
        for i in range(2):
            completion(args.url, model, prompt_for("warm", i, args.input), args.output, args.timeout)
        for conc in args.concurrency:
            for rnd in range(args.rounds):
                out = [None] * conc

                def one(k, rnd=rnd):
                    out[k] = completion(args.url, model, prompt_for(f"{conc}/{rnd}", k, args.input), args.output, args.timeout)

                threads = [threading.Thread(target=one, args=(k,)) for k in range(conc)]
                t0 = time.monotonic_ns()
                for t in threads:
                    t.start()
                for t in threads:
                    t.join()
                wall_ms = (time.monotonic_ns() - t0) / 1e6
                for r in out:
                    r.update(label=args.label, concurrency=conc, round=rnd, input_tokens=args.input,
                             output_tokens=args.output, wall_ms=wall_ms)
                    f.write(json.dumps(r) + "\n")
                    rows.append(r)
                f.flush()
                print(json.dumps(dict(tag="round", label=args.label, concurrency=conc, round=rnd,
                                      ttft_ms=[round(r["ttft_ms"], 3) for r in out], wall_ms=round(wall_ms, 1))), flush=True)
        for conc in args.concurrency:
            sel = [r for r in rows if r["concurrency"] == conc]
            summary = dict(tag="summary", label=args.label, concurrency=conc, requests=len(sel),
                           ttft_ms_median=round(statistics.median(r["ttft_ms"] for r in sel), 3),
                           ttft_ms_min=round(min(r["ttft_ms"] for r in sel), 3),
                           tpot_ms_median=round(statistics.median(r["tpot_ms"] for r in sel), 4),
                           output_tokens=[len(r["token_ids"]) for r in sel][:1])
            f.write(json.dumps(summary) + "\n")
            print(json.dumps(summary), flush=True)


if __name__ == "__main__":
    main()
