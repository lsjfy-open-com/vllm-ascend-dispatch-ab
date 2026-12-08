"""Separate nested conversion from conversion anywhere in a single-request trace."""
from collections import Counter, defaultdict
import json
import sys
from pathlib import Path

events=json.loads(Path(sys.argv[1]).read_text())
cann={e["pid"] for e in events if e.get("name")=="process_name" and e.get("args",{}).get("name")=="CANN"}
parents=[e for e in events if e.get("name")=="Dequeue@aclnnCausalConv1d"]
assert cann and parents
scopes=defaultdict(list)
for parent in parents:
    scopes["conv_dequeue"].append(float(parent["dur"]))
for e in events:
    if e.get("pid") not in cann or e.get("name") not in ("AscendCL@aclnnContiguous","AscendCL@Slice_Tiling","AscendCL@aclrtLaunchKernelWithHostArgs"):
        continue
    t=float(e["ts"])
    dur=float(e["dur"])
    scopes["all/"+e["name"]].append(dur)
    if any(p["tid"]==e["tid"] and float(p["ts"])<=t and t+dur<=float(p["ts"])+float(p["dur"]) for p in parents):
        scopes["nested/"+e["name"]].append(dur)
print(json.dumps({k:dict(count=len(v),inclusive_us=sum(v)) for k,v in sorted(scopes.items())}))
