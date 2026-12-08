"""Compare individual request IDs between resource/implementation controlled trials."""
import csv,json,sys
from pathlib import Path

root=Path(sys.argv[1])
writer=csv.writer(sys.stdout)
writer.writerow(("host","left","right","wave","total","mismatch"))
for host in ("arm","x86"):
    folder=root/host
    pairs=[("http-layout","http-packed")]
    if host=="arm":
        pairs.extend([("bind-manual","bind-native"),("bind-manual","bind-fix")])
    for left,right in pairs:
        for wave in sorted((folder/left).glob("wave*")):
            def read(trial):
                p=folder/trial/wave.name/"requests.jsonl"
                return list(map(json.loads,p.read_text().splitlines()))
            a,b=read(left),read(right)
            assert len(a)==len(b) and all(x["input_ids"]==y["input_ids"] for x,y in zip(a,b))
            writer.writerow([host,left,right,wave.name,len(a),sum(x["token_ids"]!=y["token_ids"] for x,y in zip(a,b))])
