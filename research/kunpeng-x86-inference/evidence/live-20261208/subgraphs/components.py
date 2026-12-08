"""Summarize verified component experiments without pooling timing across hosts."""
import csv
import json
import statistics as st
import sys
from pathlib import Path
root=Path(sys.argv[1])
out=Path(sys.argv[2])
def lines(p):
    return list(map(json.loads,p.read_text().splitlines()))
def emit(name,header,rows):
    with (out/name).open("w",newline="") as f:
        writer=csv.writer(f)
        writer.writerow(header.split())
        writer.writerows(rows)
plans=[]; loads=[]; builds=[]; submissions=[]; policies=[]
for host in ("arm","x86"):
    data=root/host
    p=data/"plans"
    a,d=lines(p/"waves.jsonl"),lines(p/"diagnostic.jsonl")
    hits=list(map(int,(p/"hits").read_text().splitlines())) if (p/"hits").exists() else []
    for n in sorted({r["length"] for r in a}):
        times=[st.median(r["elapsed_ms"] for r in a if r["length"]==n and r["mode"]==m) for m in (0,1)]
        ids=[r["ids"] for r in d if r["length"]==n]
        assert len(ids)==2
        plans.append([host,n,*map(lambda x:round(x,3),times),hits.count(n),int(ids[0]==ids[1])])
    p=data/"om"
    for label in ("a","b"):
        for i,r in enumerate(lines(p/f"load-{label}.jsonl")):
            loads.append([host,label,i,*[r[k] for k in ("tokens","from_memory","init_ms","read_ms","load_ms","first_ms","resident_p50_ms","max_abs_error")]])
    for f in sorted((data/"builders").glob("*/timing.json")):
        r=json.loads(f.read_text())
        checks=[json.loads(q.read_text()) for q in f.parent.glob("*/verified.json")]
        assert len(checks)==2 and max(c["max_abs_error"] for c in checks)<=0.005
        builds.append([host,f.parent.name,r["total"],r["workers"],round(r["wall_s"],3)])
    ss=lines(p/"submit.jsonl")
    for m in range(3):
        vals=[r for r in ss if r["mode"]==m]
        assert len(vals)==24 and (p/"submit-final.txt").is_file()
        submissions.append([host,("pyacl","native_generic","native_tuned")[m],16,len(vals),*[round(st.median(r[k] for r in vals),2) for k in ("submit_us","wall_us")]])
    for trial in ("policy","exact"):
        p=data/trial
        d=lines(p/"diagnostic.jsonl"); w=lines(p/"waves.jsonl"); steps=lines(p/"steps.jsonl")
        assert len(steps)==16*len(d)
        for r,s in zip(d,steps[::16]):
            r["switch"]=r["mode"]
            r.update(s)
        for n in sorted({r["length"] for r in d}):
            a,b=([r for r in d if r["length"]==n and r["switch"]==m] for m in (1,2))
            assert len(a)==len(b)==(8 if n==257 else 2)
            assert len({(r["mode"],r["padded"],r["resident"]) for r in a})==1
            assert len({(r["mode"],r["padded"],r["resident"]) for r in b})==1
            assert [r["seed"] for r in a]==[r["seed"] for r in b]
            med=[round(st.median(r["elapsed_ms"] for r in w if r["mode"]==m),3) for m in (1,2)] if n==257 else ["",""]
            policies.append([host,trial,n,len(a),sum(x["ids"]==y["ids"] for x,y in zip(a,b)),a[0]["mode"],b[0]["mode"],a[0]["padded"],b[0]["padded"],a[0]["resident"],b[0]["resident"],*med])
emit("host-plans.csv","host tokens baseline_ms plan_ms diagnostic_hits exact",plans)
emit("om-load.csv","host order index tokens from_host_memory init_ms read_ms load_ms first_ms resident_p50_ms max_abs_error",loads)
emit("compile-pool.csv","host wave total_cores workers wall_s",builds)
emit("native-submit.csv","host mode submissions windows submit_us wall_us",submissions)
emit("guarded-policy.csv","host trial tokens requests exact baseline_readout guarded_readout baseline_padded guarded_padded baseline_pieces guarded_pieces baseline_ms guarded_ms",policies)
