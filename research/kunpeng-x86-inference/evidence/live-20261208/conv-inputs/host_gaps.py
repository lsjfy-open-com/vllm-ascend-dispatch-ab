"""Exclusive CPU operator intervals on the submit thread during hardware-trace gaps."""
from collections import defaultdict
from decimal import Decimal
import gzip
import json
import sys
from pathlib import Path

for f in sorted(Path(sys.argv[1]).glob('*/profile-*.json.gz')):
    events=json.load(gzip.open(f))
    processes={e['args']['name']:e['pid'] for e in events if e.get('name')=='process_name'}
    submits=sorted(Decimal(str(e['ts'])) for e in events if e.get('name')=='AscendCL@aclmdlRIExecuteAsync')
    assert len(submits)==48
    lo,hi=submits[0],submits[33]
    edges=defaultdict(list)
    edges[0]; edges[int((hi-lo)*1000)]
    types={'AI_CORE','AI_VECTOR_CORE','MIX_AIC','MIX_AIV','SDMA_SQE','PCIE_DMA_SQE'}
    for i,e in enumerate(events):
        if e.get('ph')!='X':
            continue
        is_cpu=e.get('cat')=='cpu_op' and e['tid']==e['pid']==processes['Python']
        is_device=e['pid']==processes['Ascend Hardware'] and e.get('args',{}).get('Task Type') in types
        if not (is_cpu or is_device):
            continue
        t=Decimal(str(e['ts']))
        a,b=max(lo,t),min(hi,t+Decimal(str(e['dur'])))
        if b<=a:
            continue
        for boundary,sign in ((a,1),(b,-1)):
            edges[int((boundary-lo)*1000)].append((i,sign,is_device,t))
    active={}
    device_count=0
    previous=0
    totals=defaultdict(int)
    for current in sorted(edges):
        if not device_count and current>previous:
            # Pick the most recently entered CPU operator; for equal starts prefer the shortest span.
            name=events[max(active,key=active.get)]['name'] if active else '(no CPU operator recorded)'
            totals[name]+=current-previous
        for i,sign,is_device,t in edges[current]:
            if is_device:
                device_count+=sign
            elif sign>0:
                active[i]=(t,-float(events[i]['dur']),i)
            else:
                active.pop(i,None)
        previous=current
    assert not active and not device_count
    print(json.dumps(dict(host=f.parent.name,variant=f.name.split('.')[0],
        gap_ms=sum(totals.values())/1e6,
        by_op_ms={k:round(v/1e6,4) for k,v in sorted(totals.items(),key=lambda pair:-pair[1])})))
