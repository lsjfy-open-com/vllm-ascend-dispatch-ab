"""Attribute three independent, post-measurement prefill calls per process."""
import csv
import pstats
import sys
from pathlib import Path

writer = csv.writer(sys.stdout)
writer.writerow(("host","trial","profile","function","calls","self_ms","inclusive_ms"))
for file in sorted(Path(sys.argv[1]).glob("*/results/*/prefill64-*.pstats")):
    for (source, _, fn), (cc, nc, own, total, _) in pstats.Stats(str(file)).stats.items():
        state_fn = source.endswith("/state_index.py") and fn in {
            "_validate_state_and_indices", "gather_ssm_states", "scatter_ssm_states_"
        }
        layout_fn = fn in {"fla_gdn_prefill", "l2norm_fwd", "<method 'contiguous' of 'torch._C.TensorBase' objects>"}
        if state_fn or layout_fn:
            writer.writerow([file.parents[2].name, file.parent.name, file.stem, fn,
                             nc, round(own*1000,4), round(total*1000,4)])
