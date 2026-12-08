"""Group paired torch_npu queue records whose enqueue starts in the 33-segment prefill window."""
import csv,json,statistics,sys
from pathlib import Path
from collections import defaultdict
out=csv.writer(sys.stdout);out.writerow(['host','task','pairs','enqueue_p50_us','end_enqueue_to_start_dequeue_p50_us','dequeue_p50_us'])
for p in sorted(Path(sys.argv[1]).glob('*/trace/**/trace_view.json')):
    events=json.loads(p.read_text())
    calls=sorted([r for r in events if r.get('name')=='AscendCL@aclmdlRIExecuteAsync'],key=lambda r:float(r['ts']))
    ends={r['args']['connection_id']:float(r['ts'])+float(r['dur']) for r in events if r.get('name')=='MODEL_WAIT_COMPLETE'}
    assert len(calls)==48
    start=float(calls[0]['ts']); end=ends[calls[32]['args']['connection_id']]
    popped={r['args']['correlation_id']:r for r in events if r.get('cat')=='dequeue'}
    grouped=defaultdict(list)
    for r in events:
        if r.get('cat')!='enqueue' or not start<=float(r['ts'])<=end:continue
        d=popped[r['args']['correlation_id']]
        grouped[d['name']].append((float(r['dur']),float(d['ts'])-float(r['ts'])-float(r['dur']),float(d['dur'])))
    for name,group in sorted(grouped.items(),key=lambda x:-len(x[1])):
        out.writerow([p.relative_to(sys.argv[1]).parts[0],name,len(group),*[round(statistics.median(v),3) for v in zip(*group)]])
