"""Gate the incremental packed-QK patch in one private worker for paired A/B windows."""
from pathlib import Path
import sys
root=Path(sys.argv[1])/"vllm_ascend"
p=root/"ops/gdn.py"
s=p.read_text()
needle='if conv_head_num and spec_sequence_masks is None and attn_metadata.num_decodes == 0'
assert s.count(needle)==1
s=s.replace(needle,'if _screen_joint_mode[0] and conv_head_num and spec_sequence_masks is None and attn_metadata.num_decodes == 0')
s+='''

import mmap as _screen_mmap
import os as _screen_os
with open(_screen_os.environ["KP_JOINT_MODE"], "rb") as _mode_fd:
    _screen_joint_mode = _screen_mmap.mmap(_mode_fd.fileno(), 0, access=_screen_mmap.ACCESS_READ)
'''
p.write_text(s)
p=root/"worker/model_runner_v1.py"
s=p.read_text()+'''

import mmap as _joint_mmap
with open(_forward_os.environ["KP_JOINT_MODE"], "rb") as _joint_fd:
    _joint_mode = _joint_mmap.mmap(_joint_fd.fileno(), 0, access=_joint_mmap.ACCESS_READ)
_joint_previous = NPUModelRunner._model_forward
_joint_seen = [0, 0]
def _joint_profile(self, num_tokens_padded, *args, **kwargs):
    mode = _joint_mode[0]
    if num_tokens_padded == 64 and _joint_mode[1] and _joint_seen[mode] < 3:
        _joint_seen[mode] += 1
        pr = _forward_cprofile.Profile()
        try:
            return pr.runcall(_joint_previous, self, num_tokens_padded,*args,**kwargs)
        finally:
            name = f"joint-{mode}-{get_forward_context().cudagraph_runtime_mode.name}-{_joint_seen[mode]}.pstats"
            pr.dump_stats(str(_forward_Path(_forward_os.environ["BENCH_TRIAL_DIR"])/name))
    return _joint_previous(self, num_tokens_padded,*args,**kwargs)
NPUModelRunner._model_forward = _joint_profile
'''
p.write_text(s)
