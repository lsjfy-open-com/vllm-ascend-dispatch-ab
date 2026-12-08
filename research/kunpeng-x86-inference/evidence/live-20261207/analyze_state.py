"""Check paired token sequences and aggregate fixed-order, warm request windows."""
import csv
import json
import statistics as stats
import sys
from pathlib import Path

base = Path(sys.argv[1])
writer = csv.writer(sys.stdout)
writer.writerow(["host","trial","batch","requests","mismatches_vs_own_baseline","tokens_s","ttft_ms","tpot_ms"])
for role in ("arm","x86"):
    trials = sorted((base / role / "results").glob("*"))
    reference = {}
    for trial in trials:
        for batch in (1,4):
            waves = sorted(trial.glob(f"wave*-b{batch}"))
            assert len(waves) == 2, trial
            rates, first, subsequent = [], [], []
            different = total = 0
            for wave in waves:
                metrics = json.loads((wave/"service-metrics.json").read_text())
                rows = [json.loads(line) for line in (wave/"requests.jsonl").read_text().splitlines()]
                assert len(rows) == batch * 8
                for row in rows:
                    key = wave.name, row["request_index"]
                    if trial == trials[0]:
                        reference[key] = row
                    assert row["input_ids"] == reference[key]["input_ids"]
                    different += row["token_ids"] != reference[key]["token_ids"]
                total += len(rows)
                rates.append(metrics["output_tokens"]/metrics["elapsed_s"])
                first.append(stats.median(metrics["ttft_ms"]))
                subsequent.append(stats.median(metrics["tpot_ms"]))
            writer.writerow([role,trial.name,batch,total,different,*[round(stats.mean(v),3) for v in (rates,first,subsequent)]])
