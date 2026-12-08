"""Compare fixed cohorts and their per-step row membership across source variants."""
import csv
import json
import sys
from pathlib import Path

prefix=sys.argv[2] if len(sys.argv)>2 else "fixed"
out=csv.writer(sys.stdout)
out.writerow(["host","candidate","cohort","requests","steps_base","steps_changed","identical_steps","token_mismatches"])
for role in ("arm","x86"):
    root=Path(sys.argv[1])/role
    def read(v):
        return [json.loads(row) for row in (root/f"{prefix}-{v}"/"cohorts.jsonl").read_text().splitlines()]
    base=read("original")
    assert len(base)==11
    for v in ("layout","packed"):
        candidate=read(v)
        assert len(base)==len(candidate)
        for x,y in zip(base,candidate):
            assert x["inputs"]==y["inputs"] and x["cohort"]==y["cohort"]
            assert len(x["outputs"])==len(y["outputs"])
            if prefix=="frozen":
                import hashlib
                import struct
                ids={hashlib.sha256(struct.pack("<"+"i"*len(p),*p)).hexdigest() for p in x["inputs"]}
                for record in (x,y):
                    assert {r[0] for step in record["steps"] for r in step}==ids, (role,v,x["cohort"])
            out.writerow([role,v,x["cohort"],len(x["outputs"]),len(x["steps"]),len(y["steps"]),
                          int(x["steps"]==y["steps"]),sum(a!=b for a,b in zip(x["outputs"],y["outputs"]))])
