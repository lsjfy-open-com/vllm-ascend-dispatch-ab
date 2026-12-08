"""Time two independent ATC specializations, constrained before process startup."""
import concurrent.futures
import json
import os
from pathlib import Path
import subprocess
import sys
import time

root=Path.cwd()
host=sys.argv[1]
start,total,soc=(144,8,"Ascend910B2") if host=="arm" else (0,4,"Ascend910B2C")
lock="/data/kp1207/lock_cpu_budget"
def build(item):
    n,first,count,out=item
    out.mkdir(parents=True)
    (out/"cache").mkdir()
    env={**os.environ,"ASCEND_CACHE_PATH":str(out/"cache")}
    cmd=[lock,str(first),str(count),"atc","--framework=5",f"--model={root}/silu.onnx",f"--input_shape=x:{n},128",f"--soc_version={soc}","--output=compiled"]
    t=time.monotonic()
    with (out/"build.log").open("w") as f:
        subprocess.run(cmd,cwd=out,env=env,stdout=f,stderr=subprocess.STDOUT,check=True)
    return time.monotonic()-t
for sequence,workers in enumerate((1,2,2,1)):
    out=root/"builders"/f"wave{sequence}-workers{workers}"
    jobs=[(n,start+(i%workers)*(total//workers),total//workers,out/str(n)) for i,n in enumerate((96,128))]
    t=time.monotonic()
    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
        times=list(pool.map(build,jobs))
    wall=time.monotonic()-t
    (out/"timing.json").write_text(json.dumps(dict(host=host,total=total,workers=workers,wall_s=wall,compile_s=times)))
    # Validation uses its own process and is outside the two-build wall clock.
    for n,_,_,folder in jobs:
        with (folder/"verified.json").open("w") as f:
            subprocess.run([lock,str(start),str(total),str(root/"om/om_probe"),str(folder/"compiled.om"),str(n)],stdout=f,check=True)
