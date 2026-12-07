import json
import os
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
import torch
import torch_npu
import vllm_ascend.ops.layernorm as mod

def check():
    # Verify which implementation executed, as well as bit-by-bit results.
    gen = torch.Generator(device="cpu").manual_seed(920)
    def tensor(shape, dtype):
        return torch.randn(shape, generator=gen, dtype=dtype).npu()
    records = []
    with torch.inference_mode():
        for case in ("eligible", "float16", "strided_x", "strided_z", "no_gate", "bias", "other_width", "other_eps", "gate_first"):
            dim = 64 if case == "other_width" else 128
            dtype = torch.float16 if case == "float16" else torch.bfloat16
            x = tensor((4, 2 * dim), dtype)[:, ::2] if case == "strided_x" else tensor((4, dim), dtype)
            z = tensor((4, 2 * dim), dtype)[:, ::2] if case == "strided_z" else tensor((4, dim), dtype)
            if case == "no_gate":
                z = None
            state = SimpleNamespace(weight=tensor((dim,), dtype), group_size=None, eps=2e-6 if case == "other_eps" else 1e-6,
                                    bias=tensor((dim,), dtype) if case == "bias" else None, norm_before_gate=case != "gate_first")
            expected = mod.LayerNormFn.apply(x, state.weight, state.bias, z, state.eps, state.group_size, state.norm_before_gate, True)
            with patch.object(mod,"_qwen35_gated_rmsnorm_v2",wraps=mod._qwen35_gated_rmsnorm_v2) as named:
                observed = mod.AscendRMSNormGated.forward_oot(state, x, z)
            assert torch.equal(expected, observed), case
            assert named.call_count == int(case == "eligible"), case
            records.append(dict(case=case, named_calls=named.call_count, equal=True))
    return records

if __name__=="__main__":
    (Path(os.environ["BENCH_TRIAL_DIR"])/"guard.json").write_text(json.dumps(check(),indent=2))
