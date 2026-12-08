"""Align the single profiled HTTP request to same-machine trace epoch timestamps."""
from datetime import datetime
import csv,json,sys
from pathlib import Path
out=csv.writer(sys.stdout)
out.writerow('host profiled_ttft_ms before_graphs_ms graphs_ms after_graphs_ms clock_anchor_drift_ms'.split())
for p in sorted(Path(sys.argv[1]).glob('*/profile/service-metrics.json')):
    m=json.loads(p.read_text())
    requests=list(map(json.loads,(p.parent/'requests.jsonl').read_text().splitlines()))
    assert len(requests)==1
    req=requests[0]
    def offset(which):
        return datetime.fromisoformat(m[f'window_{which}_utc']).timestamp()*1e6 - m[f'window_{which}_monotonic_ns']/1000
    begin=req['request_begin_monotonic_ns']/1000+offset('start')
    events=json.loads(next(p.parents[1].glob('trace/**/trace_view.json')).read_text())
    calls=sorted([r for r in events if r.get('name')=='AscendCL@aclmdlRIExecuteAsync'],key=lambda r:float(r['ts']))
    assert len(calls)==48
    ends={r['args']['connection_id']:float(r['ts'])+float(r['dur']) for r in events if r.get('name')=='MODEL_WAIT_COMPLETE'}
    start=float(calls[0]['ts']); end=ends[calls[32]['args']['connection_id']]
    ttft=req['ttft_ms']
    vals=[ttft,(start-begin)/1000,(end-start)/1000,ttft-(end-begin)/1000,(offset('end')-offset('start'))/1000]
    out.writerow([p.parents[1].name,*[round(t,3) for t in vals]])
