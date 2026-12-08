"""Near-NPU physical CPU pairs, repeated in reverse order in the same server."""
import json
import os
from copy import copy
from pathlib import Path
from core_sweep import server_threads
import service_trial

measure = service_trial.measure

def sweep(args, root, proc, url, started, profile):
    prime = root / "prime"
    prime.mkdir()
    measure(args, prime, proc, url, started, False)
    cores = sorted(os.sched_getaffinity(proc.pid))
    counts = (2,4,8,12) if len(cores)==12 else (1,2,4,6)
    assert counts[-1] == len(cores)
    for batch in (1,4):
        workload = copy(args)
        workload.batch = batch
        for index,n in enumerate((*counts,*reversed(counts))):
            selected = set(cores[:n])
            for tid in server_threads(proc.pid):
                os.sched_setaffinity(tid, selected)
            target = root / f"b{batch}-w{index}-c{n}"
            target.mkdir()
            measure(workload,target,proc,url,started,False)
            masks={tid:sorted(os.sched_getaffinity(tid)) for tid in server_threads(proc.pid)}
            assert all(set(mask)==selected for mask in masks.values())
            (target/"affinity.json").write_text(json.dumps(masks))

if __name__=="__main__":
    service_trial.measure=sweep
    service_trial.main()
