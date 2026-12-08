import os
from copy import copy
from pathlib import Path
import service_trial

measure=service_trial.measure
def waves(args,root,proc,url,started,profile):
    def mode(value,diagnose):
        with Path(os.environ["KP_JOINT_MODE"]).open("r+b",buffering=0) as f:
            f.write(bytes([value,diagnose]))
    for batch in (1,4):
        w=copy(args)
        w.batch=batch
        for i,m in enumerate((0,1,1,0,1,0)):
            mode(m,0)
            target=root/f"b{batch}-w{i}-m{m}"
            target.mkdir()
            measure(w,target,proc,url,started,False)
    for m in (0,1):
        mode(m,1)
        w=copy(args)
        w.rounds,w.batch=3,1
        target=root/f"diagnostic-{m}"
        target.mkdir()
        measure(w,target,proc,url,started,False)
if __name__=="__main__":
    service_trial.measure=waves
    service_trial.main()
