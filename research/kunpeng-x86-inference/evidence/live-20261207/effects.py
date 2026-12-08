"""Symmetric A/B/B/A for the state patch; A/B/A/B for the layout patch."""
import csv
from pathlib import Path
from statistics import mean
import sys

rows=list(csv.DictReader(Path(sys.argv[1]).open()))
writer=csv.writer(sys.stdout)
writer.writerow(("host","candidate","concurrency","metric","base_mean","changed_mean","change_pct"))
for host in ("arm","x86"):
    for b in ("1","4"):
        lookup={r["trial"]: r for r in rows if r["host"]==host and r["batch"]==b}
        for label,controls,changes in [
            ("state-index",("1-original","4-original"),("2-candidate","3-candidate")),
            ("gdn-layout",("4-original","6-original"),("5-layout","7-layout"))
        ]:
            for m in ("tokens_s","ttft_ms","tpot_ms"):
                a=mean(float(lookup[n][m]) for n in controls)
                c=mean(float(lookup[n][m]) for n in changes)
                writer.writerow([host,label,b,m,round(a,3),round(c,3),round(100*(c/a-1),2)])
