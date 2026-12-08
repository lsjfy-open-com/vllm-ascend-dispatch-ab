"""Pair complete restart blocks by host, round, concurrency, and wave."""
import csv
import json
import statistics as st
import sys
from pathlib import Path
root = Path(sys.argv[1])
out = csv.writer(sys.stdout)
out.writerow("host pair batch base_ttft_ms patch_ttft_ms base_tpot_ms patch_tpot_ms base_tok_s patch_tok_s exact requests".split())
for host in sorted(root.iterdir()):
    for rep in (1,2,3):
        dirs = [host/f"{rep}-{name}" for name in ("original","patched")]
        if not all((d/"complete").exists() for d in dirs):
            continue
        for b in (1,4):
            values,seqs=[],[]
            for d in dirs:
                req=[]; rates=[]
                for wave in sorted(d.glob(f"wave*-b{b}")):
                    m=json.loads((wave/"service-metrics.json").read_text())
                    rates.append(m["output_tokens"]/m["elapsed_s"])
                    req.extend(map(json.loads,(wave/"requests.jsonl").read_text().splitlines()))
                assert len(rates)==2 and len(req)==8*b
                values.append([st.median(r[k] for r in req) for k in ("ttft_ms","tpot_ms")]+[st.mean(rates)])
                seqs.append(req)
            assert all(x['input_ids']==y['input_ids'] for x,y in zip(*seqs))
            exact=sum(x['token_ids']==y['token_ids'] for x,y in zip(*seqs))
            out.writerow([host.name,rep,b,*[round(a,3) for pair in zip(*values) for a in pair],exact,len(seqs[0])])
