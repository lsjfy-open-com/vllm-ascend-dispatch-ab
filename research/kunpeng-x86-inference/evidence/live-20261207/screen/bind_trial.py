import json
import os
from pathlib import Path
import multi_batch_trial
import service_trial
from core_sweep import server_threads

def measured(args,root,proc,url,started,profile):
    multi_batch_trial.measure_batches(args,root,proc,url,started,False)
    records=[]
    for tid in sorted(server_threads(proc.pid)):
        task=Path(f"/proc/{tid}")
        try:
            records.append([tid,(task/"comm").read_text().strip(),sorted(os.sched_getaffinity(tid))])
        except (FileNotFoundError,ProcessLookupError):
            continue
    (root/"affinity.json").write_text(json.dumps(records))
if __name__=="__main__":
    service_trial.measure=measured
    service_trial.main()
