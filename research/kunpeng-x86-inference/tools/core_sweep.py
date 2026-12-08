"""Run fixed request waves on one private server with different physical CPU budgets."""
import json
import os
from pathlib import Path
import service_trial

def server_threads(root):
    todo, seen, tids = [root], set(), set()
    while todo:
        pid = todo.pop()
        if pid in seen:
            continue
        seen.add(pid)
        for path in Path(f"/proc/{pid}/task").iterdir():
            tids.add(int(path.name))
            todo.extend(map(int,(path/"children").read_text().split()))
    return tids

measure = service_trial.measure

def sweep(args, run_dir, proc, url, started, profile):
    if profile:
        raise ValueError("Run the CPU budget sweep without a profiler")
    prepare = run_dir/"prime"
    prepare.mkdir()
    measure(args, prepare, proc, url, started, False)
    cores = sorted(os.sched_getaffinity(proc.pid))
    if len(cores)!=8:
        raise ValueError(f"Expected 8 assigned physical CPUs, observed {cores}")
    from copy import copy
    far = list(range(8))  # Verified node 0 on both rental hosts. Models allocated on the original near placement.
    if set(far) & set(cores):
        raise ValueError("Near and remote CPU sets overlap")
    for batch in (args.batch,4):
        workload = copy(args)
        workload.batch = batch
        schedule = [(cores[:n],"near") for n in (8,4,2,1,1,2,4,8)]
        schedule += [(far,"far"),(cores,"near"),(far,"far"),(cores,"near")]
        for index, (cpus, placement) in enumerate(schedule):
            selected = set(cpus)
            location = run_dir / f"b{batch}-wave{index:02}-{placement}-{len(cpus)}cores"
            location.mkdir()
            for tid in server_threads(proc.pid):
                os.sched_setaffinity(tid, selected)
            measure(workload,location,proc,url,started,False)
            actual={tid:sorted(os.sched_getaffinity(tid)) for tid in server_threads(proc.pid)}
            (location/"affinity.json").write_text(json.dumps(actual))
            if any(set(mask)!=selected for mask in actual.values()):
                raise ValueError("Server affinity changed during the wave")
    # Per-wave latency excludes startup and warmup. Only the priming run has
    # a meaningful process-to-ready metric. Memory allocation policy is unchanged.
if __name__=="__main__":
    service_trial.measure=sweep
    service_trial.main()
