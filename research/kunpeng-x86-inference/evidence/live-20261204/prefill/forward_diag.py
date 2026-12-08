
import cProfile as _forward_cprofile
import functools as _forward_functools
import os as _forward_os
from pathlib import Path as _forward_Path

_forward_original = NPUModelRunner._model_forward
_forward_seen = 0
@_forward_functools.wraps(_forward_original)
def _inspect_prefill(self, num_tokens_padded, *args, **kwargs):
    global _forward_seen
    root = _forward_Path(_forward_os.environ["BENCH_TRIAL_DIR"])
    if num_tokens_padded != 64 or _forward_seen >= 3 or not (root/"profile-forward").is_file():
        return _forward_original(self, num_tokens_padded, *args, **kwargs)
    _forward_seen += 1
    mode = get_forward_context().cudagraph_runtime_mode.name
    pr = _forward_cprofile.Profile()
    try:
        return pr.runcall(_forward_original, self, num_tokens_padded, *args, **kwargs)
    finally:
        pr.dump_stats(str(root/f"prefill64-{mode}-{_forward_seen}.pstats"))
NPUModelRunner._model_forward = _inspect_prefill
