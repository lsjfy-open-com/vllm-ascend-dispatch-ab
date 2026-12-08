"""Summarize matched waves, comparing tokens to both independent controls."""
import json
import statistics
import sys
from pathlib import Path

def read_wave(path):
    return [json.loads(line) for line in (path/"requests.jsonl").read_text().splitlines()]

def mismatches(rows, control):
    assert len(rows) == len(control)
    assert all(a["input_ids"] == b["input_ids"] for a, b in zip(rows, control))
    return sum(a["token_ids"] != b["token_ids"] for a, b in zip(rows, control))

root = Path(sys.argv[1])
first, last = sys.argv[2:4] if len(sys.argv) == 4 else ("1-original", "4-original")
low, high = int(first.split("-")[0]), int(last.split("-")[0])
trials = [p for p in sorted(root.glob("[0-9]*-*")) if low <= int(p.name.split("-")[0]) <= high]
assert len(trials) == high - low + 1
for batch in (1, 4):
    for trial in trials:
        metrics, rows, left, right = [], [], [], []
        for wave in sorted(trial.glob(f"wave*-b{batch}")):
            metrics.append(json.loads((wave/"service-metrics.json").read_text()))
            rows.extend(read_wave(wave))
            left.extend(read_wave(root/first/wave.name))
            right.extend(read_wave(root/last/wave.name))
        assert len(metrics) == 2 and len(rows) == 8*batch
        print(json.dumps(dict(batch=batch, trial=trial.name, requests=len(rows),
            ttft_ms=statistics.median(r["ttft_ms"] for r in rows),
            tpot_ms=statistics.median(r["tpot_ms"] for r in rows),
            tokens_s=sum(m["output_tokens"] for m in metrics)/sum(m["elapsed_s"] for m in metrics),
            mismatches_first=mismatches(rows,left), mismatches_last=mismatches(rows,right))))
