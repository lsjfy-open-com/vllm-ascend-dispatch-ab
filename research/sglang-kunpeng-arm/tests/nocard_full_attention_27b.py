"""No card: a full-attention layer of the 27B (INT8 dynamic-quantized) on the stand-in card, decode shape.

Builds sglang's real `Qwen3_5AttentionDecoderLayer` for layer 3 (a full-attention layer in this checkpoint) from the
real configuration and quantization description, loads layer 3's real tensors through the parameter loaders the
model's `load_weights` uses, and then sends one decode step through sglang's real code in three pieces. The attention
core itself (which needs a backend and a KV cache) is left out: its input is replaced by random numbers of the right
shape.

  A. layer entrance: add + norm (+ quantization), the query/key/value projection, fused Q/K norm + rotary position
  B. output gate multiply, the output projection
  C. norm before the MLP (+ quantization), the MLP

For every piece it lists the calls sent to the card and the replay time on the processor (which includes about
18 us of measuring overhead per step and about 10 us per entry/exit).

Run once per code tree (Kunpeng, no card):
    MOCK_LABEL=main    python nocard_full_attention_27b.py     (with src-main on the path)
    MOCK_LABEL=patched python nocard_full_attention_27b.py     (with src-patched on the path)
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
import mock_mlp  # noqa: E402  (builds the single-process environment)
from safetensors import safe_open  # noqa: E402

from sglang.srt.configs.qwen3_5 import Qwen3_5TextConfig  # noqa: E402
from sglang.srt.layers.layer_boundary.residual import add_norm  # noqa: E402
from sglang.srt.layers.quantization.modelslim.modelslim import ModelSlimConfig  # noqa: E402
from sglang.srt.models import qwen3_5  # noqa: E402

LABEL = os.environ.get("MOCK_LABEL", "?")
ROOT = "/data/models/Qwen3.8-27B-w8a8/"
LAYER_ID = 3
CHECKPOINT_PREFIX = f"model.language_model.layers.{LAYER_ID}."
# The same table the model's load_weights uses (weight name -> parameter name, shard).
STACKED = [("qkv_proj", "q_proj", "q"), ("qkv_proj", "k_proj", "k"), ("qkv_proj", "v_proj", "v"),
           ("gate_up_proj", "gate_proj", 0), ("gate_up_proj", "up_proj", 1)]
FILES = {}
HAS_PATCH = hasattr(add_norm, "NPU_INT8_DYNAMIC_QUANT_FORMAT")


def emit(**kw):
    print("FULLATT " + json.dumps(kw, default=str), flush=True)


def get(name):
    if "weight_map" not in FILES:
        FILES["weight_map"] = json.load(open(ROOT + "quant_model_weights.safetensors.index.json"))["weight_map"]
    filename = FILES["weight_map"][name]
    if filename not in FILES:
        FILES[filename] = safe_open(ROOT + filename, "pt", device="cpu")
    return FILES[filename].get_tensor(name)


def reference_add_rms_norm_dynamic_quant(hidden, residual, gamma, *, epsilon=1e-6, output_mask=None, **_):
    """What the card operator is documented to do: add, RMS norm, then per-row symmetric INT8 quantization."""
    # composed from the operator package's processor implementations, as in test_patch_0005 (an independently written
    # formula differs only in the order of rounding and is not usable for equality checks)
    y, _, summed = mock_card._NATIVE["npu_add_rms_norm"][1](hidden, residual, gamma, epsilon)
    q, s = mock_card._NATIVE["npu_dynamic_quant"][1](y)
    return q, q, summed, s, s


def reference_dequant_swiglu_quant(x, *, activate_left=False, quant_mode=0, **_):
    """The fused operator as the stand-in computes it: the two calls the original code makes, both with the operator
    package's processor implementations (activation, then quantization). Composing them this way makes the equality
    check a check of the wiring (which half gets SiLU, how the quantized pair reaches the second projection). An
    independently written formula differs only in the order of rounding and makes about 1 percent of the INT8 values
    differ by 1 or 2, so it cannot be used for equality; measured on the real card: 13-10 14:55."""
    if not (quant_mode == 1):
        raise ValueError(f"unexpected arguments for a 16-bit input: quant_mode={quant_mode}")
    if not activate_left:
        raise ValueError("the patch passes activate_left=True (SiLU on the left half), as npu_swiglu does")
    y = mock_card._NATIVE["npu_swiglu"][1](x)
    return mock_card._NATIVE["npu_dynamic_quant"][1](y)


def measure(piece):
    with torch.inference_mode(), mock_card.begin(record_pass=True):
        out = piece()
    card = [name.replace("npu_", "") for kind, name, _, in_card in mock_card.trace if kind == "card"]
    outside = [name for kind, name, _, in_card in mock_card.trace if kind != "card" and not in_card]

    def replay():
        with torch.inference_mode(), mock_card.begin(record_pass=False):
            piece()

    return out, card, outside, mock_mlp.timed(replay, budget_s=0.5)


def main():
    mock_card.add_torch_ops_reference("npu", "npu_add_rms_norm_dynamic_quant", reference_add_rms_norm_dynamic_quant)
    mock_card.add_reference("npu_dequant_swiglu_quant", reference_dequant_swiglu_quant)
    text_config = json.load(open(ROOT + "config.json"))["text_config"]
    config = Qwen3_5TextConfig(**text_config)
    quant = ModelSlimConfig.from_config(json.load(open(ROOT + "quant_model_description.json")))
    torch.set_default_dtype(torch.bfloat16)
    try:
        # The layer appends its stages to an open layer stack, as it does inside the model.
        from sglang.srt.layers.layer_boundary.factories import layer_stack

        with layer_stack():
            layer = qwen3_5.Qwen3_5AttentionDecoderLayer(config, layer_id=LAYER_ID, quant_config=quant,
                                                         # the same prefix the model passes (the MLP drops ".self_attn" from it)
                                                         prefix=f"model.layers.{LAYER_ID}.self_attn")
    finally:
        torch.set_default_dtype(torch.float32)
    for name in ("qkv_proj", "o_proj", "mlp.gate_up_proj", "mlp.down_proj"):
        module = layer.get_submodule(name)
        kernel = getattr(getattr(module, "scheme", None), "kernel", None)
        emit(tag="method", layer=name, method=type(getattr(module, "quant_method", None)).__name__,
             kernel=type(kernel).__name__, weight=list(module.weight.shape) + [str(module.weight.dtype)])

    params = dict(layer.named_parameters(remove_duplicate=False))
    names = sorted(n for n in json.load(open(ROOT + "quant_model_weights.safetensors.index.json"))["weight_map"]
                   if n.startswith(CHECKPOINT_PREFIX) and "mtp" not in n)
    failures, loaded = [], 0
    for checkpoint_name in names:
        name = checkpoint_name.replace("model.language_model.", "model.").replace(".self_attn", "")
        tensor = get(checkpoint_name)
        shard_id = None
        for param_name, weight_name, shard in STACKED:
            if "." + weight_name + "." in name:
                name = name.replace(weight_name, param_name)
                shard_id = shard
                break
        name = name.replace(f"model.layers.{LAYER_ID}.", "")
        param = params.get(name)
        if param is None:
            failures.append((checkpoint_name, "no such parameter " + name))
            continue
        try:
            param.weight_loader(param, tensor, shard_id) if shard_id is not None else param.weight_loader(param, tensor)
            loaded += 1
        except Exception as error:  # noqa: BLE001
            failures.append((checkpoint_name, repr(error)[:300]))
    emit(tag="load", tensors=len(names), loaded=loaded, failures=failures[:6])
    for module in (layer.qkv_proj, layer.o_proj, layer.mlp.gate_up_proj, layer.mlp.down_proj):
        method = module.quant_method
        if hasattr(method, "process_weights_after_loading"):
            method.process_weights_after_loading(module)
    attn_format, ffn_format = getattr(layer, "attn_quant_format", ""), getattr(layer, "ffn_quant_format", "")
    emit(tag="formats", attn=attn_format, ffn=ffn_format, has_patch=HAS_PATCH,
         gate=layer.attn_output_gate, refreshes_rope=layer.refreshes_rope_cos_sin)

    real_is_npu = torch.Tensor.is_npu
    torch.Tensor.is_npu = property(lambda self: True)  # the stand-in keeps tensors on the processor
    try:
        generator = torch.Generator().manual_seed(0)
        # decode shapes by default; ROWS="64" gives the shape of one 64-token prompt (prefill)
        for rows in tuple(int(v) for v in os.environ.get("ROWS", "1,4").split(",")):
            h = torch.randn(rows, layer.hidden_size, generator=generator).to(torch.bfloat16)
            r = torch.randn(rows, layer.hidden_size, generator=generator).to(torch.bfloat16)
            positions = torch.arange(rows, dtype=torch.int64)

            def piece_a():
                x = add_norm.NormQuantReadout().update_and_read(
                    add_norm.PlainAdd(), h, r, layer.input_layernorm, attn_format)
                # original code: (normalized input, residual), quantized inside the projection;
                # with patch 0001: ((quantized input, scale), residual)
                hs = x[0] if isinstance(x, tuple) else x
                return layer.qkv_proj(hs)

            try:
                out, card, outside, t = measure(piece_a)
                emit(tag="piece", rows=rows, piece="A entrance + query/key/value projection", shapes=[list(out[0].shape)],
                     card_calls=len(card), card_by_step=",".join(card), other_tensor_calls=len(outside),
                     other_by_step=",".join(outside[:10]), replay_us=round(t, 1))
            except Exception as error:  # noqa: BLE001
                emit(tag="error", rows=rows, piece="A", error=repr(error)[:300],
                     where=traceback.format_exc()[-700:].replace("\n", " | "))
            # Q/K norm + rotary position (one Triton kernel: split_qkvgate_gemma_rmsnorm_rope) is not recorded here.
            gate = torch.randn(rows, layer.num_heads * layer.head_dim, generator=generator).to(torch.bfloat16)

            attn_output = torch.randn(rows, layer.num_heads * layer.head_dim, generator=generator).to(torch.bfloat16)

            gate_value = gate
            def piece_b():
                # The output-gate multiply (npu_fused_sigmoid_mul) reaches the card library directly and cannot be
                # recorded on the stand-in card; its result is replaced by random numbers. It is one call (read from code).
                return layer.o_proj(attn_output)

            try:
                out, card, outside, t = measure(piece_b)
                emit(tag="piece", rows=rows, piece="B output projection (the output-gate multiply before it is not recordable here)", shapes=[list(out[0].shape)],
                     card_calls=len(card), card_by_step=",".join(card), other_tensor_calls=len(outside),
                     other_by_step=",".join(outside[:10]), replay_us=round(t, 1))
                o_out = out[0]
            except Exception as error:  # noqa: BLE001
                emit(tag="error", rows=rows, piece="B", error=repr(error)[:300])
                o_out = torch.randn(rows, layer.hidden_size, generator=generator).to(torch.bfloat16)

            def piece_c():
                x = add_norm.NormQuantReadout().update_and_read(
                    add_norm.PlainAdd(), o_out, r, layer.post_attention_layernorm, ffn_format)
                return layer.mlp(x[0] if isinstance(x, tuple) else x)  # as the layer's forward does

            try:
                out, card, outside, t = measure(piece_c)
                emit(tag="piece", rows=rows, piece="C norm before MLP + MLP", shapes=[list(out.shape)],
                     card_calls=len(card), card_by_step=",".join(card), other_tensor_calls=len(outside),
                     other_by_step=",".join(outside[:10]), replay_us=round(t, 1))
            except Exception as error:  # noqa: BLE001
                emit(tag="error", rows=rows, piece="C", error=repr(error)[:300],
                     where=traceback.format_exc()[-700:].replace("\n", " | "))

            # Numerical check on the real weights: the same pieces with the fusion switched off must give the same
            # output (checked item by item). Only meaningful on the patched tree; on the original one the switch
            # does not exist and the pieces already run unfused.
            if HAS_PATCH:
                def same(tag, a, b):
                    a = a[0] if isinstance(a, tuple) else a
                    b = b[0] if isinstance(b, tuple) else b
                    emit(tag="equal", rows=rows, piece=tag, equal=torch.equal(a, b), max_abs_diff=(a.float() - b.float()).abs().max().item())

                def piece_a_plain():
                    return layer.qkv_proj(add_norm.NormQuantReadout().update_and_read(
                        add_norm.PlainAdd(), h, r, layer.input_layernorm, "")[0])

                def piece_c_plain():
                    x = add_norm.NormQuantReadout().update_and_read(add_norm.PlainAdd(), o_out, r, layer.post_attention_layernorm, "")
                    saved = layer.mlp._enable_silu_int8_quant_fusion
                    layer.mlp._enable_silu_int8_quant_fusion = False
                    try:
                        return layer.mlp(x[0] if isinstance(x, tuple) else x)
                    finally:
                        layer.mlp._enable_silu_int8_quant_fusion = saved

                for tag, fused, plain in (("A entrance + query/key/value projection", piece_a, piece_a_plain),
                                          ("C norm before MLP + MLP", piece_c, piece_c_plain)):
                    try:
                        out_fused = measure(fused)[0]  # each piece records its own calls first, then replays them
                        out_plain = measure(plain)[0]
                        same(tag, out_fused, out_plain)
                    except Exception as error:  # noqa: BLE001
                        emit(tag="error", rows=rows, piece="equal " + tag[:1], error=repr(error)[:300],
                             where=traceback.format_exc()[-700:].replace("\n", " | "))
                # Where does a difference of piece C come from? Split the MLP fusion: the same gate_up output goes
                # (a) through the fused operator's reference and (b) through the two calls the original code makes.
                try:
                    with torch.inference_mode(), mock_card.begin(record_pass=True):
                        x = add_norm.NormQuantReadout().update_and_read(add_norm.PlainAdd(), o_out, r, layer.post_attention_layernorm, ffn_format)
                    with torch.inference_mode(), mock_card.begin(record_pass=True):  # recording: calls are really computed
                        y = layer.mlp.gate_up_proj(x[0] if isinstance(x, tuple) else x)
                    y = y[0] if isinstance(y, tuple) else y
                    with torch.inference_mode():
                        q1, s1 = reference_dequant_swiglu_quant(y, activate_left=True, quant_mode=1)
                        act = mock_card._NATIVE["npu_swiglu"][1](y)
                        q2, s2 = mock_card._NATIVE["npu_dynamic_quant"][1](act)
                        d1 = q1.float() * s1.float().reshape(-1, 1)
                        d2 = q2.float() * s2.float().reshape(-1, 1)
                        emit(tag="split", rows=rows, gate_up_dtype=str(y.dtype), act_dtype=str(act.dtype),
                             int8_values=q1.numel(), int8_differing=int((q1 != q2).sum().item()),
                             int8_max_abs_diff=int((q1.to(torch.int16) - q2.to(torch.int16)).abs().max().item()),
                             scale_max_rel_diff=float(((s1.float() - s2.float()).abs() / s2.float().abs()).max().item()),
                             dequantized_max_rel_diff=float(((d1 - d2).abs().max() / d2.abs().max()).item()))
                except Exception as error:  # noqa: BLE001
                    emit(tag="error", rows=rows, piece="split", error=repr(error)[:300],
                         where=traceback.format_exc()[-700:].replace("\n", " | "))
    finally:
        torch.Tensor.is_npu = real_is_npu
    emit(tag="done")


if __name__ == "__main__":
    try:
        main()
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        emit(tag="crashed")
