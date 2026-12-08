import csv
import pstats
import sys
from pathlib import Path

out=csv.writer(sys.stdout)
out.writerow(("host","trial","sample","fn","calls","self_ms","inclusive_ms"))
for host in ("arm","x86"):
    for exp in ("http-layout","http-packed","joint"):
        for path in sorted((Path(sys.argv[1])/host/exp).glob("*.pstats")):
            for (_,_,name),(_,calls,own,total,_) in pstats.Stats(str(path)).stats.items():
                if name in {"fla_gdn_prefill","l2norm_fwd","<method 'contiguous' of 'torch._C.TensorBase' objects>"}:
                    out.writerow((host,exp,path.stem,name,calls,round(own*1000,3),round(total*1000,3)))
