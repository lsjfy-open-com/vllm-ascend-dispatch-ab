"""Compare guarded and fallback modes within the same independently started worker."""
import csv
import json
import statistics as st
import sys
from pathlib import Path
first,more=map(Path,sys.argv[1:])
out=csv.writer(sys.stdout)
out.writerow('host restart metric length base_ms guarded_ms exact sequences'.split())
for host in ('arm','xeon'):
    folders=[first/host,*sorted((more/host).glob('*'))]
    for iteration,p in enumerate(folders,1):
        for filename,key in [('waves','single-output'),('diagnostic','sixteen-output-traced'),('batch4','batch4')]:
            data=list(map(json.loads,(p/(filename+'.jsonl')).read_text().splitlines()))
            for length in sorted({r['length'] for r in data}):
                arms=[[r for r in data if r['length']==length and r['mode']==mode] for mode in (1,2)]
                assert len(arms[0])==len(arms[1])
                exact=n=0
                for a,b in zip(*arms):
                    assert a.get('seed')==b.get('seed')
                    x,y=a['ids'],b['ids']
                    if key!='batch4': x,y=[x],[y]
                    exact+=sum(i==j for i,j in zip(x,y));n+=len(x)
                field='ms' if key=='batch4' else 'elapsed_ms'
                out.writerow([host,iteration,key,length,*[round(st.median(r[field] for r in group),3) for group in arms],exact,n])
