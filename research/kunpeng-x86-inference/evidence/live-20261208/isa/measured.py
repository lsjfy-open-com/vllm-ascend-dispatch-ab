"""Keep the HTTP client on the stock interpreter. Audit the serving process tree after timing."""
import json
import os
from pathlib import Path
import service_trial as trial

measure = trial.measure

def audit(args, folder, proc, url, started, profile):
    measure(args, folder, proc, url, started, profile)
    procs, _ = trial.cpu_snapshot(proc.pid)
    seen = []
    prefix = Path(os.environ["TEST_PY"]).resolve().parent.parent
    for pid, _ in sorted(procs):
        root = Path(f"/proc/{pid}")
        exe = (root/"exe").resolve()
        maps = sorted({line.split()[-1] for line in (root/"maps").read_text().splitlines()
                       if "/" in line and "libpython3.12.so" in line})
        seen.append(dict(pid=pid, exe=str(exe), libs=maps, allowed=sorted(os.sched_getaffinity(pid))))
    (folder/"loaded.json").write_text(json.dumps(seen))
    assert len(seen) >= 2 and all(str(prefix)+"/" in row["exe"] and row["libs"] and
        all(lib.startswith(str(prefix)+"/") for lib in row["libs"]) for row in seen if "python" in row["exe"])
    if os.environ.get("ISA_PROFILE") == "1":
        (folder/"profile-forward").touch()
        for i in range(3):
            trial.completion(url, args.model_name, trial.prompt_for(args.seed,i,64),16,args.timeout)
        assert len(list(folder.glob("*.pstats"))) == 3

trial.measure = audit
if __name__=="__main__":
    trial.main()
