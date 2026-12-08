"""Hold shape/order fixed and compare old and new random token prompts."""
from copy import copy
import json
from urllib.request import Request, urlopen
import service_trial

measure=service_trial.measure
def probe(args,root,proc,url,started,profile):
    for seed in (920,1917):
        for i,(length,batch) in enumerate(((64,1),(63,1),(65,1),(255,1),(257,1),(64,4))):
            sub=root/f"wave{i}-seed{seed}-b{batch}-input{length}"
            sub.mkdir()
            current=copy(args)
            current.input_len,current.batch,current.seed=length,batch,seed
            measure(current,sub,proc,url,started,profile)
if __name__=="__main__":
    service_trial.measure=probe
    service_trial.main()
