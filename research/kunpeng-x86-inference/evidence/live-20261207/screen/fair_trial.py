"""Audit CPU entitlement before launch, during startup and during each request window."""
import json
import os
import threading
import time
from copy import copy
from pathlib import Path

import service_trial

measure=service_trial.measure

def scan(root_pid,allowed):
    stack=[root_pid]
    seen=set()
    thread_count=0
    masks=set()
    while stack:
        pid=stack.pop()
        if pid in seen: continue
        seen.add(pid)
        try: tasks=list(Path(f"/proc/{pid}/task").iterdir())
        except FileNotFoundError: continue
        for task in tasks:
            try:
                mask=tuple(sorted(os.sched_getaffinity(int(task.name))))
                masks.add(mask)
                stack.extend(map(int,(task/"children").read_text().split()))
                thread_count+=1
            except (FileNotFoundError,ProcessLookupError):
                continue
    if any(not set(mask)<=allowed for mask in masks):
        raise RuntimeError(f"observed CPU mask outside budget: {masks} vs {allowed}")
    return dict(processes=len(seen),threads=thread_count,masks=sorted(masks))

def waves(args,root,proc,url,started,profile):
    allowed=set(map(int,os.environ["KP_CPUS"].split(",")))
    assert os.sched_getaffinity(0)==allowed
    events=[]
    errors=[]
    stop=threading.Event()
    def audit():
        try:
            while not stop.is_set():
                row=scan(os.getpid(),allowed)
                events.append(dict(elapsed=round(time.monotonic()-started,3),**row))
                stop.wait(2)
        except Exception as exc:
            errors.append(str(exc))
    monitor=threading.Thread(target=audit)
    monitor.start()
    try:
        for index,batch in enumerate((1,4,4,1)):
            target=root/f"wave{index}-b{batch}"
            target.mkdir()
            local=copy(args)
            local.batch=batch
            measure(local,target,proc,url,started,False)
    finally:
        stop.set()
        monitor.join()
        (root/"affinity-audit.json").write_text(json.dumps(dict(allowed=sorted(allowed),samples=events,errors=errors)))
    assert events and not errors
if __name__=="__main__":
    service_trial.measure=waves
    service_trial.main()
