# Copyright (c) 2026 Huawei Technologies Co., Ltd.
# SPDX-License-Identifier: Apache-2.0
"""Pre-resolved C++ entry points for the two operators of a w8a8 quantized linear layer.

``torch_npu.npu_dynamic_quant(x, dst_type=...)`` and ``torch_npu.npu_quant_matmul(...)`` are custom operators:
on every call the generic path looks the operator up, parses its schema and converts each argument.
On a Kunpeng 920 host that fixed cost is about 24 us per quantized linear layer, against about 5 us when the
same operators are called from C++ through handles that were resolved once. The operators and the arguments
they receive are unchanged (``hostcall/fastcall/verify_fastcall.py`` records both and compares them).

Opt-in with ``VLLM_ASCEND_W8A8_FASTCALL=1``. Anything missing (the extension, an operator whose schema does not
match the one this was built for) leaves ``ext`` at ``None`` and the generic path in use.
"""

import os

_ext = None


def _load():
    global _ext
    if os.environ.get("VLLM_ASCEND_W8A8_FASTCALL", "0") != "1":
        return
    try:
        import torch_npu  # noqa: F401  (registers the npu:: operators the handles point to)

        from vllm_ascend import _fastcall as ext

        ext.init_handles()
    except Exception:
        _ext = None
    else:
        _ext = ext


_load()
