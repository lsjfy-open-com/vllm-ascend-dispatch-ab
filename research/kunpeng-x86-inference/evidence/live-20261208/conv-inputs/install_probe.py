from pathlib import Path

path = Path("vllm_ascend/ops/gdn.py")
source = path.read_text()
marker = "                    mixed_qkv_non_spec_output = causal_conv1d_fn("
assert source.count(marker) == 2
helper = '''
_layout_seen = set()

def _record_conv_layout(x, weight, bias, state):
    import json
    import os
    from pathlib import Path
    values = {name: (list(t.shape), list(t.stride()), t.storage_offset(),
                     t.is_contiguous(), str(t.dtype))
              for name, t in (("x", x), ("weight", weight), ("bias", bias), ("state", state))
              if t is not None}
    key = repr(values)
    if key in _layout_seen or len(_layout_seen) >= 128:
        return
    _layout_seen.add(key)
    maps = Path("/proc/self/maps").read_text().splitlines()
    libs = sorted({line.split()[-1] for line in maps if any(
        lib in line for lib in ("libcust_opapi", "libfla_npu", "libnnopbase"))})
    with open(os.environ["CONV_LAYOUT_OUTPUT"], "a") as fd:
        fd.write(json.dumps(dict(pid=os.getpid(), tensors=values, libs=libs)) + "\\n")

'''
anchor = "from torch import nn"
path.write_text(source.replace(anchor, helper + anchor).replace(
    marker, "                    _record_conv_layout(mixed_qkv_non_spec, conv_weights_T, self.conv1d.bias, self_kv_cache[0])\n" + marker))
