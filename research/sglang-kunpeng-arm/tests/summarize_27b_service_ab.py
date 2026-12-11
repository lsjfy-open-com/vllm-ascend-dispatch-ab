"""Summarize completed SGLang service rounds and compare selected adjacent pairs."""
import argparse
import json
import statistics
from collections import Counter
from pathlib import Path


def load(path):
    line, = path.read_text().splitlines()
    marker, payload = line.split(" ", 1)
    if marker != "HOSTCARD":
        raise ValueError(f"Unexpected record in {path}")
    return json.loads(payload)


def summarize(record):
    requests = record["per_request"]
    concurrency = record["requests_at_once"]
    expected_requests = record["measured_batches"] * concurrency
    if len(requests) != expected_requests or any(
            r["first_token_ms"] is None or len(r["output_ids"]) != r["completion_tokens"]
            for r in requests):
        raise ValueError("Missing streamed timing or output tokens")
    batch_ms = sum(
        max(r["total_ms"] for r in requests[i:i + concurrency])
        for i in range(0, len(requests), concurrency)
    )
    return {
        "requests": len(requests),
        "ttft_ms": statistics.median(r["first_token_ms"] for r in requests),
        "estimated_output_tps": sum(r["completion_tokens"] for r in requests) * 1000 / batch_ms,
        "mean_gap_ms_median": statistics.median(
            (r["total_ms"] - r["first_token_ms"]) / (r["completion_tokens"] - 1)
            for r in requests if r["completion_tokens"] > 1
        ),
    }


def batch_output_signature(record):
    # Concurrent request threads can reorder the prompt-number assignment.
    requests = record["per_request"]
    concurrency = record["requests_at_once"]
    return [
        Counter(tuple(r["output_ids"]) for r in requests[i:i + concurrency])
        for i in range(0, len(requests), concurrency)
    ]


def match_by_prompt(a, b):
    if any("prompt" not in r for record in (a, b) for r in record["per_request"]):
        return None
    left, right = [
        {r["prompt"]: r["output_ids"] for r in record["per_request"]}
        for record in (a, b)
    ]
    if len(left) != len(a["per_request"]) or len(right) != len(b["per_request"]):
        raise ValueError("Prompt keys must be unique within each round")
    return left == right


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("pairs", nargs="+", help="Baseline/candidate directories as A:B")
    args = parser.parse_args()
    for pair in args.pairs:
        base, candidate = pair.split(":", 1)
        for c in (1, 4):
            a, b = [load(args.root / run / f"c{c}.jsonl") for run in (base, candidate)]
            old, new = summarize(a), summarize(b)
            print(json.dumps({
                "base": base, "candidate": candidate, "concurrency": c,
                "baseline": old, "experiment": new,
                "ttft_reduction_pct": (1 - new["ttft_ms"] / old["ttft_ms"]) * 100,
                "batch_output_multisets_match": batch_output_signature(a) == batch_output_signature(b),
                "output_matches_by_prompt": match_by_prompt(a, b),
            }))


if __name__ == "__main__":
    main()
