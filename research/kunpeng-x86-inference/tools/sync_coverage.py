"""Partition gaps between worker sync events by union of same-thread trace ranges."""
import argparse
import bisect
import csv
import json
from pathlib import Path
import statistics
import sys

def coverage(events, tokens, requests):
    spans = [e for e in events if e.get("ph") == "X"]
    sync = sorted((e for e in spans if e.get("name") == "Event::synchronize"), key=lambda e:float(e["ts"]))
    if len(sync) != tokens*requests or len({(e["pid"],e["tid"]) for e in sync}) != 1:
        raise ValueError("Trace does not match the expected request boundaries or worker thread")
    worker = sync[0]
    ranges = sorted((float(e["ts"]), float(e["ts"])+float(e["dur"])) for e in spans
                    if (e["pid"],e["tid"]) == (worker["pid"],worker["tid"]) and e.get("cat") in ("cpu_op","enqueue"))
    union = []
    for a,b in ranges:
        if union and a<=union[-1][1]:
            union[-1][1]=max(union[-1][1],b)
        else:
            union.append([a,b])
    ends=[b for a,b in union]
    for i,(a,b) in enumerate(zip(sync,sync[1:]),1):
        if i%tokens == 0:
            continue
        start=float(a["ts"])+float(a["dur"])
        stop=float(b["ts"])
        inside=0.0
        k=bisect.bisect_right(ends,start)
        while k<len(union) and union[k][0]<stop:
            inside+=min(union[k][1],stop)-max(start,union[k][0])
            k+=1
        yield (i,stop-start,inside,stop-start-inside)

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("trial",type=Path)
    parser.add_argument("--tokens",type=int,default=16)
    parser.add_argument("--requests",type=int,default=8)
    args=parser.parse_args()
    writer=csv.writer(sys.stdout)
    writer.writerow(["host","interval","wall_us","covered_by_worker_cpu_op_or_enqueue_us","unlabelled_us"])
    for role in ("arm","x86"):
        files=list((args.trial/role).rglob("rank0_*/ASCEND_PROFILER_OUTPUT/trace_view.json"))
        if len(files)!=1:
            raise ValueError(f"{role}: expected one rank 0 trace")
        rows=list(coverage(json.loads(files[0].read_bytes()),args.tokens,args.requests))
        writer.writerows((role,i,round(w,3),round(c,3),round(u,3)) for i,w,c,u in rows)
        print(role,[round(statistics.median(v),2) for v in list(zip(*rows))[1:]],file=sys.stderr)
