"""Same checked CPython extension ABI and inputs for each host-native build."""
import json,os,random,statistics,sys,time
from array import array
from pathlib import Path
sys.path.insert(0,sys.argv[1])
import kp_decode
rng=random.Random(920)
result=[]
for n in (1,4,32):
    width=256
    counts=array('i',[rng.randrange(width) for _ in range(n)])
    table=array('i',range(n*width))
    pos,query,ids=array('q',[0]*n),array('q',[0]*n),array('i',[0]*n)
    modes=[-1,0] if os.uname().machine=='aarch64' else [-1]
    for mode in modes:
        args=(counts,table,pos,query,ids,n,mode)
        # Use the 2-D buffer representation consumed by the original extension.
        args=(counts,memoryview(table).cast('B').cast('i',shape=(n,width)),pos,query,ids,n,mode)
        assert kp_decode.pack(*args)
        assert list(pos)==list(counts) and list(query)==[0]*n and list(ids)==[i*width+c for i,c in enumerate(counts)]
        raw=[]
        for _ in range(13):
            start=time.perf_counter_ns()
            for _ in range(12000): kp_decode.pack(*args)
            raw.append((time.perf_counter_ns()-start)/12000)
        result.append(dict(rows=n,mode=mode,median_ns=statistics.median(raw),raw_ns=raw))
Path(sys.argv[2]).write_text(json.dumps(result))
