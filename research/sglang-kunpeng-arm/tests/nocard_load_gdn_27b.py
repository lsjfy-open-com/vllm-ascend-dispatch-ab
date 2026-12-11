"""No card: do the 27B's split input projections of a linear-attention layer load into sglang's merged layers correctly?

Builds sglang's real `Qwen3_5GatedDeltaNet` for layer 0 from the real configuration and the real quantization
description, then feeds the real checkpoint tensors of layer 0 (weights, scales, offsets of in_proj_qkv, in_proj_z,
in_proj_b, in_proj_a and out_proj) through the same parameter loaders the model's `load_weights` uses. Finally
compares the merged parameters with the checkpoint tensors piece by piece, and runs the two projections once on the
stand-in card.

Only a few tensors of one layer are read from the weight files; the model is not run.

Run (Kunpeng, no card):   python nocard_load_gdn_27b.py
"""
import json
import sys
import traceback

sys.path.insert(0, "/data/kp1207/sglang/tests")
import mock_card  # noqa: E402

mock_card.ACL_PROBE_ERROR = ImportError  # the quantization config patches a class by probing every loaded module
mock_card.install()
import torch  # noqa: E402

torch.set_num_threads(1)
import mock_mlp  # noqa: E402  (single-process environment)
from safetensors import safe_open  # noqa: E402

from sglang.srt.configs.qwen3_5 import Qwen3_5TextConfig  # noqa: E402
from sglang.srt.layers.quantization.modelslim.modelslim import ModelSlimConfig  # noqa: E402
from sglang.srt.models.qwen3_5 import Qwen3_5GatedDeltaNet  # noqa: E402

ROOT = "/data/models/Qwen3.8-27B-w8a8/"
LAYER = "layers.0.linear_attn."
# The same table the model's load_weights uses for these layers.
STACKED = [("in_proj_qkvz.", "in_proj_qkv.", (0, 1, 2)), ("in_proj_qkvz.", "in_proj_z.", 3),
           ("in_proj_ba.", "in_proj_b.", 0), ("in_proj_ba.", "in_proj_a.", 1)]
FILES = {}


def emit(**kw):
    print("GDNLOAD " + json.dumps(kw, default=str), flush=True)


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
        x = torch.randn(2, gdn.hidden_size).to(torch.bfloat16)
        with torch.inference_mode(), mock_card.begin(record_pass=True):
            out_qkvz, _ = gdn.in_proj_qkvz(x)
            out_ba, _ = gdn.in_proj_ba(x)
        emit(tag="forward", qkvz=list(out_qkvz.shape), ba=list(out_ba.shape), card_calls=len(mock_card.trace),
             steps=[f"{kind}:{name}" for kind, name, _, _ in mock_card.trace][:8])
    except Exception as error:  # noqa: BLE001
        emit(tag="error", where="forward", error=repr(error)[:300])
    finally:
        torch.Tensor.is_npu = real_is_npu
    emit(tag="done")


if __name__ == "__main__":
    try:
        main()
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        emit(tag="crashed")
