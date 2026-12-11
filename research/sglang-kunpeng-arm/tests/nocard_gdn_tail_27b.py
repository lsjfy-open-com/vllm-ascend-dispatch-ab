"""No card: the last piece of a linear-attention layer of the 27B on the stand-in card: gated norm + output projection.

Builds sglang's real `Qwen3_5GatedDeltaNet` for layer 0 from the real configuration and the real quantization
description, then feeds the real checkpoint tensors of layer 0 (weights, scales, offsets of in_proj_qkv, in_proj_z,
in_proj_b, in_proj_a and out_proj) through the same parameter loaders the model's `load_weights` uses. Finally
compares the merged parameters with the checkpoint tensors piece by piece, and runs the two projections once on the
stand-in card.

Only a few tensors of one layer are read from the weight files; the model is not run.

Run once per code tree (Kunpeng, no card):
    MOCK_LABEL=main    python nocard_gdn_tail_27b.py     (with src-main on the path)
    MOCK_LABEL=patched python nocard_gdn_tail_27b.py     (with src-patched on the path)
"""
import json
import os
import sys
import traceback

sys.path.insert(0, "/data/kp1207/sglang/tests")
import mock_card  # noqa: E402

mock_card.ACL_PROBE_ERROR = ImportError  # the quantization config patches a class by probing every loaded module
mock_card.install()
import torch  # noqa: E402

torch.set_num_threads(1)
import mock_mlp  # noqa: E402  (single-process environment)

mock_card.add_reference("npu_dequant_swiglu_quant", lambda x, **_: mock_card._NATIVE["npu_dynamic_quant"][1](x))
from safetensors import safe_open  # noqa: E402

from sglang.srt.configs.qwen3_5 import Qwen3_5TextConfig  # noqa: E402
from sglang.srt.layers.quantization.modelslim.modelslim import ModelSlimConfig  # noqa: E402
from sglang.srt.models.qwen3_5 import Qwen3_5GatedDeltaNet  # noqa: E402

LABEL = os.environ.get("MOCK_LABEL", "?")
ROOT = "/data/models/Qwen3.8-27B-w8a8/"
LAYER = "layers.0.linear_attn."
# The same table the model's load_weights uses for these layers.
STACKED = [("in_proj_qkvz.", "in_proj_qkv.", (0, 1, 2)), ("in_proj_qkvz.", "in_proj_z.", 3),
           ("in_proj_ba.", "in_proj_b.", 0), ("in_proj_ba.", "in_proj_a.", 1)]
FILES = {}


def _reference_add_rms_norm_dynamic_quant(hidden, residual, gamma, *, epsilon=1e-6, output_mask=None, **_):
    """The fused operator as the stand-in computes it: the two calls the original code makes (add + norm, then the
    dynamic quantization), both with the operator package's processor implementations. Composed this way it is usable
    for equality checks; an independently written formula rounds a little differently and is not (12-10 14:40)."""
    y, _, summed = mock_card._NATIVE["npu_add_rms_norm"][1](hidden, residual, gamma, epsilon)
    q, s = mock_card._NATIVE["npu_dynamic_quant"][1](y)
    return q, q, summed, s, s


def emit(**kw):
    print("GDNTAIL " + LABEL + " " + json.dumps(kw, default=str), flush=True)


def get(name):
    index = json.load(open(ROOT + "quant_model_weights.safetensors.index.json"))["weight_map"]
    if "weight_map" not in FILES:
        FILES["weight_map"] = index
    index = FILES["weight_map"]
    if index[name] not in FILES:
        FILES[index[name]] = safe_open(ROOT + index[name], "pt", device="cpu")
    return FILES[index[name]].get_tensor(name)


def same(merged, parts):
    reference = torch.cat(parts, dim=0)
    return bool(merged.shape == reference.shape and merged.dtype == reference.dtype and torch.equal(merged, reference))


