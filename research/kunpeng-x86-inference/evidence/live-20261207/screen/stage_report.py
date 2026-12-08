"""Report absolute startup and CPU-audit facts for each independent process."""
import csv,json,re,sys
from pathlib import Path
out=csv.writer(sys.stdout)
out.writerow(("host","cores","allowed","trace_samples","max_processes","max_threads","ready_s","torch_compile_s","load_weights_s","container_quota"))
for host in ("arm","x86"):
    for trial in sorted((Path(sys.argv[1])/host).glob("fair-c*")):
        a=json.loads((trial/"affinity-audit.json").read_text()); samples=a["samples"]
        log=(trial/"server.log").read_text()
        def find(pat):
            values=re.findall(pat,log)
            return values[-1] if values else ""
        out.writerow((host,trial.name[6:],"/".join(map(str,a["allowed"])),len(samples),
                      max(v["processes"] for v in samples),max(v["threads"] for v in samples),
                      json.loads((trial/"wave0-b1/startup-metrics.json").read_text())["ready_s"],
                      find(r"torch.compile took ([\d.]+) s"),find(r"Loading weights took ([\d.]+) seconds"),
                      (trial/"container-quota.txt").read_text().strip().replace("\n"," | ")))
