"""Validate startup masks and pair individual cold processes using identical requests."""
import csv
import json
import re
import statistics as s
import sys
from pathlib import Path

def metrics(root,n,b):
    root=root/f"fair-c{n}"
    initial=(root/"initial-status.txt").read_text()
    allowed=set(json.loads((root/"affinity-audit.json").read_text())["allowed"])
    audit=json.loads((root/"affinity-audit.json").read_text())
    assert len(allowed)==n and audit["samples"] and not audit["errors"]
    observed={cpu for sample in audit["samples"] for mask in sample["masks"] for cpu in mask}
    assert observed==allowed and all(set(mask)<=allowed for sample in audit["samples"] for mask in sample["masks"])
    topology=[tuple(map(int,line.split(","))) for line in (root/"topology.csv").read_text().splitlines() if line and not line.startswith("#")]
    selected=[r for r in topology if r[0] in allowed]
    assert len({(r[1],r[2]) for r in selected})==n and len({r[3] for r in selected})==1
    mask_hex=re.search(r"^Cpus_allowed:\s*(.+)$",initial,re.M)[1].replace(",","")
    assert int(mask_hex,16)==sum(1<<c for c in allowed)
    waves=sorted(root.glob(f"wave*-b{b}"))
    assert len(waves)==2
    mets=[json.loads((w/"service-metrics.json").read_text()) for w in waves]
    records=[json.loads(line) for w in waves for line in (w/"requests.jsonl").read_text().splitlines()]
    ready=json.loads((root/"wave0-b1/startup-metrics.json").read_text())["ready_s"]
    return (ready,s.mean(m["output_tokens"]/m["elapsed_s"] for m in mets),
            s.mean(s.median(m["ttft_ms"]) for m in mets), records,len(audit["samples"]),s.mean(m["cpu_s"]/m["elapsed_s"] for m in mets))

writer=csv.writer(sys.stdout)
writer.writerow(["kp_cores","xeon_cores","concurrency","kp_ready_s","xeon_ready_s","kp_tokens_s","xeon_tokens_s","kp_vs_x86_pct","kp_ttft_ms","xeon_ttft_ms","exact_cross_host","requests","kp_mask_samples","xeon_mask_samples","kp_avg_service_cores","xeon_avg_service_cores"])
root=Path(sys.argv[1])
for nk,nx in [(2,1),(4,2),(8,4),(12,6)]:
    if "--available" in sys.argv and not all((root/h/f"fair-c{n}"/"affinity-audit.json").exists() for h,n in (("arm",nk),("x86",nx))):
        continue
    for b in (1,4):
        ar,at,af,a,an,ac=metrics(root/"arm",nk,b)
        xr,xt,xf,x,xn,xc=metrics(root/"x86",nx,b)
        assert len(a)==len(x) and all(l["input_ids"]==r["input_ids"] for l,r in zip(a,x))
        writer.writerow([nk,nx,b,round(ar,2),round(xr,2),round(at,3),round(xt,3),round(100*at/xt,2),round(af,2),round(xf,2),sum(l["token_ids"]==r["token_ids"] for l,r in zip(a,x)),len(a),an,xn,round(ac,3),round(xc,3)])
