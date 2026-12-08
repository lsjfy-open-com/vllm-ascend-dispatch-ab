"""Check per-request output equality and emit steady metrics for repeated waves."""
import csv
import hashlib
import json
from pathlib import Path
import statistics
import sys

def read_waves(paths):
    outputs={}
    for trial in paths:
        for role in ("arm","x86"):
            root=trial/role
            if json.loads((root/"manifest.json").read_text())["status"]!="ok":
                raise ValueError("Failed trial: "+str(root))
            for p in sorted(root.glob("*wave*/service-metrics.json")):
                met=json.loads(p.read_text())
                raw=[json.loads(row) for row in (p.parent/"requests.jsonl").read_text().splitlines()]
                ids=[x["token_ids"] for x in raw]
                digest=hashlib.sha256(json.dumps(ids,separators=(",",":")).encode()).hexdigest()
                if digest!=met["correctness_digest"]:
                    raise ValueError("Token mismatch: "+str(p))
                reference=outputs.setdefault(met["workload_digest"],ids)
                different=sum(a!=b for a,b in zip(ids,reference))
                yield dict(mismatched_requests=different,trial=trial.name,host=role,wave=p.parent.name,batch=met["workload"]["batch"],
                           tokens=met["output_tokens"],tokens_s=round(met["output_tokens"]/met["elapsed_s"],2),
                           tpot_ms=round(statistics.median(met["tpot_ms"]),3),
                           ttft_ms=round(statistics.median(met["ttft_ms"]),2),
                           cpu_s_per_1000=round(1000*met["cpu_s"]/met["output_tokens"],2) if met["cpu_s"] is not None else "",
                           digest=digest)
if __name__=="__main__":
    rows=list(read_waves(map(Path,sys.argv[1:])))
    writer=csv.DictWriter(sys.stdout,fieldnames=rows[0])
    writer.writeheader()
    writer.writerows(rows)
