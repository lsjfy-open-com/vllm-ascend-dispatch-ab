import csv,json,sys,statistics as st
from pathlib import Path
from collections import Counter
root=Path(sys.argv[1])
w=csv.writer(sys.stdout)
w.writerow(['host','decode_step','connection','host_api_us','submit_to_device_marker_us','prev_wait_end_to_host_submit_us','submit_to_first_compute_us'])
for p in sorted(root.glob('*/trace/**/trace_view.json')):
    a=json.loads(p.read_text())
    def by_id(name):
        return {r['args']['connection_id']:r for r in a if r.get('name')==name}
    launches=by_id('AscendCL@aclmdlRIExecuteAsync')
    starts=by_id('MODEL_EXECUTE')
    waits=by_id('MODEL_WAIT_COMPLETE')
    model,count=Counter(r['args']['Model Id'] for r in starts.values()).most_common(1)[0]
    assert count==15
    kernels=sorted(float(r["ts"]) for r in a if r.get("args",{}).get("Model Id")==model and r["args"].get("Task Type") in ("AI_VECTOR_CORE","AI_CORE","MIX_AIV","MIX_AIC"))
    prev=None
    for i,(k,r) in enumerate(sorted(((k,r) for k,r in starts.items() if r['args']['Model Id']==model),key=lambda kv:float(kv[1]['ts']))):
        h=launches[k]; t=float(h['ts'])
        first=next(v for v in kernels if v>=float(r["ts"]))
        assert first <= float(waits[k]["ts"])+float(waits[k]["dur"])
        w.writerow([p.relative_to(root).parts[0],i+1,k,h['dur'],round(float(r['ts'])-t,2),'' if prev is None else round(t-prev,2),round(first-t,2)])
        prev=float(waits[k]['ts'])+float(waits[k]['dur'])
