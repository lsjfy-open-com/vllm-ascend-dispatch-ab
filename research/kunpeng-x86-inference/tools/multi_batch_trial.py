"""Measure matched concurrency 1 and 4 waves on one private server."""
from copy import copy
import service_trial

measure=service_trial.measure

def measure_batches(args,run_dir,proc,url,started,profile):
    for index,batch in enumerate((1,4,4,1)):
        sub=run_dir/f"wave{index}-b{batch}"
        sub.mkdir()
        workload=copy(args)
        workload.batch=batch
        measure(workload,sub,proc,url,started,profile)

if __name__=="__main__":
    service_trial.measure=measure_batches
    service_trial.main()
