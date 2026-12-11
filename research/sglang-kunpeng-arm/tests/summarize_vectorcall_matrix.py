"""Summarize the paired run directory made by vectorcall_matrix.py."""

import argparse
from collections import defaultdict
import json
from pathlib import Path
from statistics import median, quantiles

from vectorcall_matrix import BATCHES, CONCURRENCIES, LENGTHS, OUTPUT_TOKENS


ROUNDS = ("1-pgo", "2-pgo_vectorcall", "3-pgo_vectorcall", "4-pgo")
PAIRS = ((0, 1), (3, 2))


def read_round(path):
    cases = defaultdict(list)
    for line in path.read_text().splitlines():
        row = json.loads(line)
        if not row["warmup"]:
            cases[row["length"], row["concurrency"]].append(row)
    expected = {(n, c) for n in LENGTHS for c in CONCURRENCIES}
    if cases.keys() != expected:
        raise ValueError(f"Missing matrix cells in {path}: {expected - cases.keys()}")
    for (length, concurrency), rows in cases.items():
        if len(rows) != BATCHES or len({r["index"] for r in rows}) != BATCHES:
            raise ValueError(f"Invalid number of waves in {path}: {length}, {concurrency}")
        for row in rows:
            if len(row["requests"]) != concurrency or row["wall_ms"] <= 0:
                raise ValueError(f"Incomplete wave in {path}: {row['index']}")
    return cases


def request_rows(waves):
    return [request for wave in waves for request in wave["requests"]]


def percentile95(items):
    return quantiles(items, n=20, method="inclusive")[18] if len(items) > 1 else items[0]


def latency(requests):
    ttft = [r["ttft_ms"] for r in requests]
    e2e = [r["e2e_ms"] for r in requests]
    return dict(requests=len(requests), ttft_ms=median(ttft), ttft_p95_ms=percentile95(ttft),
                e2e_ms=median(e2e), e2e_p95_ms=percentile95(e2e))


def summarize(waves):
    requests = request_rows(waves)
    ids = {r["id"] for r in requests}
    if len(ids) != len(requests) or any(len(r["output_ids"]) != OUTPUT_TOKENS for r in requests):
        raise ValueError("Every measured request must have a unique ID and complete output")
    by_kind = defaultdict(list)
    for r in requests:
        by_kind[r["kind"]].append(r)
    tokens = sum(r["prompt_tokens"] for r in requests)
    cached = sum(r.get("cached_tokens") or 0 for r in requests)
    wall = [r["wall_ms"] for r in waves]
    return dict(**latency(requests), wave_mean_ms=sum(wall) / len(wall),
                wave_median_ms=median(wall), wave_p95_ms=percentile95(wall),
                output_tps=OUTPUT_TOKENS * len(requests) * 1000 / sum(wall),
                prompt_tokens=tokens, cached_tokens=cached,
                by_kind={name: latency(items) for name, items in sorted(by_kind.items())})


def compare_outputs(lhs, rhs):
    a, b = ({r["id"]: r["output_ids"] for r in request_rows(rows)} for rows in (lhs, rhs))
    if a.keys() != b.keys():
        raise ValueError("Correctness comparison received different prompt IDs")
    differing = []
    for key in a:
        if a[key] != b[key]:
            first = next(i for i, (x, y) in enumerate(zip(a[key], b[key])) if x != y)
            differing.append(dict(id=key, first_output_index=first, left=a[key][first], right=b[key][first]))
    return dict(compared=len(a), exact=len(a) - len(differing), differences=differing)


def change(base, candidate, key):
    return dict(saved_ms=base[key] - candidate[key], saved_pct=100 * (1 - candidate[key] / base[key]))


def build_summary(root):
    host_runs = {
        host: [read_round(root / host / name / "matrix.jsonl") for name in ROUNDS]
        for host in ("intel", "kunpeng")
    }
    results = []
    for length in LENGTHS:
        for concurrency in CONCURRENCIES:
            cell = length, concurrency
            result = {"length": length, "concurrency": concurrency, "hosts": {}, "cross_host": []}
            for host, runs in host_runs.items():
                waves = [r[cell] for r in runs]
                metric = [summarize(w) for w in waves]
                result["hosts"][host] = dict(
                    pairs=[
                        dict(baseline=metric[i], patch=metric[j], ttft=change(metric[i], metric[j], "ttft_ms"),
                             e2e=change(metric[i], metric[j], "e2e_ms"),
                             wave=change(metric[i], metric[j], "wave_mean_ms"),
                             output_tps_pct=100 * (metric[j]["output_tps"] / metric[i]["output_tps"] - 1),
                             output=compare_outputs(waves[i], waves[j]))
                        for i, j in PAIRS
                    ],
                    baseline_repeat=compare_outputs(waves[0], waves[3]),
                    patch_repeat=compare_outputs(waves[1], waves[2]),
                )
            for index, (i, j) in enumerate(PAIRS):
                hp = result["hosts"]
                intel, arm = (hp[host]["pairs"][index] for host in ("intel", "kunpeng"))
                result["cross_host"].append(dict(
                    ttft_ratio=[arm[k]["ttft_ms"] / intel[k]["ttft_ms"] for k in ("baseline", "patch")],
                    wave_ratio=[arm[k]["wave_mean_ms"] / intel[k]["wave_mean_ms"] for k in ("baseline", "patch")],
                    outputs_base=compare_outputs(host_runs["intel"][i][cell], host_runs["kunpeng"][i][cell]),
                    outputs_patch=compare_outputs(host_runs["intel"][j][cell], host_runs["kunpeng"][j][cell]),
                ))
            results.append(result)
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    options = parser.parse_args()
    print(json.dumps(build_summary(options.root), indent=2))


if __name__ == "__main__":
    main()
