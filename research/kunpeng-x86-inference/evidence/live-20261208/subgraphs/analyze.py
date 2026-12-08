"""Join actual first-forward replay decisions to timed single-token and checked 16-token samples."""
import csv
import json
import re
import statistics
import sys
from pathlib import Path

root=Path(sys.argv[1])
out=csv.writer(sys.stdout)
out.writerow("host trial length padded mode resident_pieces cold_pieces median_ms exact_16token_vs_base ready_s capture_gib cache_kib".split())
for host in ("arm","x86"):
    def records(p):
        return list(map(json.loads,p.read_text().splitlines()))
    base={r["length"]:r["ids"] for r in records(root/host/"base/diagnostic.jsonl")}
    for trial in ("base","compile","capture","warm","cover"):
        p=root/host/trial
        if not (p/"diagnostic.jsonl").exists():
            continue
        timed=records(p/"waves.jsonl")
        checks=records(p/"diagnostic.jsonl")
        steps=records(p/"steps.jsonl")
        assert len(steps)==len(checks)*16 and len(checks)==7 and len(timed)==28
        log=(p/"service.log").read_text()
        mem=re.findall(r"Graph capturing finished in .*?took ([\d.]+) GiB",log)
        ready=json.loads((p/"ready.json").read_text())["ready_s"]
        for i,c in enumerate(checks):
            n=c["length"]; trace=steps[i*16]; vals=[r["elapsed_ms"] for r in timed if r["length"]==n]
            assert len(vals)==4 and all(s["mode"]=="FULL" for s in steps[i*16+1:i*16+16])
            out.writerow([host,trial,n,trace["padded"],trace["mode"],trace["resident"],trace["cold"],round(statistics.median(vals),3),int(base[n]==c["ids"]),round(ready,2),mem[-1] if mem else "",(p/"disk-kib.txt").read_text().split()[0]])
