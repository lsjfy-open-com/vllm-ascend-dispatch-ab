"""Stand-in test for patches/0001 (fuse the norm with its INT8 dynamic quantization on Ascend).

No card: the real operator cannot run on the CPU, so it is replaced by a stand-in that records what it was given and
computes the reference result with plain torch calls. What is checked here is the wiring: the arguments, the order in
which the outputs are unpacked, and that every other quant format still takes its original path.

Run (Kunpeng):   python test_patch_0001.py
"""
import json
import types

import torch

import nocard_prelude  # noqa: F401  (tells sglang a card exists; provides an empty sgl_kernel_npu)

from sglang.srt.layers.layer_boundary.residual import add_norm
from sglang.srt.layers.layernorm import GemmaRMSNorm
from sglang.srt.models import qwen3_5

torch.manual_seed(0)
HIDDEN = 64
ROWS = 12
FMT = add_norm.NPU_INT8_DYNAMIC_QUANT_FORMAT
results = []


def check(name, ok, **info):
    results.append({"check": name, "ok": bool(ok), **info})


class StandIn:
    """Records the calls and mimics the operator: add, RMSNorm, then per-row symmetric INT8 quantization."""

    def __init__(self):
        self.calls = []

    def __call__(self, x1, x2, gamma, *, epsilon=1e-6, output_mask=None, **kw):
        self.calls.append(
            {"gamma": gamma, "epsilon": epsilon,
             "output_mask": output_mask, "extra_kwargs": sorted(kw)}
        )
        self.x1, self.x2 = x1, x2
        x_out = x1 + x2
        x = x_out.float()
        y = x * torch.rsqrt(x.pow(2).mean(-1, keepdim=True) + epsilon) * gamma.float()
        y = y.to(x1.dtype)
        scale = y.float().abs().amax(-1) / 127.0  # the real operator returns a float32 scale
        quantized = torch.round(y.float() / scale.unsqueeze(-1)).clamp(-128, 127).to(torch.int8)
        empty = torch.empty(0, dtype=torch.int8)
        return quantized, empty, x_out, scale, torch.empty(0)


def reference(norm_weight, hidden, residual, eps):
    """What the unpatched path produces: add+norm in one call, then dynamic quant inside the linear layer."""
    x_out = hidden + residual
    y = (x_out.float() * torch.rsqrt(x_out.float().pow(2).mean(-1, keepdim=True) + eps) * norm_weight.float()).to(torch.bfloat16)
    scale = y.float().abs().amax(-1) / 127.0
    return y, scale, x_out


def main():
    stub = StandIn()
    original = torch.ops.npu.npu_add_rms_norm_dynamic_quant
    torch.ops.npu.npu_add_rms_norm_dynamic_quant = stub
    try:
        for kind in ("gemma", "plain"):
            if kind == "gemma":
                norm = GemmaRMSNorm(HIDDEN, eps=1e-5)
                # The code under test reads only these two attributes; the weights are set directly.
                norm.gemma_weight = (torch.randn(HIDDEN) * 0.2 + 1.0).to(torch.bfloat16)
                norm.weight.data = norm.gemma_weight.clone()
                gamma = norm.gemma_weight
            else:
                norm = types.SimpleNamespace(weight=torch.randn(HIDDEN).to(torch.bfloat16), variance_epsilon=1e-5)
                gamma = norm.weight
            hidden = torch.randn(ROWS, HIDDEN).to(torch.bfloat16)
            residual = torch.randn(ROWS, HIDDEN).to(torch.bfloat16)
            stub.calls.clear()
            read = add_norm._norm_quant_kernel(FMT)
            (quantized, scale), residual_out = read(norm, hidden, residual, None)
            c = stub.calls[-1]
            check(f"{kind}: one operator call", len(stub.calls) == 1)
            check(f"{kind}: first argument is the layer input, second is the residual",
                  stub.x1 is hidden and stub.x2 is residual)
            check(f"{kind}: norm weight passed, in the input's data type",
                  torch.equal(c["gamma"], gamma) and c["gamma"].dtype == torch.bfloat16)
            check(f"{kind}: epsilon passed", c["epsilon"] == norm.variance_epsilon)
            check(f"{kind}: only the first quantization output is requested", c["output_mask"] == [True, False])
            check(f"{kind}: unpack order (quantized, scale), sum", quantized.dtype == torch.int8 and scale.shape == (ROWS,))
            y_ref, scale_ref, x_ref = reference(gamma, hidden, residual, norm.variance_epsilon)
            check(f"{kind}: scale is float32, one per row, equal to the unpatched path",
                  scale.dtype == torch.float32 and torch.equal(scale, scale_ref))
            check(f"{kind}: quantized equals quantizing the unpatched norm output",
                  torch.equal(quantized, torch.round(y_ref.float() / scale_ref.unsqueeze(-1)).clamp(-128, 127).to(torch.int8)))
            check(f"{kind}: residual handed on is the sum", torch.equal(residual_out, x_ref))
            # Post-residual addition is applied before the fused call, as on the plain path.
            extra = torch.randn(ROWS, HIDDEN).to(torch.bfloat16)
            read(norm, hidden, residual, extra)
            check(f"{kind}: extra addition folded into the residual first", stub.x2 is not residual and torch.equal(stub.x2, residual + extra))

        # Every other format keeps its original kernel.
        for fmt in ("", "fp8", "fp8_per_token", "mxfp4"):
            check(f"format {fmt!r}: not routed to the NPU kernel",
                  add_norm._norm_quant_kernel(fmt) is not add_norm._update_and_read_residual_npu_int8)
        check("NPU format: routed to the NPU kernel",
              add_norm._norm_quant_kernel(FMT) is add_norm._update_and_read_residual_npu_int8)

        # Detection in the model file.
        class NPUW8A8Int8DynamicLinearMethod:  # noqa: N801  (same name the real method has)
            pass

        class FakeLinear:
            pass

        lin = FakeLinear()
        check("detection: unquantized projection is not fused", qwen3_5._npu_int8_dynamic_quant_format(lin) == "")
        lin.quant_method = NPUW8A8Int8DynamicLinearMethod()
        check("detection: w8a8 dynamic projection is fused on NPU",
              qwen3_5._npu_int8_dynamic_quant_format(lin) == (FMT if qwen3_5._is_npu else ""))
        check("detection: missing projection is not fused", qwen3_5._npu_int8_dynamic_quant_format(None) == "")
    finally:
        torch.ops.npu.npu_add_rms_norm_dynamic_quant = original

    for r in results:
        print(json.dumps(r))
    print(json.dumps({"tag": "summary", "total": len(results), "passed": sum(r["ok"] for r in results)}))


if __name__ == "__main__":
    main()
