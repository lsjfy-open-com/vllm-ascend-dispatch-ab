"""Separate profiled prefill samples from timing windows; include native calls by original name."""
import csv
import pstats
import sys
from pathlib import Path
rows=[]
for path in sorted(Path(sys.argv[1]).glob("*/results/*/*.pstats")):
    host=path.parents[2].name
    stats=pstats.Stats(str(path))
    for (file,line,fn),(cc,n,self_s,total_s,_) in sorted(stats.stats.items(),key=lambda item:-item[1][2])[:12]:
        rows.append([host,path.parent.name,path.name,stats.total_calls,round(1000*stats.total_tt,3),file,line,fn,n,round(self_s*1000,3),round(total_s*1000,3)])
out=csv.writer(sys.stdout);out.writerow("host trial sample calls profile_total_ms file line function function_calls self_ms inclusive_ms".split());out.writerows(rows)
