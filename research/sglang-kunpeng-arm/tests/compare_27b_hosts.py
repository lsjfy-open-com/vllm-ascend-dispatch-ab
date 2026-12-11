"""Compare matched Intel and Kunpeng A/B summary JSONL files."""
import argparse
import json
from pathlib import Path


def load_summary(path):
    rows = {}
    for line in path.read_text().splitlines():
        row = json.loads(line)
        key = row["base"], row["candidate"], row["concurrency"]
        if key in rows:
            raise ValueError(f"Duplicate comparison {key} in {path}")
        rows[key] = row
    return rows


def compare(intel, kunpeng):
    def ratio(metrics):
        return kunpeng[metrics]["ttft_ms"] / intel[metrics]["ttft_ms"]

    per_prompt = [host.get("output_matches_by_prompt") for host in (intel, kunpeng)]
    output_match = all(
        host["batch_output_multisets_match"] if exact is None else exact
        for host, exact in zip((intel, kunpeng), per_prompt)
    )
    better = kunpeng["ttft_reduction_pct"] > intel["ttft_reduction_pct"]
    base_gap, candidate_gap = ratio("baseline"), ratio("experiment")
    return {
        "base": intel["base"],
        "candidate": intel["candidate"],
        "concurrency": intel["concurrency"],
        "intel_ttft_reduction_pct": intel["ttft_reduction_pct"],
        "kunpeng_ttft_reduction_pct": kunpeng["ttft_reduction_pct"],
        "kunpeng_intel_ttft_ratio_baseline": base_gap,
        "kunpeng_intel_ttft_ratio_candidate": candidate_gap,
        "intel_output_tps_baseline": intel["baseline"]["estimated_output_tps"],
        "intel_output_tps_candidate": intel["experiment"]["estimated_output_tps"],
        "kunpeng_output_tps_baseline": kunpeng["baseline"]["estimated_output_tps"],
        "kunpeng_output_tps_candidate": kunpeng["experiment"]["estimated_output_tps"],
        "within_host_outputs_match": output_match,
        "both_hosts_compared_by_prompt": all(v is not None for v in per_prompt),
        "pair_matches_performance_target": (
            better and kunpeng["ttft_reduction_pct"] > 0 and candidate_gap < base_gap
        ),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("intel", type=Path)
    parser.add_argument("kunpeng", type=Path)
    args = parser.parse_args()
    intel, kunpeng = map(load_summary, (args.intel, args.kunpeng))
    if not intel or intel.keys() != kunpeng.keys():
        raise ValueError("Both hosts must have the same nonempty A/B pairs")
    for key in intel:
        print(json.dumps(compare(intel[key], kunpeng[key])))


if __name__ == "__main__":
    main()
