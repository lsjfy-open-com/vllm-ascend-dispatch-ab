"""Verify input identities, worker schedule and outputs from controlled cohorts."""
import csv,json,sys
from pathlib import Path
out=csv.writer(sys.stdout)
out.writerow('host cohort identical_step_rows exact sequences'.split())
for h in sorted(Path(sys.argv[1]).iterdir()):
    arms=[list(map(json.loads,(h/n/'cohorts.jsonl').read_text().splitlines())) for n in ('original','patched')]
    assert len(arms[0])==len(arms[1])==11
    for a,b in zip(*arms):
        assert a['inputs']==b['inputs'] and a['cohort']==b['cohort']
        n=len(a['inputs'])
        assert len(a['outputs'])==len(b['outputs'])==n
        out.writerow([h.name,a['cohort'],int(a['steps']==b['steps']),sum(x==y for x,y in zip(a['outputs'],b['outputs'])),n])
