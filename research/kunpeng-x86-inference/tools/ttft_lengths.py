"""Measure single-request TTFT at controlled input lengths on the same server."""
from copy import copy
import service_trial

measure=service_trial.measure

def measure_lengths(args,run_dir,proc,url,started,profile):
    for i,length in enumerate((64,1,16,256,256,16,1,64)):
        sub=run_dir/f"wave{i}-input{length}"
        sub.mkdir()
        workload=copy(args)
        workload.input_len=length
        measure(workload,sub,proc,url,started,profile)

if __name__=="__main__":
    service_trial.measure=measure_lengths
    service_trial.main()
