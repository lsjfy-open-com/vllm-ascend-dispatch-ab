"""No card: read the 27B's real quantization description the way sglang does when it builds a layer.

For the linear layers of one full-attention layer and one linear-attention layer, reports which scheme sglang picks
and whether it is the INT8 dynamic-quantized one that patches 0001 / 0004 / 0005 look for. Nothing is loaded from the
weight files and no model is built.

Run (Kunpeng, no card):   python nocard_modelslim_27b.py
"""
import json
import sys

sys.path.insert(0, "/data/kp1207/sglang/tests")
import mock_card  # noqa: E402

# Creating the real configuration patches a norm class by walking all loaded modules with hasattr; let that probe
# pass over the fake card library quietly (a real use of it still fails loudly below).
mock_card.ACL_PROBE_ERROR = ImportError
mock_card.install()
import torch  # noqa: E402

torch.set_num_threads(1)
import mock_mlp  # noqa: E402  (single-process environment)
from sglang.srt.layers.quantization.modelslim.modelslim import ModelSlimConfig  # noqa: E402
from sglang.srt.models import qwen3_5  # noqa: E402

PATH = "/data/models/Qwen3.8-27B-w8a8/quant_model_description.json"
detect = getattr(qwen3_5, "_npu_int8_dynamic_quant_format", None)
config = ModelSlimConfig.from_config(json.load(open(PATH)))
print("DESCRIPTION entries", len(config.quant_description), flush=True)
# The real loader hands the model class's fusion rules to the quantization config. Set NOCARD_MODEL_MAPPING=1 to
# do the same here; without it this check only exercises the built-in fallback rules.
import os  # noqa: E402

if os.environ.get("NOCARD_MODEL_MAPPING"):
    config.update_packed_modules_mapping(qwen3_5.Qwen3_5ForConditionalGeneration.packed_modules_mapping)
    print("MODEL_MAPPING applied:", sorted(config.packed_modules_mapping), flush=True)
LAYERS = ("linear_attn.in_proj_qkvz", "linear_attn.in_proj_ba", "linear_attn.out_proj",
          "self_attn.qkv_proj", "self_attn.o_proj", "mlp.gate_up_proj", "mlp.down_proj")
for layer_id in (0, 3):
    for name in LAYERS:
        prefix = f"model.layers.{layer_id}.{name}"
        try:
            prefixes = config._resolve_linear_quant_prefixes(prefix, output_sizes=None)
            scheme = config.get_linear_scheme(type("L", (), {"output_sizes": None})(), prefix)
            kernel = type(getattr(scheme, "kernel", None)).__name__
            print(f"LAYER {prefix} -> {prefixes} scheme={type(scheme).__name__ if scheme else None} "
                  f"kernel={kernel} dynamic={getattr(scheme, 'is_dynamic', None)} "
                  f"patched_detection={detect.__name__ if False else ''}", flush=True)
        except Exception as error:  # noqa: BLE001
            print(f"LAYER {prefix} -> ERROR {error!r}"[:400], flush=True)
for prefix in ("lm_head", "model.language_model.embed_tokens"):
    try:
        print(f"OTHER {prefix} -> {config._resolve_linear_quant_prefixes(prefix, output_sizes=None)} "
              f"description={config.quant_description.get(prefix + '.weight')}", flush=True)
    except Exception as error:  # noqa: BLE001
        print(f"OTHER {prefix} -> ERROR {error!r}"[:400], flush=True)
