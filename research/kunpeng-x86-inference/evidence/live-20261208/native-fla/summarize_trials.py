"""Verify native results against vendor hashes and summarize each independent process."""
import json
import statistics
import sys
from pathlib import Path

root = Path(sys.argv[1])
files = sorted(root.glob("*.json"), key=lambda p: int(p.name.split("-")[0]))
reference = json.loads(files[0].read_bytes())
assert files[0].stem.endswith("-vendor")
for path in files:
    trial = json.loads(path.read_bytes())
    assert len(trial["cpus"]) == 8 and len(trial["cohorts"]) == len(reference["cohorts"])
    for ref, run in zip(reference["cohorts"],trial["cohorts"]):
        assert (ref["tokens"],ref["batch"],ref["hashes"]) == (run["tokens"],run["batch"],run["hashes"])
        print(json.dumps(dict(trial=path.stem,tokens=run["tokens"],batch=run["batch"],
            submit_us=statistics.median(r[0] for r in run["ns"])/1000,
            wall_us=statistics.median(r[1] for r in run["ns"])/1000)))
