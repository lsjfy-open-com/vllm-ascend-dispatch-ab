"""Cost of producing the existing GDN host-index tuple on the owner or a local helper."""
import json
import os
import time
from concurrent.futures import ThreadPoolExecutor
from statistics import median
import sys

def descriptor(lengths):
    return tuple(value for row,n in enumerate(lengths) for k in range((n+63)//64) for value in (row,k))

def main():
    first=int(sys.argv[1])
    os.sched_setaffinity(0,{first})
    with ThreadPoolExecutor(max_workers=1,initializer=lambda:os.sched_setaffinity(0,{first+1})) as helper:
        other=helper.submit(lambda:sorted(os.sched_getaffinity(0))).result()
        assert other==[first+1]
        for lengths in ((64,), (257,), (63,64,65,257)):
            expected=descriptor(lengths)
            samples={k:[] for k in ('direct','post','roundtrip')}
            for rep in range(8):
                for async_ in ((False, True) if rep%2==0 else (True, False)):
                    for _ in range(128):
                        begin=time.perf_counter_ns()
                        if async_:
                            future=helper.submit(descriptor,lengths)
                            posted=time.perf_counter_ns()
                            result=future.result()
                        else:
                            result=descriptor(lengths)
                        end=time.perf_counter_ns()
                        assert result==expected
                        if rep:
                            samples['roundtrip' if async_ else 'direct'].append(end-begin)
                            if async_: samples['post'].append(posted-begin)
            print(json.dumps(dict(lengths=lengths,owner=first,helper=other[0],
                  median_us={k:median(v)/1000 for k,v in samples.items()})),flush=True)
if __name__=='__main__':
    main()
