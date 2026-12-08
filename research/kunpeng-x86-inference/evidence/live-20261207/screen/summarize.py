"""Summarize steady request windows. Compare token IDs by input within each workload."""
import csv
import json
import re
import statistics as st
import sys
from collections import defaultdict
from pathlib import Path

rows=defaultdict(list)
for host in ("arm","x86"):
    root=Path(sys.argv[1])/host
    for group in ("cores","positions","bind-native","bind-manual","http-packed","http-layout","bind-fix","scale","joint"):
        refs={}
        for f in sorted((root/group).glob("*/service-metrics.json")):
            wave=f.parent.name
            if wave=="prime" or wave.startswith("diagnostic"): continue
            met=json.loads(f.read_text())
            b=met["workload"]["batch"]
            variant=wave.split("-")[-1] if group in ("cores","positions","scale","joint") else group
            raw=[json.loads(x) for x in f.with_name("requests.jsonl").read_text().splitlines()]
            ref=refs.setdefault(b, {tuple(r["input_ids"]):r["token_ids"] for r in raw})
            diff=sum(r["token_ids"]!=ref[tuple(r["input_ids"])] for r in raw)
            rows[host,group,variant,b].append((
                met["output_tokens"]/met["elapsed_s"],st.median(met["ttft_ms"]),
                st.median(met["tpot_ms"]),met["cpu_s"]*1000/met["output_tokens"],diff,len(raw)))
writer=csv.writer(sys.stdout)
writer.writerow(("host","experiment","variant","concurrency","windows","tokens_s","ttft_ms","tpot_ms","cpu_s_per_k","token_diff_vs_first_group_window","requests"))
for k,vals in sorted(rows.items()):
    cols=list(zip(*vals))
    writer.writerow([*k,len(vals),*[round(st.mean(c),3) for c in cols[:4]],sum(cols[4]),sum(cols[5])])
