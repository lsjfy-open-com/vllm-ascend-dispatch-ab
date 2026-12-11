"""Patch 0004 on the stand-in card: the INT8 dynamic-quantized dense MLP fuses the activation with down_proj's input
quantization (one call to torch_npu.npu_dequant_swiglu_quant instead of npu_swiglu + npu_dynamic_quant).

Checked here without a card:
  1. the fused operator's arguments as the patch passes them mean "SiLU(left half) * right half", same as the
     activation sglang uses now (the stand-in's version of npu_dequant_swiglu_quant is written in this file);
  2. calls sent to the card per forward: 5 before, 4 after;
  3. the output is the same as the unfused path;
  4. the switch is only turned on for INT8 dynamic-quantized projections, and is skipped for 3-D or empty inputs.

The numerical behaviour of the real card operator (rounding, scale) still has to be compared on a card.

Run (Kunpeng, no card):   python test_patch_0004.py
"""
import sys
import traceback

sys.path.insert(0, "/data/kp1207/sglang/tests")
import mock_card  # noqa: E402
import torch  # noqa: E402
import torch.nn.functional as F  # noqa: E402

mock_card.install()
torch.set_num_threads(1)
import mock_mlp  # noqa: E402  (builds the single-process environment and offers `build`)
from sglang.srt.layers.quantization.modelslim.modelslim import ModelSlimConfig  # noqa: E402
from sglang.srt.layers.quantization.silu_int8_quant_fusion_npu import (  # noqa: E402
    can_run_silu_int8_quant_fusion,
    maybe_enable_silu_int8_quant_fusion,
)

QUANT = ModelSlimConfig.from_config({"model.layers.0.mlp.gate_up_proj.weight": "W8A8_DYNAMIC",
                                     "model.layers.0.mlp.gate_up_proj.weight_scale": "FLOAT32",
                                     "model.layers.0.mlp.down_proj.weight": "W8A8_DYNAMIC",
                                     "model.layers.0.mlp.down_proj.weight_scale": "FLOAT32"})
RESULTS = []


def check(name, ok, detail=""):
    RESULTS.append(dict(name=name, ok=bool(ok), detail=str(detail)[:300]))
    print(f"{'PASS' if ok else 'FAIL'}  {name}  {detail}", flush=True)


def reference_dequant_swiglu_quant(x, *, weight_scale=None, activation_scale=None, bias=None, quant_scale=None,
                                   quant_offset=None, group_index=None, activate_left=False, quant_mode=0,
                                   activate_out=None, **_):
    """What the card operator is documented to do for a 16-bit float input in dynamic mode."""
    if not (weight_scale is None and activation_scale is None and bias is None and quant_mode == 1):
        raise ValueError(f"unexpected arguments for a 16-bit input: quant_mode={quant_mode}")
    half = x.shape[-1] // 2
    left, right = x[..., :half], x[..., half:]
    y = F.silu(left).to(x.dtype) * right if activate_left else F.silu(right).to(x.dtype) * left
    return mock_card._NATIVE["npu_dynamic_quant"][1](y)


def forward(mlp, x):
    mock_card.call_log.clear()
    with torch.inference_mode(), mock_card.begin(record_pass=True):
        out = mlp(x)
    calls = {}
    for kind, name, _, _ in mock_card.trace:
        if kind == "card":
            calls[name.replace("npu_", "")] = calls.get(name.replace("npu_", ""), 0) + 1
    return out, calls


def main():
    mock_card.add_reference("npu_dequant_swiglu_quant", reference_dequant_swiglu_quant)
    x = torch.randn(7, mock_mlp.CFG["hidden_size"]).to(torch.bfloat16)
    quantized, q_methods = mock_mlp.build(QUANT, mock_mlp.SMALL)
    plain, methods = mock_mlp.build(None, mock_mlp.SMALL)

    # 1. Left/right order: the patch passes activate_left=True.
    big = torch.randn(5, 64).to(torch.bfloat16)
    current = mock_card._NATIVE["npu_swiglu"][1](big)
    y, scale = reference_dequant_swiglu_quant(big, activate_left=True, quant_mode=1)
    dequantized = y.to(torch.float32) * scale.reshape(-1, 1).to(torch.float32)
    diff = ((dequantized - current.to(torch.float32)).abs().max() / current.to(torch.float32).abs().max()).item()
    check("activate_left=True reproduces the activation used now (up to INT8 rounding)", diff < 0.01,
          f"largest difference relative to the largest value: {diff:.5f}")
    other = F.silu(big[:, 32:]) * big[:, :32]
    check("the default (SiLU on the right half) is a different function",
          not torch.allclose(other, F.silu(big[:, :32]) * big[:, 32:], atol=1e-3))

    # 2 and 3. Calls and output, before and after.
    out_plain, calls_plain = forward(quantized, x)
    check("unfused quantized MLP sends 5 calls", calls_plain == {"dynamic_quant": 2, "quant_matmul": 2, "swiglu": 1},
          calls_plain)
    maybe_enable_silu_int8_quant_fusion(quantized)
    check("switch turns on for an INT8 dynamic-quantized MLP", getattr(quantized, "_enable_silu_int8_quant_fusion", False),
          methods)
    real_is_npu = torch.Tensor.is_npu
    torch.Tensor.is_npu = property(lambda self: True)  # the stand-in keeps tensors on the processor
    try:
        check("switch is skipped for a 3-D input",
              not can_run_silu_int8_quant_fusion(quantized, torch.empty(2, 3, 8, dtype=torch.bfloat16)))
        check("switch is skipped for an empty input",
              not can_run_silu_int8_quant_fusion(quantized, torch.empty(0, 8, dtype=torch.bfloat16)))
        out_fused, calls_fused = forward(quantized, x)
    finally:
        torch.Tensor.is_npu = real_is_npu
    check("fused quantized MLP sends 4 calls",
          calls_fused == {"dynamic_quant": 1, "quant_matmul": 2, "dequant_swiglu_quant": 1}, calls_fused)
    check("fused output equals the unfused output", torch.equal(out_fused, out_plain),
          f"max abs difference {(out_fused.float() - out_plain.float()).abs().max().item():.6f}")

    # 4. Not switched on for an unquantized MLP.
    maybe_enable_silu_int8_quant_fusion(plain)
    check("switch stays off for an unquantized MLP", not getattr(plain, "_enable_silu_int8_quant_fusion", False),
          f"quant methods {q_methods}")

    # 5. Processor time per forward with nothing computed (includes the measuring mode itself).
    for label, mlp in (("unfused", quantized), ("fused", quantized)):
        if label == "unfused":
            quantized._enable_silu_int8_quant_fusion, saved = False, quantized._enable_silu_int8_quant_fusion
        torch.Tensor.is_npu = property(lambda self: True)
        try:
            with torch.inference_mode(), mock_card.begin(record_pass=True):
                mlp(x)

            def replay():
                with torch.inference_mode(), mock_card.begin(record_pass=False):
                    mlp(x)

            t = mock_mlp.timed(replay)
        finally:
            torch.Tensor.is_npu = real_is_npu
        if label == "unfused":
            quantized._enable_silu_int8_quant_fusion = saved
        print(f"TIME {label} quantized MLP, one forward with nothing computed: {t} us", flush=True)

    failed = [r["name"] for r in RESULTS if not r["ok"]]
    print(f"SUMMARY {len(RESULTS) - len(failed)} of {len(RESULTS)} checks passed" + (f"; failed: {failed}" if failed else ""),
          flush=True)


if __name__ == "__main__":
    try:
        main()
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        print("SUMMARY crashed", flush=True)
