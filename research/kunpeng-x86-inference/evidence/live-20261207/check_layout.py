"""Check the actual NPU normalization and layout transformation before fused GDN."""
import itertools
import json
import torch
import torch_npu
from vllm.third_party.flash_linear_attention.ops.l2norm import l2norm_fwd

torch.manual_seed(920)
cases = 0
for tokens, heads, dtype, head_first in itertools.product(
        (1, 16, 63, 64, 65, 256), (1, 8), (torch.bfloat16, torch.float16), (True, False)):
    shape = (1, heads, tokens, 128) if head_first else (1, tokens, heads, 128)
    x = torch.randn(shape, dtype=dtype).to("npu")
    if head_first:
        x = x.transpose(1, 2)
    baseline = l2norm_fwd(x.contiguous()).contiguous().transpose(1, 2).contiguous()
    candidate = l2norm_fwd(x.transpose(1, 2).contiguous())
    assert candidate.is_contiguous() and candidate.dtype == baseline.dtype
    assert torch.equal(candidate.cpu(), baseline.cpu()), (tokens, heads, dtype, head_first)
    cases += 1
print(json.dumps({"cases": cases, "torch": torch.__version__}))
