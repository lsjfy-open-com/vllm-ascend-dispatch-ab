"""Report token equivalence conditional on identical per-step worker schedules."""
from pathlib import Path
import json
import sys
root = Path(sys.argv[1])
def cohorts(variant):
    rows=[json.loads(line) for line in (root/variant/'cohorts.jsonl').read_text().splitlines()]
    assert len(rows)==11 and sum(len(r['inputs']) for r in rows)==41
    return rows

control=cohorts('original')
for variant in ('generic','neon'):
    result=[]
    for a,b in zip(control,cohorts(variant)):
        assert (a['cohort'],a['inputs'])==(b['cohort'],b['inputs'])
        assert len(a['outputs'])==len(b['outputs'])==len(a['inputs'])
        result.append(dict(cohort=a['cohort'],same_steps=a['steps']==b['steps'],
                           identical=sum(x==y for x,y in zip(a['outputs'],b['outputs'])),total=len(a['inputs'])))
    print(json.dumps(dict(variant=variant,results=result)))
