"""Instrument a private A/B worker, compiled with one additional 272-token slot."""
from pathlib import Path
import sys
p=Path(sys.argv[1])
s=p.read_text()
old="            if force_eager:\n                return (CUDAGraphMode.NONE, BatchDescriptor(num_tokens_padded))"
new="""            # Experimental TP1/DP1, single-card policy; preserve old dispatch up to 256.
            policy = _policy_switch[0]
            if policy and 256 < num_tokens <= 272:
                first_prompt = (policy == 2 and num_tokens == 257 and num_reqs == 1
                                and not uniform_decode and not has_lora and not use_cascade_attn
                                and self.input_batch.num_computed_tokens_cpu[0] == 0
                                and self.input_batch.num_prompt_tokens[0] == 257)
                if not first_prompt:
                    return (CUDAGraphMode.NONE, BatchDescriptor(num_tokens_padded))
"""+old
assert s.count(old)==1
p.write_text(s.replace(old,new)+'''
import mmap as _policy_mmap
with open(_sg_root/"switch","rb") as _policy_fd:
    _policy_switch=_policy_mmap.mmap(_policy_fd.fileno(),0,access=_policy_mmap.ACCESS_READ)
''')
