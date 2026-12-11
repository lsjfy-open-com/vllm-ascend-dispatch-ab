"""No-card measurement of the per-step Python work in the scheduler that needs no model: batch snapshot, the two
per-request filters, and the per-request counters.

Everything runs on the Kunpeng CPU. `ScheduleBatch` objects are built directly (no model, no card): only the fields these
functions read are filled in.

Run (Kunpeng):   python bench_step_python.py > step-python-ARM.jsonl
"""
import json
import statistics
import time
from array import array

import torch

from sglang.srt.managers.req import Req
from sglang.srt.managers.schedule_batch import ScheduleBatch
from sglang.srt.sampling.sampling_params import SamplingParams


def make_batch(bs):
    b = object.__new__(ScheduleBatch)
    reqs = [
        Req(rid=str(i), origin_input_text="", origin_input_ids=array("q", range(64)), sampling_params=SamplingParams())
        for i in range(bs)
    ]
    for r in reqs:
        r.finished_reason = None
    b.reqs = reqs
    b.seq_lens = torch.full((bs,), 64, dtype=torch.int64)
    b.seq_lens_cpu = torch.full((bs,), 64, dtype=torch.int64)
    b.input_ids = torch.zeros((bs,), dtype=torch.int64)
    b.out_cache_loc = None
    b.output_ids = []
    b.extend_lens = None
    b.prefix_lens = None
    b.req_pool_indices = torch.arange(bs)
    b.req_pool_indices_cpu = None
    b.spec_algorithm = None
    b.forward_mode = None
    b.decoding_reqs = None
    b.launched_reqs = None
    b.chunked_req = None
    b.is_prefill_only = False
    b.spec_info = None
    b.mamba_track_indices = None
    b.mamba_track_buffer_indices = None
    b.mamba_track_mask = None
    b.mamba_track_seqlens = None
    b.mamba_track_seqlens_cpu = None
    b.mamba_prefill_track_mask_cpu = None
    b.mamba_track_mask_cpu = None
    b.mamba_track_mask_next_cpu = None
    b.mamba_decode_batch_idx_cpu = None
    b.mamba_lazy_spec_track_positions_cpu = None
    b.mamba_cow_src_indices = None
    b.mamba_cow_dst_indices = None
    b.mamba_clear_indices = None
    b.return_logprob = False
    b.has_grammar = False
    b.has_bidir_reqs = False
    return b


def timeit(fn, n=2000):
    ts = []
    for _ in range(n):
        t = time.perf_counter()
        fn()
        ts.append((time.perf_counter() - t) * 1e6)
    return round(statistics.median(ts), 2), round(min(ts), 2)


def main():
    print(json.dumps({"tag": "env", "torch": torch.__version__}))
    for bs in (1, 8, 32, 128):
        b = make_batch(bs)
        items = {
            "batch_copy (snapshot per step)": b.copy,
            "filter_batch (nothing finished)": b.filter_batch,
            "per-request counter += 1": lambda: [setattr(r, "decode_batch_idx", r.decode_batch_idx + 1) for r in b.reqs],
            "seq_lens + 1 (cpu tensor)": lambda: b.seq_lens_cpu + 1,
        }
        for name, fn in items.items():
            try:
                med, lo = timeit(fn)
                print(json.dumps({"tag": "step_python", "bs": bs, "item": name, "us_median": med, "us_min": lo}))
            except Exception as e:  # noqa: BLE001
                print(json.dumps({"tag": "step_python", "bs": bs, "item": name, "error": repr(e)[:200]}))


if __name__ == "__main__":
    main()