def main():
    text_config = json.load(open(ROOT + "config.json"))["text_config"]
    config = Qwen3_5TextConfig(**text_config)
    quant = ModelSlimConfig.from_config(json.load(open(ROOT + "quant_model_description.json")))
    torch.set_default_dtype(torch.bfloat16)
    try:
        gdn = Qwen3_5GatedDeltaNet(config, layer_id=0, quant_config=quant, prefix="model." + LAYER.rstrip("."))
    finally:
        torch.set_default_dtype(torch.float32)
    for name in ("in_proj_qkvz", "in_proj_ba", "out_proj"):
        layer = getattr(gdn, name)
        method = getattr(layer, "quant_method", None)
        kernel = getattr(getattr(layer, "scheme", None), "kernel", None)
        emit(tag="method", layer=name, method=type(method).__name__, kernel=type(kernel).__name__,
             shapes={k: list(v.shape) + [str(v.dtype)] for k, v in layer.named_parameters()})

    params = dict(gdn.named_parameters())
    checkpoint_prefix = "model.language_model." + LAYER
    names = sorted(n for n in json.load(open(ROOT + "quant_model_weights.safetensors.index.json"))["weight_map"]
                   if n.startswith(checkpoint_prefix) and (".in_proj_" in n or ".out_proj." in n))
    failures = []
    for checkpoint_name in sorted(names):
        # "model.language_model.layers.0.linear_attn.in_proj_b.weight" -> the parameter name inside this module
        name = checkpoint_name.replace("model.language_model.", "").replace(LAYER, "")
        tensor = get(checkpoint_name)
        for param_name, weight_name, shard_id in STACKED:
            if weight_name not in name:
                continue
            name = name.replace(weight_name, param_name)
            param = params[name]
            try:
                param.weight_loader(param, tensor, shard_id)
            except Exception as error:  # noqa: BLE001
                failures.append((checkpoint_name, repr(error)[:300]))
            break
        else:
            param = params[name]
            try:
                getattr(param, "weight_loader")(param, tensor)
            except Exception as error:  # noqa: BLE001
                failures.append((checkpoint_name, repr(error)[:300]))
    emit(tag="load", tensors=len(names), failures=failures)

    k = gdn.key_dim
    for parameter in ("weight", "weight_scale", "weight_offset"):
        merged = getattr(gdn.in_proj_qkvz, parameter)
        qkv, z = get(f"model.language_model.{LAYER}in_proj_qkv.{parameter}"), get(f"model.language_model.{LAYER}in_proj_z.{parameter}")
        emit(tag="compare", merged="in_proj_qkvz." + parameter, checkpoint_shapes=[list(qkv.shape), list(z.shape)],
             checkpoint_dtype=str(qkv.dtype), equals_concatenated=same(merged, [qkv, z]),
             max_abs_diff=float((merged.float() - torch.cat([qkv, z]).float()).abs().max()) if merged.shape == torch.cat([qkv, z]).shape else None)
        merged = getattr(gdn.in_proj_ba, parameter)
        b, a = get(f"model.language_model.{LAYER}in_proj_b.{parameter}"), get(f"model.language_model.{LAYER}in_proj_a.{parameter}")
        emit(tag="compare", merged="in_proj_ba." + parameter, checkpoint_shapes=[list(b.shape), list(a.shape)],
             equals_concatenated=same(merged, [b, a]),
             max_abs_diff=float((merged.float() - torch.cat([b, a]).float()).abs().max()) if merged.shape == torch.cat([b, a]).shape else None)

    for layer in (gdn.in_proj_qkvz, gdn.in_proj_ba, gdn.out_proj):
        method = layer.quant_method
        if hasattr(method, "process_weights_after_loading"):
            try:
                method.process_weights_after_loading(layer)
            except Exception as error:  # noqa: BLE001
                emit(tag="error", where="process_weights_after_loading", layer=layer._get_name(), error=repr(error)[:300])

    real_is_npu = torch.Tensor.is_npu
    torch.Tensor.is_npu = property(lambda self: True)  # the stand-in keeps tensors on the processor
    try:
        generator = torch.Generator().manual_seed(0)
        heads = gdn.num_v_heads
        width = gdn.head_v_dim
        emit(tag="shapes", value_heads=heads, head_dim=width, value_dim=gdn.value_dim)

        def piece(core, z):
            # The gated norm itself reaches the card library directly and cannot be recorded on the stand-in card;
            # it is one call (read from the code: the model's gate type is "swish", which the norm operator takes directly).
            out = core
            out = out.reshape(z3.shape)
            return gdn.out_proj(out.reshape(rows, -1))

        # decode shapes by default; ROWS="64" gives the shape of one 64-token prompt (prefill)
        for rows in tuple(int(v) for v in os.environ.get("ROWS", "1,4").split(",")):
            # entrance: add + norm (+ quantization) feeding both input projections, as the layer's forward does it.
            # It needs the layer's norm and fusion format; the GatedDeltaNet module itself has neither, so they are
            # built here the way the decoder layer builds them.
            from sglang.srt.layers.layernorm import GemmaRMSNorm
            from sglang.srt.layers.layer_boundary.residual import add_norm
            from sglang.srt.models import qwen3_5

            norm = GemmaRMSNorm(gdn.hidden_size, eps=1e-6)
            with torch.no_grad():
                norm.weight.copy_(torch.randn(gdn.hidden_size, generator=generator) * 0.02)
                norm.refresh_gemma_weight()
            if hasattr(add_norm, "NPU_INT8_DYNAMIC_QUANT_FORMAT"):
                fmt = add_norm.NPU_INT8_DYNAMIC_QUANT_FORMAT if (qwen3_5._is_npu_int8_dynamic_quant(gdn.in_proj_qkvz)
                                                                 and qwen3_5._is_npu_int8_dynamic_quant(gdn.in_proj_ba)) else ""
            else:
                fmt = ""
            mock_card.add_torch_ops_reference("npu", "npu_add_rms_norm_dynamic_quant", _reference_add_rms_norm_dynamic_quant)
            h = torch.randn(rows, gdn.hidden_size, generator=generator).to(torch.bfloat16)
            r = torch.randn(rows, gdn.hidden_size, generator=generator).to(torch.bfloat16)

            def piece_entrance():
                x = add_norm.NormQuantReadout().update_and_read(add_norm.PlainAdd(), h, r, norm, fmt)
                if fmt:  # with the patch: one quantized result shared by both projections
                    return gdn.in_proj_qkvz(x[0]), gdn.in_proj_ba(x[0])
                # original: both projections read the normalized input and each quantizes it itself
                return gdn.in_proj_qkvz(x[0]), gdn.in_proj_ba(x[0])

            try:
                with torch.inference_mode(), mock_card.begin(record_pass=True):
                    piece_entrance()
                card = [name.replace("npu_", "") for kind, name, _, in_card in mock_card.trace if kind == "card"]

                def replay_entrance():
                    with torch.inference_mode(), mock_card.begin(record_pass=False):
                        piece_entrance()

                emit(tag="entrance", rows=rows, card_calls=len(card), card_by_step=",".join(card),
                     replay_us=round(mock_mlp.timed(replay_entrance, budget_s=0.5), 1))
                if fmt:  # numerical check on the real weights: fused versus the original, item by item
                    def original():
                        x = add_norm.NormQuantReadout().update_and_read(add_norm.PlainAdd(), h, r, norm, "")
                        return gdn.in_proj_qkvz(x[0]), gdn.in_proj_ba(x[0]), x[1]

                    def fused():
                        x = add_norm.NormQuantReadout().update_and_read(add_norm.PlainAdd(), h, r, norm, fmt)
                        return gdn.in_proj_qkvz(x[0]), gdn.in_proj_ba(x[0]), x[1]

                    with torch.inference_mode(), mock_card.begin(record_pass=True):
                        out_fused = fused()
                    with torch.inference_mode(), mock_card.begin(record_pass=True):
                        out_plain = original()
                    # each projection returns (output, bias)
                    pick = lambda out: tuple((o[0] if isinstance(o, tuple) else o) for o in out)  # noqa: E731
                    diffs = [(a.float() - b.float()).abs().max().item() for a, b in zip(pick(out_fused), pick(out_plain))]
                    emit(tag="equal", rows=rows, piece="entrance + both input projections + residual",
                         equal=all(d == 0 for d in diffs), max_abs_diff_by_output=diffs)
            except Exception as error:  # noqa: BLE001
                emit(tag="error", rows=rows, piece="entrance", error=repr(error)[:300],
                     where=traceback.format_exc()[-600:].replace("\n", " | "))

            core = torch.randn(rows * heads, width, generator=generator).to(torch.bfloat16)
            # the gate arrives as (rows, value heads, head dimension) and is flattened per head, as in the layer's forward
            z3 = torch.randn(rows, heads, width, generator=generator).to(torch.bfloat16)
            z = z3.reshape(-1, width)
            try:
                with torch.inference_mode(), mock_card.begin(record_pass=True):
                    out = piece(core, z)
                card = [name.replace("npu_", "") for kind, name, _, in_card in mock_card.trace if kind == "card"]
                outside = [name for kind, name, _, in_card in mock_card.trace if kind != "card" and not in_card]

                def replay():
                    with torch.inference_mode(), mock_card.begin(record_pass=False):
                        piece(core, z)

                emit(tag="piece", rows=rows, out=list(out[0].shape), card_calls=len(card), card_by_step=",".join(card),
                     other_tensor_calls=len(outside), other_by_step=",".join(outside[:12]),
                     replay_us=round(mock_mlp.timed(replay, budget_s=0.5), 1))
            except Exception as error:  # noqa: BLE001
                emit(tag="error", rows=rows, error=repr(error)[:300], where=traceback.format_exc()[-600:].replace("\n", " | "))
    finally:
        torch.Tensor.is_npu = real_is_npu
    emit(tag="done")


if __name__ == "__main__":
    try:
        main()
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        emit(tag="crashed")
