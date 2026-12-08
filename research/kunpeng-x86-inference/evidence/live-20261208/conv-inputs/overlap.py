"""Account for convolution dequeue time overlapping labelled hardware work during prefill."""
from decimal import Decimal
import gzip
import json
from pathlib import Path
import sys

def union(ranges):
    result = []
    for a, b in sorted(ranges):
        if result and a <= result[-1][1]:
            result[-1] = (result[-1][0], max(result[-1][1],b))
        else:
            result.append((a,b))
    return result

def duration(ranges):
    return sum(b-a for a,b in ranges)

def intersect(left, right):
    i=j=0
    result=[]
    while i<len(left) and j<len(right):
        a,b=left[i]
        c,d=right[j]
        if min(b,d)>max(a,c):
            result.append((max(a,c),min(b,d)))
        if b<=d:
            i+=1
        else:
            j+=1
    return result

for file in sorted(Path(sys.argv[1]).glob('*/profile-*.json.gz')):
    events=json.load(gzip.open(file))
    launches=sorted((r for r in events if r.get('name')=='AscendCL@aclmdlRIExecuteAsync'),key=lambda r:float(r['ts']))
    assert len(launches)==48
    # The 34th graph submission starts the first decode step in this fixed trace cohort.
    origin=Decimal(str(launches[0]['ts']))
    start=0.0
    stop=float(Decimal(str(launches[33]['ts']))-origin)
    hw=next(r['pid'] for r in events if r.get('name')=='process_name' and r['args']['name']=='Ascend Hardware')
    def ranges(predicate):
        selected=[]
        for r in events:
            if r.get('ph')!='X' or not predicate(r):
                continue
            a=float(Decimal(str(r['ts']))-origin)
            lo,hi=max(a,start), min(a+float(r['dur']),stop)
            if lo<hi:
                selected.append((lo,hi))
        return union(selected)
    types={'AI_CORE','AI_VECTOR_CORE','MIX_AIC','MIX_AIV','SDMA_SQE','PCIE_DMA_SQE'}
    device=ranges(lambda r:r['pid']==hw and r.get('args',{}).get('Task Type') in types)
    conv=ranges(lambda r:r['name']=='Dequeue@aclnnCausalConv1d')
    total=duration(conv)
    occupied=duration(intersect(conv,device))
    print(json.dumps(dict(host=file.parent.name,variant=file.name.split('.')[0],window_us=round(stop-start,2),
                          hardware_active_us=round(duration(device),2),conv_union_us=round(total,2),
                          conv_overlapping_hw_us=round(occupied,2),conv_without_labelled_hw_us=round(total-occupied,2))))
