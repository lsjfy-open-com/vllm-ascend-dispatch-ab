"""On the stand-in card: the entrance of a Qwen3.5 decoder layer for an INT8 dynamic-quantized model.

That is where patch 0001 acts: the previous layer's output is added to the residual, normalized, and quantized for the
projection that reads it. Today that is "add + norm" in one operator call and the INT8 quantization in the linear
layer (a second call); with 0001 it is one call. Everything else here is sglang's real code: the layer-boundary
function that picks the implementation, sglang's Gemma-style norm, and a real INT8 dynamic-quantized linear layer.

Run once per code tree (Kunpeng, no card):
    MOCK_LABEL=main   python mock_norm.py     (with src-main on the path)
    MOCK_LABEL=patched python mock_norm.py    (with src-patched on the path)
"""
import os
import sys
import traceback

sys.path.insert(0, "/data/kp1207/sglang/tests")
import mock_card  # noqa: E402
import torch  # noqa: E402

LABEL = os.environ.get("MOCK_LABEL", "?")
mock_card.install()
torch.set_num_threads(1)
import mock_mlp  # noqa: E402  (builds the single-process environment and offers `build`)
from sglang.srt.layers.layer_boundary.residual import add_norm  # noqa: E402
from sglang.srt.layers.layernorm import GemmaRMSNorm  # noqa: E402

HIDDEN = mock_mlp.CFG["hidden_size"]
HAS_PATCH = hasattr(add_norm, "NPU_INT8_DYNAMIC_QUANT_FORMAT")


def reference_add_rms_norm_dynamic_quant(hidden, residual, gamma, *, epsilon=1e-6, output_mask=None, **_):
    """What the card operator is documented to do: add, RMS norm, then per-row symmetric INT8 quantization."""
    summed = hidden.float() + residual.float()
    x = summed
    y = x * torch.rsqrt(x.pow(2).mean(dim=-1, keepdim=True) + epsilon) * gamma.float()
    y = y.to(hidden.dtype)
    q, s = mock_card._NATIVE["npu_dynamic_quant"][1](y)
    summed = summed.to(hidden.dtype)
    return q, q, summed, s, s


def emit(**kw):
    print(LABEL, " ".join(f"{k}={v}" for k, v in kw.items()), flush=True)


def measure(norm, layer, h, r):
    def forward():
        fmt = add_norm.NPU_INT8_DYNAMIC_QUANT_FORMAT if HAS_PATCH else ""
        x, residual = add_norm.NormQuantReadout().update_and_read(add_norm.PlainAdd(), h, r, norm, fmt)
        out = layer.quant_method.apply(layer, x, None)  # the quantized method returns one tensor
        return out, residual

    with torch.inference_mode(), mock_card.begin(record_pass=True):
        forward()
    card, outside = [], []
    for kind, name, _, in_card in mock_card.trace:
        if kind == "card":
            card.append(name.replace("npu_", ""))
        elif not in_card:
            outside.append(name)
    steps = len(card) + len(outside)

    def replay():
        with torch.inference_mode(), mock_card.begin(record_pass=False):
            forward()

    t = mock_mlp.timed(replay)
    return card, outside, steps, t


def main():
    if HAS_PATCH:
        mock_card.add_torch_ops_reference("npu", "npu_add_rms_norm_dynamic_quant", reference_add_rms_norm_dynamic_quant)
    norm = GemmaRMSNorm(HIDDEN, eps=mock_mlp.CFG.get("rms_norm_eps", 1e-5))
    with torch.no_grad():
        norm.weight.copy_(torch.randn(HIDDEN) * 0.02)
        norm.requires_grad_(False)
        norm.refresh_gemma_weight()
    emit(code="patched" if HAS_PATCH else "original", dispatch=getattr(norm, "_forward", norm.forward).__name__)
    from sglang.srt.layers.quantization.modelslim.modelslim import ModelSlimConfig

    quant = ModelSlimConfig.from_config({"model.layers.0.mlp.gate_up_proj.weight": "W8A8_DYNAMIC",
                                         "model.layers.0.mlp.gate_up_proj.weight_scale": "FLOAT32",
                                         "model.layers.0.mlp.down_proj.weight": "W8A8_DYNAMIC",
                                         "model.layers.0.mlp.down_proj.weight_scale": "FLOAT32"})
    mlp, _ = mock_mlp.build(quant, mock_mlp.SMALL)
    layer = mlp.gate_up_proj
    g = torch.Generator().manual_seed(0)
    for rows in (1, 4, 64):
        h = torch.randn(rows, HIDDEN, generator=g).to(torch.bfloat16)
        r = torch.randn(rows, HIDDEN, generator=g).to(torch.bfloat16)
        real_is_npu = torch.Tensor.is_npu
        torch.Tensor.is_npu = property(lambda self: True)  # the stand-in keeps tensors on the processor
        try:
            card, outside, steps, t = measure(norm, layer, h, r)
        except Exception as error:  # noqa: BLE001
            emit(code="error", error=repr(error)[:400], where=traceback.format_exc()[-900:].replace("\n", " | "))
            return
        finally:
            torch.Tensor.is_npu = real_is_npu
        emit(rows=rows, card_calls=len(card), card_by_step=",".join(card), other_tensor_calls=len(outside),
             other_by_step=",".join(outside), steps=steps, forward_us_with_measuring_mode=round(t, 1))
    emit(code="done")


if __name__ == "__main__":
    main()
