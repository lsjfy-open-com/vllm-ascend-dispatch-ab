"""Read cProfile samples from the two rank-0 workers, normalize per forward."""
import csv
from pathlib import Path
import pstats
import sys

out=csv.writer(sys.stdout)
out.writerow(['host','mode','samples','file','line','function','calls_per_forward','self_ms_per_forward','inclusive_ms_per_forward'])
for host in ('arm','x86'):
    files=sorted((Path(sys.argv[1])/host).glob('prefill64-*.pstats'))
    if len(files)!=3 or len({p.stem.split('-')[1] for p in files})!=1:
        raise ValueError(f'Unexpected forward samples for {host}: {files}')
    stats=pstats.Stats(*(str(p) for p in files))
    for (path,line,name),(primitive,total,self_s,inclusive_s,_) in sorted(stats.stats.items(),key=lambda x:-x[1][2]):
        out.writerow((host,files[0].stem.split('-')[1],len(files),path,line,name,round(total/len(files),2),
                      round(1000*self_s/len(files),4),round(1000*inclusive_s/len(files),4)))
