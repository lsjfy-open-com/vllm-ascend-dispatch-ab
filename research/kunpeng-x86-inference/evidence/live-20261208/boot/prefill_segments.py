"""Join host and device records by connection ID in the single-request trace."""
import csv
import json
import sys
from collections import Counter
from pathlib import Path

root = Path(sys.argv[1])
out = csv.writer(sys.stdout)
out.writerow(["host", "segment", "model_id", "connection_id", "submit_us", "device_start_us", "device_end_us", "next_submit_minus_end_us"])
for path in sorted(root.glob("*/trace/**/trace_view.json")):
    events = json.loads(path.read_text())
    def records(name):
        return {r["args"]["connection_id"]: r for r in events if r.get("name") == name}
    calls = records("AscendCL@aclmdlRIExecuteAsync")
    starts = records("MODEL_EXECUTE")
    ends = records("MODEL_WAIT_COMPLETE")
    freq = Counter(r["args"]["Model Id"] for r in starts.values())
    keys = sorted((k for k,r in starts.items() if freq[r["args"]["Model Id"]] == 1), key=lambda k: float(calls[k]["ts"]))
    assert len(keys) == 33 and sorted(freq.values()) == [1]*33+[15]
    t0 = float(calls[keys[0]]["ts"])
    for i,k in enumerate(keys):
        end = float(ends[k]["ts"]) + float(ends[k]["dur"])
        gap = round(float(calls[keys[i+1]]["ts"])-end, 3) if i+1<len(keys) else ""
        out.writerow([path.relative_to(root).parts[0], i+1, starts[k]["args"]["Model Id"],k,round(float(calls[k]["ts"])-t0,3),round(float(starts[k]["ts"])-t0,3),round(end-t0,3),gap])
