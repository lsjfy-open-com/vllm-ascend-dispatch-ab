"""Independent-process medians, paired directions and token-level gates."""
import csv
import json
import math
import statistics as stats
import sys
from pathlib import Path

root=Path(sys.argv[1])
out=Path(sys.argv[2])
rows=[]
reference={}
tokens={}
for host in ("arm","x86"):
    for mark in sorted((root/host/"results").glob("*/completed")):
        d=mark.parent
        name,rep=d.name.split("-"); rep=int(rep)
        m=json.loads((d/"service-metrics.json").read_text())
        req=[json.loads(s) for s in (d/"requests.jsonl").read_text().splitlines()]
        assert len(req)==8 and all(len(r["token_ids"])==16 for r in req)
        pattern=[(r["input_ids"],r["token_ids"]) for r in req]
        reference.setdefault(host, pattern)
        tokens[(host,name,rep)]=pattern
        assert all(x[0]==y[0] for x,y in zip(pattern,reference[host]))
        q={}
        for when in ("before","after"):
            q[when]=dict(line.split() for line in (d/("quota-"+when)).read_text().splitlines())
        ttft=sorted(m["ttft_ms"])
        audit=json.loads((d/"loaded.json").read_text())
        rows.append(dict(host=host,variant=name,rep=rep,ttft_ms=stats.median(ttft),ttft_p90_nearest_ms=ttft[math.ceil(len(ttft)*.9)-1],
            tpot_ms=stats.median(m["tpot_ms"]),cpu_ms_token=1000*m["cpu_s"]/m["output_tokens"],
            tok_s=m["output_tokens"]/m["elapsed_s"],ready_s=m["ready_s"],
            throttles=int(q["after"].get("nr_throttled","0"))-int(q["before"].get("nr_throttled","0")),
            cpus="/".join(map(str,audit[0]["allowed"]))))
assert rows
for r in rows:
    a=tokens[r["host"],r["variant"],r["rep"]]
    b=tokens[r["host"],"system",1]
    r["exact_vs_stock"]=sum(x==y for x,y in zip(a,b))
def save(name,rs):
    with (out/name).open("w",newline="") as f:
        w=csv.DictWriter(f,fieldnames=list(rs[0]));w.writeheader();w.writerows(rs)
save("processes.csv",rows)
variants={}
for r in rows:
    variants.setdefault((r["host"],r["variant"]),[]).append(r)
metrics=("ttft_ms","tpot_ms","cpu_ms_token","tok_s","ready_s")
summary=[dict(host=h,variant=v,n=len(rr),**{m:round(stats.median(r[m] for r in rr),3) for m in metrics},
              exact=sum(r["exact_vs_stock"] for r in rr),requests=len(rr)*8)
         for (h,v),rr in variants.items()]
save("medians.csv",summary)
paired=[]
for host,a,b in (("arm","base","pgo"),("arm","pgo","tuned"),("arm","base","tuned"),("x86","base","pgo")):
    left=variants.get((host,a),[])
    right={r["rep"]:r for r in variants.get((host,b),[])}
    for m in metrics[:3]:
        pairs=[(l[m],right[l["rep"]][m]) for l in left if l["rep"] in right]
        if pairs:
            ls,rs=zip(*pairs)
            paired.append(dict(host=host,reference=a,changed=b,metric=m,n=len(pairs),
                    median_improvement_pct=round(100*(1-stats.median(rs)/stats.median(ls)),3),
                    paired_median_improvement_pct=round(stats.median(100*(1-y/x) for x,y in pairs),3),
                    faster_pairs=sum(y<x for x,y in pairs)))
if paired:save("pairs.csv",paired)
