"""Classify each prefill submission interval by its observed worker-thread ops."""
import csv
import json
import sys
from pathlib import Path

out = csv.writer(sys.stdout)
out.writerow(['host','boundary','kind','submit_interval_us','cpu_op_union_us','contiguous','clone','synchronizes'])
for path in sorted(Path(sys.argv[1]).glob(sys.argv[2] if len(sys.argv)>2 else '*/trace/**/trace_view.json')):
    events=json.loads(path.read_text())
    calls=sorted((e for e in events if e.get('name')=='AscendCL@aclmdlRIExecuteAsync'),key=lambda e:float(e['ts']))
    assert len(calls)==48
    for i,(left,right) in enumerate(zip(calls[:32],calls[1:33])):
        lo,hi=float(left['ts']),float(right['ts'])
        ops=[e for e in events if e.get('tid')==left['tid'] and e.get('ph')=='X' and lo<=float(e['ts'])<hi]
        cpu=[e for e in ops if e.get('cat')=='cpu_op']
        names=[e['name'] for e in cpu]
        kind='GDN' if any('causal_conv1d' in n for n in names) else 'other'
        stop=lo
        covered=0
        for a,b in sorted((float(e['ts']),min(hi,float(e['ts'])+float(e['dur']))) for e in cpu):
            covered+=max(0,b-max(a,stop))
            stop=max(stop,b)
        out.writerow([path.relative_to(sys.argv[1]).parts[0],i+1,kind,round(hi-lo,3),round(covered,3),names.count('aten::contiguous'),names.count('aten::clone'),sum(e['name'].startswith('AscendCL@aclrtSynchronize') for e in ops)])
