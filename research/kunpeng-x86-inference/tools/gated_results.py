"""Summarize completed paired HTTP trials for the guarded AOT candidate."""
import csv
import hashlib
import json
from pathlib import Path
import re
import statistics
import sys

experiments = [("live04_cold","original"),("live06_warm","original"),("live10_gated_seed","candidate"),
               ("live11_gated_warm","candidate"),("live12_control","original"),("live13_gated_repeat","candidate")]
def generate(root):
    reference=None
    for trial,variant in experiments:
        for host in ("arm","x86"):
            directory=root/trial/host
            m=json.loads((directory/"manifest.json").read_text())
            if m["status"]!="ok" or m["profile"]!="none":
                raise ValueError(directory)
            data=json.loads((directory/"service-metrics.json").read_text())
            inputs=data["workload_digest"]
            raw=[json.loads(line)["token_ids"] for line in (directory/"requests.jsonl").read_text().splitlines()]
            digest=hashlib.sha256(json.dumps(raw,separators=(",",":")).encode()).hexdigest()
            if digest!=data["correctness_digest"] or (reference and reference!=(inputs,digest)):
                raise ValueError(f"Output or workload differs at {directory}")
            reference=inputs,digest
            log=(directory/"server.log").read_text()
            compile_s=re.search(r'torch.compile took ([\d.]+) s in total',log)
            first=json.loads((directory/"startup-metrics.json").read_text())['warmup_ttft_ms']
            yield dict(trial=trial,host=host,variant=variant,cache=m["cache"],http_ready_s=round(data["ready_s"],3),
                       compile_s=float(compile_s[1]) if compile_s else "",first_ttft_ms=round(first[0],2),
                       steady_ttft_ms=round(statistics.median(data["ttft_ms"]),2),
                       steady_tpot_ms=round(statistics.median(data["tpot_ms"]),2),
                       tokens_s=round(data["output_tokens"]/data["elapsed_s"],2),
                       backend_miss=log.count("npugraph_ex cache miss"),output_sha=digest)
if __name__=="__main__":
    rows=list(generate(Path(sys.argv[1])))
    writer=csv.DictWriter(sys.stdout,fieldnames=rows[0])
    writer.writeheader()
    writer.writerows(rows)
