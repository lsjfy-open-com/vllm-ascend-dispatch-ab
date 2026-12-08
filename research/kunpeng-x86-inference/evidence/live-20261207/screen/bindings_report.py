"""Keep actual mask counts grouped by OS thread name; pair with binder logs."""
import collections,csv,json,sys
from pathlib import Path
out=csv.writer(sys.stdout)
out.writerow(("run","name","allowed","threads"))
for p in sorted((Path(sys.argv[1])/"arm").glob("bind-*/affinity.json")):
    hist=collections.Counter((name,tuple(cpus)) for tid,name,cpus in json.loads(p.read_text()))
    for (name,cpus),count in sorted(hist.items()):
        out.writerow((p.parent.name,name,"/".join(map(str,cpus)),count))
