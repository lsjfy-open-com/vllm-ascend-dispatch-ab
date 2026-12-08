"""Fetch vLLM-Ascend / vLLM model-forward sources for the 0.30.0 release and the latest main."""
import hashlib
import json
import sys
import time
import urllib.request
from pathlib import Path

REFS = {
    "v0.30.0": ("vllm-project/vllm-ascend/c09d3e20b9c45c80b34ae3781440d90904a44023",
                "vllm-project/vllm/ced6857afa0ea7b2e3f0846a62e1394e90f15607"),
    "latest": ("vllm-project/vllm-ascend/main", "vllm-project/vllm/main"),
}
ASCEND_FILES = [
    "vllm_ascend/worker/model_runner_v1.py",
    "vllm_ascend/ops/gdn.py",
    "vllm_ascend/device/device_op.py",
    "vllm_ascend/attention/attention_v1.py",
    "vllm_ascend/ops/layernorm.py",
    "vllm_ascend/ops/linear.py",
    "vllm_ascend/ops/triton/mamba/state_index.py",
    "vllm_ascend/ops/triton/fused_gdn_gating.py",
    "vllm_ascend/ops/triton/layernorm_gated.py",
    "vllm_ascend/compilation/acl_graph.py",
    "vllm_ascend/compilation/compiler_interface.py",
]
VLLM_FILES = [
    "vllm/model_executor/models/qwen3_5.py",
    "vllm/model_executor/models/qwen3_next.py",
    "vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py",
    "vllm/model_executor/layers/attention/attention.py",
    "vllm/compilation/decorators.py",
    "vllm/compilation/backends.py",
    "vllm/compilation/breakable_cudagraph.py",
]


def get(url: str) -> bytes:
    for attempt in range(4):
        try:
            with urllib.request.urlopen(url, timeout=30) as r:
                return r.read()
        except Exception as e:  # noqa: BLE001
            err = e
            time.sleep(2)
    raise RuntimeError(f"{url}: {err}")


def main(out: Path) -> int:
    for label, (ascend, vllm) in REFS.items():
        manifest_path = out / label / "SOURCES.json"
        manifest = json.loads(manifest_path.read_text()) if manifest_path.exists() else {}
        for repo, files in ((ascend, ASCEND_FILES), (vllm, VLLM_FILES)):
            for f in files:
                name = f
                dest = out / label / name
                url = f"https://raw.githubusercontent.com/{repo}/{f}"
                try:
                    data = get(url)
                except RuntimeError as e:
                    print("MISS", label, f, e, file=sys.stderr)
                    continue
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(data)
                manifest[name] = {"url": url, "sha256": hashlib.sha256(data).hexdigest(),
                                  "lines": data.count(b"\n")}
                print("ok", label, data.count(b"\n"), name)
        manifest_path.parent.mkdir(parents=True, exist_ok=True)
        manifest_path.write_text(json.dumps(manifest, indent=1, sort_keys=True) + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(main(Path(sys.argv[1])))
