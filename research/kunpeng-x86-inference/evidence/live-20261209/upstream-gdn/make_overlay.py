"""Build an overlay copy of vllm_ascend whose DeviceOperator.fla_gdn_prefill is the upstream-main version.
Usage: python3 make_overlay.py ORIGINAL_DIR UPSTREAM_FUNC_FILE OUT_DIR
The original tree is copied unchanged except device/device_op.py; line endings of the host file are kept.
"""
import pathlib
import shutil
import sys

orig, new_func, out = map(pathlib.Path, sys.argv[1:4])
if out.exists():
    shutil.rmtree(out)
shutil.copytree(orig, out, ignore=shutil.ignore_patterns("__pycache__"))
target = out / "device" / "device_op.py"
src = target.read_bytes()
start = src.index(b"    def fla_gdn_prefill(")
marker = b"        return output, final_state.transpose(-1, -2).contiguous()"
end = src.index(marker, start) + len(marker)
eol = b"\r\n" if b"\r\n" in src else b"\n"
new = new_func.read_text().replace("\r\n", "\n").rstrip("\n").replace("\n", eol.decode()).encode()
target.write_bytes(src[:start] + new + src[end:])
print("patched", target, "bytes", len(src), "->", target.stat().st_size)
