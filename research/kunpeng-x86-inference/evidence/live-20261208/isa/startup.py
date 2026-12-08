"""Extract the engine's own compile/capture intervals and backend cache messages."""
import csv
import re
import sys
from pathlib import Path

out = csv.writer(sys.stdout)
out.writerow(["host", "trial", "compile_s", "capture_s", "backend_cache_misses",
              "triton_cache_skips", "aot_load_failures"])
for marker in sorted(Path(sys.argv[1]).glob("*/results/*/completed")):
    trial = marker.parent
    log = (trial / "server.log").read_text(errors="replace")
    def last(pattern):
        matches = re.findall(pattern, log)
        return matches[-1] if matches else ""
    out.writerow([trial.parents[1].name, trial.name,
                  last(r"torch\.compile took ([\d.]+) s in total"),
                  last(r"Graph capturing finished in ([\d.]+) secs"),
                  log.count("npugraph_ex cache miss for key"),
                  log.count("Skipping npugraph_ex cache for graph containing Triton"),
                  log.count("Compiling model again due to a load failure")])
