"""Estimate a paired A/B effect from independent run blocks, standard library only."""
import argparse
import csv
import json
import math
import random
import statistics
from pathlib import Path


def read_pairs(path, workload, metric):
    by_block = {}
    units = set()
    with path.open(encoding="utf-8-sig", newline="") as stream:
        rows = csv.DictReader(stream)
        required = {"workload", "metric", "unit", "block", "variant", "value"}
        if not required.issubset(rows.fieldnames or ()):
            raise ValueError(f"expected columns {', '.join(sorted(required))}")
        for line, row in enumerate(rows, start=2):
            if row["workload"] != workload or row["metric"] != metric:
                continue
            block, variant = row["block"], row["variant"]
            if not block or variant not in {"A", "B"}:
                raise ValueError(f"invalid block or variant on line {line}")
            value = float(row["value"])
            if not math.isfinite(value):
                raise ValueError(f"value must be finite on line {line}")
            variants = by_block.setdefault(block, {})
            if variant in variants:
                raise ValueError(f"duplicate {block}/{variant}; aggregate rank/step data first")
            variants[variant] = value
            units.add(row["unit"])
    if len(by_block) < 2 or len(units) != 1 or "" in units:
        raise ValueError("need at least two matching blocks and one explicit unit")
    pairs = []
    for block, values in by_block.items():
        if set(values) != {"A", "B"}:
            raise ValueError(f"incomplete block {block}")
        pairs.append((values["A"], values["B"]))
    return pairs, units.pop()


def quantile(values, q):
    items = sorted(values)
    k = (len(items) - 1) * q
    lo = math.floor(k)
    return items[lo] + (items[math.ceil(k)] - items[lo]) * (k - lo)


def estimate(pairs, repeats, seed):
    changes = [b - a for a, b in pairs]
    logs = [math.log(b) - math.log(a) for a, b in pairs] if all(
        a > 0 and b > 0 for a, b in pairs
    ) else None
    rng = random.Random(seed)
    deltas = []
    ratios = []
    for _ in range(repeats):
        indices = rng.choices(range(len(pairs)), k=len(pairs))
        deltas.append(statistics.fmean(changes[i] for i in indices))
        if logs is not None:
            ratios.append(math.exp(statistics.fmean(logs[i] for i in indices)))
    info = {
        "mean_B_minus_A": statistics.fmean(changes),
        "mean_B_minus_A_CI95": [quantile(deltas, 0.025), quantile(deltas, 0.975)],
    }
    if logs is not None:
        info["geometric_mean_B_over_A"] = math.exp(statistics.fmean(logs))
        info["geometric_mean_B_over_A_CI95"] = [quantile(ratios, 0.025), quantile(ratios, 0.975)]
    return info


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("csv", type=Path)
    parser.add_argument("--workload", required=True)
    parser.add_argument("--metric", required=True)
    parser.add_argument("--bootstrap", type=int, default=10000)
    parser.add_argument("--seed", type=int, default=920)
    args = parser.parse_args()
    if args.bootstrap < 2:
        parser.error("--bootstrap must be at least 2")
    try:
        pairs, unit = read_pairs(args.csv, args.workload, args.metric)
        results = estimate(pairs, args.bootstrap, args.seed)
    except (OSError, ValueError) as error:
        parser.error(str(error))
    print(json.dumps({
        "workload": args.workload, "metric": args.metric, "unit": unit,
        "blocks": len(pairs), "bootstrap": args.bootstrap, "seed": args.seed,
        **results,
    }, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
