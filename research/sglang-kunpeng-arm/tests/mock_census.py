"""Step 1 of the stand-in card: does the kernel package import, and how many of its operators have a processor version.

Run (Kunpeng, no card):   python mock_census.py
"""
import json
import sys
import time

sys.path.insert(0, "/data/kp1207/sglang/tests")
import mock_card  # noqa: E402

t = time.perf_counter()
info = mock_card.install(verbose=True)
print(json.dumps(dict(tag="census", seconds=round(time.perf_counter() - t, 2), **info)))

# The two operators of a quantized linear layer, on the processor, with the shapes of Qwen3.5-4B.
import torch  # noqa: E402

torch.manual_seed(0)
rows, hidden, out_dim = 4, 2560, 9216
x = torch.randn(rows, hidden).to(torch.bfloat16)
weight = torch.randint(-64, 64, (hidden, out_dim)).to(torch.int8)  # stored as [input, output]
weight_scale = (torch.rand(out_dim) * 1e-3 + 1e-4).to(torch.float32)
out = {}
tn = sys.modules["torch_npu"]
try:
    q, scale = tn.npu_dynamic_quant(x)
    ref = (x.float() @ weight.float()) * weight_scale.float()
    got = tn.npu_quant_matmul(q, weight, weight_scale, pertoken_scale=scale.flatten(), output_dtype=torch.bfloat16)
    rel = ((got.float() - ref).abs().mean() / ref.abs().mean()).item()
    out = dict(tag="quant", dynamic_quant=[list(q.shape), str(q.dtype)], scale=[list(scale.shape), str(scale.dtype)],
               matmul=[list(got.shape)], mean_rel_error_vs_dequantized_reference=round(rel, 6))
except Exception as error:  # noqa: BLE001
    out = dict(tag="quant", error=repr(error)[:500])
print(json.dumps(out))
print(json.dumps(dict(tag="calls", **mock_card.summary())))
