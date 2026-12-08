"""Change mode only between fully drained request waves."""
import os
from copy import copy
from pathlib import Path
import service_trial
import json
from core_sweep import server_threads

measure=service_trial.measure
def waves(args, root, proc, url, started, profile):
    mode_path=Path(os.environ["KP_POSITION_MODE"])
    for batch in map(int,os.getenv("KP_BATCHES","1,4").split(",")):
        local=copy(args)
        local.batch=batch
        for i,mode in enumerate((0,1,2,2,1,0)):
            target=root/f"b{batch}-w{i}-m{mode}"
            target.mkdir()
            with mode_path.open("r+b",buffering=0) as stream:
                stream.write(bytes([mode]))
            measure(local,target,proc,url,started,False)
            if i==1:
                (target/"threads.json").write_text(json.dumps({
                    tid:Path(f"/proc/{tid}/stat").read_text() for tid in server_threads(proc.pid)
                    if Path(f"/proc/{tid}/stat").exists()}))

if __name__=="__main__":
    service_trial.measure=waves
    service_trial.main()
