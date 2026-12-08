"""Summarize in-window inclusive worker timing; nested methods must not be added."""
import collections
import csv
import json
from pathlib import Path
import statistics
import sys
root=Path(sys.argv[1])
out=csv.writer(sys.stdout)
out.writerow(["host","method","calls","wall_p50_us","thread_cpu_p50_us","wall_sum_ms","thread_cpu_sum_ms"])
for host in ("arm","x86"):
    p=root/host
    m=json.loads((p/"service-metrics.json").read_text())
    rows=collections.defaultdict(list)
    for file in p.glob("worker-stages-*.jsonl"):
        for line in file.read_text().splitlines():
            for name,start,end,cpu in json.loads(line):
                if m["window_start_monotonic_ns"]<=start<=end<=m["window_end_monotonic_ns"]:
                    rows[name].append(((end-start)/1000,cpu/1000))
    if not rows:
        raise ValueError("Missing worker samples for "+host)
    for name,measured in sorted(rows.items()):
        wall,cpu=zip(*measured)
        out.writerow((host,name,len(measured),round(statistics.median(wall),2),round(statistics.median(cpu),2),
                      round(sum(wall)/1000,2),round(sum(cpu)/1000,2)))
