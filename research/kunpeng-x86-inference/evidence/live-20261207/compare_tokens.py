"""Compare request outputs across waves and processes, retaining exact first divergence."""
import csv
import itertools
import json
import sys
from pathlib import Path

out = csv.writer(sys.stdout)
out.writerow(["host","batch","left","right","request","first_diff","left_token","right_token"])
for role in ("arm", "x86"):
    root = Path(sys.argv[1])/role/"results"
    for b in (1,4):
        paths = sorted(root.glob(f"*/wave*-b{b}/requests.jsonl"))
        reference = {p:[json.loads(v) for v in p.read_text().splitlines()] for p in paths}
        for a,c in itertools.combinations(paths,2):
            la,lc = reference[a], reference[c]
            assert len(la) == len(lc)
            for x,y in zip(la,lc):
                assert x["input_ids"] == y["input_ids"]
                assert len(x["token_ids"]) == len(y["token_ids"])
                for i,(j,k) in enumerate(zip(x["token_ids"], y["token_ids"])):
                    if j != k:
                        out.writerow([role,b,a.parent.relative_to(root),c.parent.relative_to(root),x["request_index"],i,j,k])
                        break
