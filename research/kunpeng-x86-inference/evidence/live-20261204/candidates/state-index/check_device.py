"""Run separately under each ARM/x86 baseline and candidate serving environment."""
import hashlib
import itertools
import json
from pathlib import Path

import torch
import torch_npu
from vllm_ascend.ops.triton.mamba import state_index


def check(padded, count, index_dtype):
    # Keep padding and untouched cache rows observable after scatter.
    width = 20 if padded else 16
    backing = torch.arange(8 * width, dtype=torch.float32).reshape(8, width)
    state_backing = backing.to("npu")
    state = state_backing[:, :16].view(8, 4, 4)
    ids = torch.tensor([6, 0, 2, 0, 5, 0], dtype=index_dtype)[:2 * count:2]
    device_ids = torch.tensor([6, 0, 2, 0, 5, 0], dtype=index_dtype, device="npu")[:2 * count:2]
    mask = torch.tensor([True, False, True])[:count]
    gathered = state_index.gather_ssm_states(state, device_ids, mask.to("npu"), output_dtype=torch.bfloat16)
    expected = backing[ids.long(), :16].reshape(count, 4, 4).to(torch.bfloat16)
    expected[~mask] = 0
    assert gathered.shape == expected.shape and gathered.dtype == expected.dtype
    assert torch.equal(gathered.cpu(), expected)
    source = -torch.arange(count * width, dtype=torch.float32).reshape(count, width)
    source_device = source.to("npu")[:, :16].reshape(count, 4, 4)
    state_index.scatter_ssm_states_(state, device_ids, source_device)
    backing[ids.long(), :16] = source[:, :16]
    assert torch.equal(state_backing.cpu(), backing)


if __name__ == "__main__":
    path = Path(state_index.__file__)
    cases = list(itertools.product((False, True), (0, 1, 3), (torch.int32, torch.int64)))
    for args in cases:
        check(*args)
    print(json.dumps({"passed": len(cases), "source": str(path),
                      "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                      "torch": torch.__version__, "torch_npu": torch_npu.__version__}))
