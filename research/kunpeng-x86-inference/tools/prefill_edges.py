"""Validate exact-size and neighboring prefill shapes, with concurrency control."""
from copy import copy
import service_trial

measure=service_trial.measure
def probe(args,root,proc,url,started,profile):
    for i,(n,b) in enumerate(((64,1),(63,1),(65,1),(255,1),(257,1),(64,4),(64,1))):
        sub=root/f"wave{i}-b{b}-input{n}"
        sub.mkdir()
        current=copy(args)
        current.input_len,current.batch=n,b
        measure(current,sub,proc,url,started,profile)

if __name__=="__main__":
    service_trial.measure=probe
    service_trial.main()
