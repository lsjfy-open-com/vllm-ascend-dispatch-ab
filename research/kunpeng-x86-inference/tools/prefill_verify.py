"""Compare raw request IDs and time across matched prefill trials, including concurrent waves."""
import csv
import json
from pathlib import Path
import sys

runs=[Path(v) for v in sys.argv[1:]]
writer=csv.writer(sys.stdout)
writer.writerow(['trial','host','wave','batch','input_tokens','request','first_different_token','ttft_ms','tpot_ms'])
control=runs[0]/'arm'
for trial in runs:
    for host in ('arm','x86'):
        root=trial/host
        if json.loads((root/'manifest.json').read_text())['status']!='ok':
            raise ValueError(root)
        for wave in sorted(control.glob('wave*/requests.jsonl')):
            name=wave.parent.name
            ref=list(map(json.loads,wave.read_text().splitlines()))
            obs=list(map(json.loads,(root/name/'requests.jsonl').read_text().splitlines()))
            if len(ref)!=len(obs):raise ValueError(name)
            config=json.loads((root/name/'service-metrics.json').read_text())['workload']
            for a,b in zip(ref,obs):
                if a['input_ids']!=b['input_ids'] or a['request_index']!=b['request_index'] or len(a['token_ids'])!=len(b['token_ids']):
                    raise ValueError(f'Workload mismatch {root/name}')
                different=next((i for i,(x,y) in enumerate(zip(a['token_ids'],b['token_ids'])) if x!=y),None)
                writer.writerow([trial.name,host,name,config['batch'],len(b['input_ids']),b['request_index'],different,
                                 round(b['ttft_ms'],4),round(b['tpot_ms'],4)])
