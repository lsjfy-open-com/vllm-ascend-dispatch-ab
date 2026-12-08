"""Join each serial request's first worker forward to its loopback client clock."""
import argparse
import csv
import json
from pathlib import Path
import statistics

def records(path):
    return [json.loads(line) for line in path.read_text().splitlines()]

def analyze(trials):
    references={}
    for trial in trials:
        for host in ('arm','x86'):
            root=trial/host
            if json.loads((root/'manifest.json').read_text())['status']!='ok':
                raise ValueError(f'Unsuccessful {root}')
            forward=sorted((s,e,c) for f in root.glob('worker-stages-*.jsonl') for group in records(f)
                           for name,s,e,c in group if name=='_model_forward')
            for wave in sorted(root.glob('wave*-input*')):
                reqs=records(wave/'requests.jsonl')
                summary=json.loads((wave/'service-metrics.json').read_text())
                if len(reqs)!=summary['request_count'] or summary['workload']['batch']!=1:
                    raise ValueError(wave)
                for req in reqs:
                    prompt=tuple(req['input_ids'])
                    tokens=req['token_ids']
                    matches=references.setdefault(prompt,tokens)==tokens
                    begin=req['request_begin_monotonic_ns']
                    first=begin+req['ttft_ms']*1e6
                    rows=[x for x in forward if begin<=x[0]<=x[1]<=first]
                    row=dict(trial=trial.name,host=host,wave=wave.name,request=req['request_index'],
                             input_tokens=len(prompt),output_tokens=len(tokens),matches_reference=matches,
                             ttft_ms=req['ttft_ms'],tpot_ms=req['tpot_ms'],before_forward_ms=None,
                             forward_wall_ms=None,forward_cpu_ms=None,after_forward_ms=None)
                    if forward:
                        if not rows:
                            raise ValueError(f'No completed forward in first token window {wave} {begin}')
                        s,e,c=rows[0]
                        row.update(before_forward_ms=(s-begin)/1e6,forward_wall_ms=(e-s)/1e6,
                                   forward_cpu_ms=c/1e6,after_forward_ms=(first-e)/1e6)
                    yield row
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('inputs',nargs='+',type=Path)
    p.add_argument('--output',required=True,type=Path)
    args=p.parse_args()
    rows=list(analyze(args.inputs))
    with args.output.open('w') as f:
        writer=csv.DictWriter(f,fieldnames=rows[0])
        writer.writeheader();writer.writerows(rows)
    for key in sorted({(r['trial'],r['host'],r['input_tokens']) for r in rows}):
        group=[r for r in rows if (r['trial'],r['host'],r['input_tokens'])==key]
        print(*key,'n',len(group),'mismatch',sum(not r['matches_reference'] for r in group),
              {k:round(statistics.median(r[k] for r in group),2) for k in
               ('ttft_ms','tpot_ms','before_forward_ms','forward_wall_ms','forward_cpu_ms','after_forward_ms') if group[0][k] is not None})
