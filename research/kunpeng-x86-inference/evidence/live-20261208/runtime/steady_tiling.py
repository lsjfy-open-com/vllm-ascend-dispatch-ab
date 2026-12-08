"""Sum same-thread nested events for one warmed 64-token prefill per trace."""
import csv
import json
import sys
from collections import defaultdict
from pathlib import Path
out=csv.writer(sys.stdout)
out.writerow(['host','variant','scope','calls','inclusive_thread_wall_ms'])
for root in map(Path,sys.argv[1:]):
    for p in sorted(root.glob('*/**/trace_view.json')):
        events=json.loads(p.read_text())
        launches=sorted((r for r in events if r.get('name')=='AscendCL@aclmdlRIExecuteAsync'),key=lambda r:float(r['ts']))
        assert len(launches)==48
        lo=float(launches[0]['ts']); hi=float(launches[33]['ts'])
        parents=[r for r in events if r.get('name')=='Dequeue@aclnnCausalConv1d' and lo<=float(r['ts'])<hi]
        assert len(parents)==24
        cann={r["pid"] for r in events if r.get("name")=="process_name" and r.get("args",{}).get("name")=="CANN"}
        groups=defaultdict(list)
        names={'AscendCL@aclnnContiguous','AscendCL@Slice_Tiling','AscendCL@aclrtLaunchKernelWithHostArgs'}
        for parent in parents:
            begin=float(parent['ts']);end=begin+float(parent['dur'])
            groups['Dequeue@aclnnCausalConv1d'].append(float(parent['dur']))
            for r in events:
                if r.get('name') in names and r.get('tid')==parent['tid'] and r.get('pid') in cann and begin<=float(r['ts']) and float(r['ts'])+float(r['dur'])<=end:
                    groups[r['name']].append(float(r['dur']))
        assert names <= groups.keys()
        for k,v in sorted(groups.items()):
            out.writerow([p.relative_to(root).parts[0],'layout' if 'profile-patched' in p.parts else 'original',k,len(v),round(sum(v)/1000,4)])
