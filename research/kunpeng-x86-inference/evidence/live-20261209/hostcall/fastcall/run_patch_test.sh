#!/bin/bash
# Build the patched vllm_ascend overlay with a fake (no card) build of the extension and run test_patch.py.
# Usage (login shell): bash run_patch_test.sh
set -u
here=$(cd "$(dirname "$0")" && pwd)
export LD_LIBRARY_PATH="/data/kp1207/isa1208/py-pgo/lib:${LD_LIBRARY_PATH:-}"
PY=/data/kp1207/isa1208/py-pgo/bin/python3.12
O=$here/overlay
rm -rf "$O" && mkdir -p "$O"
cp -r /vllm-workspace/vllm-ascend/vllm_ascend "$O/"
find "$O" -name __pycache__ -type d -prune -exec rm -rf {} +
cp -r "$here/patch/after/vllm_ascend/." "$O/vllm_ascend/"
cd "$here"
cp fastcall.cpp "$O/"   # build reads the copy so the evidence tree stays the only source
cd "$O"
"$PY" - <<'PYEOF'
from pathlib import Path
from torch.utils.cpp_extension import load
(Path(".") / "build").mkdir(exist_ok=True)
load(name="_fastcall", sources=["fastcall.cpp"], build_directory="build", extra_cflags=["-DKP_FAKE_OPS"], verbose=False)
PYEOF
cp "$O/build/_fastcall.so" "$O/vllm_ascend/_fastcall.so"; rm -f "$O/fastcall.cpp"
cd /tmp && VLLM_ASCEND_W8A8_FASTCALL=1 PYTHONPATH="$O" taskset -c 144 "$PY" "$here/test_patch.py" 2>&1 | grep -E '^\{|rror' | cut -c1-900
