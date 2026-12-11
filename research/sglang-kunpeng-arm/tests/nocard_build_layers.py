"""No card: do both decoder-layer types of Qwen3.5 build under this code tree?

Builds one linear-attention layer and one full-attention layer, for the unquantized 4B configuration and for the
INT8 dynamic-quantized 27B configuration (real configuration and quantization description, random weights: nothing
is loaded from the weight files). Reports the element count and, for the quantized model, whether the projections
were recognized as INT8 dynamic-quantized and whether the two Ascend fusion switches are on.

The earlier tests of patches 0001 and 0004 exercised single functions and single modules but never built a whole
decoder layer, which is how two defects went unnoticed (fixed by patches 0007 and 0008).

Run once per code tree (Kunpeng, no card):
    MOCK_LABEL=main    python nocard_build_layers.py     (with src-main on the path)
    MOCK_LABEL=patched python nocard_build_layers.py     (with src-patched on the path)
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
from sglang.srt.configs.qwen3_5 import Qwen3_5TextConfig  # noqa: E402
from sglang.srt.layers.layer_boundary.factories import layer_stack  # noqa: E402
from sglang.srt.layers.quantization.modelslim.modelslim import ModelSlimConfig  # noqa: E402
from sglang.srt.models import qwen3_5  # noqa: E402

LABEL = os.environ.get("MOCK_LABEL", "?")
DYNAMIC = "NPUW8A8Int8DynamicLinearMethod"


def emit(**kw):
    print("BUILD " + json.dumps(kw, default=str), flush=True)


def dynamic(module):
    candidates = (getattr(module, "quant_method", None), getattr(getattr(module, "quant_method", None), "kernel", None),
                  getattr(getattr(module, "scheme", None), "kernel", None))
    return any(c is not None and type(c).__name__ == DYNAMIC for c in candidates)


def main():
    from sglang.srt.layers.layer_boundary.residual import add_norm

    emit(tag="tree", label=LABEL, has_patch_0001=add_norm.NPU_INT8_DYNAMIC_QUANT_FORMAT if hasattr(add_norm, "NPU_INT8_DYNAMIC_QUANT_FORMAT") else "")
    cases = [
        ("4B unquantized", mock_mlp.CFG, None),
        ("27B w8a8", json.load(open("/data/models/Qwen3.8-27B-w8a8/config.json"))["text_config"],
         ModelSlimConfig.from_config(json.load(open("/data/models/Qwen3.8-27B-w8a8/quant_model_description.json")))),
    ]
    for case, text_config, quant in cases:
        config = Qwen3_5TextConfig(**text_config)
        for layer_id in (0, config.full_attention_interval - 1, config.full_attention_interval):
            if layer_id >= config.num_hidden_layers:
                continue
            kind = config.layers_block_type[layer_id]
            cls = qwen3_5.ALL_DECODER_LAYER_TYPES[kind]
            prefix = f"model.layers.{layer_id}." + ("self_attn" if kind == "attention" else "linear_attn")
            torch.manual_seed(0)
            torch.set_default_dtype(torch.bfloat16)
            try:
                with layer_stack():
                    layer = cls(config=config, layer_id=layer_id, quant_config=quant, prefix=prefix)
                torch.set_default_dtype(torch.float32)
                projections = {n: dynamic(m) for n, m in layer.named_modules() if n.endswith(("qkv_proj", "o_proj", "in_proj_qkvz", "in_proj_ba", "out_proj", "gate_up_proj", "down_proj"))}
                emit(tag="built", case=case, layer_id=layer_id, kind=kind,
                     parameters=sum(p.numel() for p in layer.parameters()),
                     attn_format=getattr(layer, "attn_quant_format", ""), ffn_format=getattr(layer, "ffn_quant_format", ""),
                     mlp_fusion=getattr(getattr(layer, "mlp", None), "_enable_silu_int8_quant_fusion", False),
                     projections_dynamic=projections)
            except Exception as error:  # noqa: BLE001
                torch.set_default_dtype(torch.float32)
                emit(tag="failed", case=case, layer_id=layer_id, kind=kind, error=repr(error)[:300],
                     where=traceback.format_exc()[-600:].replace("\n", " | "))
    emit(tag="done")


if __name__ == "__main__":
    try:
        main()
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        emit(tag="crashed")
