"""No-card measurement of the pure-Python prefix-cache tree on Kunpeng: an upper bound on what a Rust tree could save.

The Rust tree core is not used on Ascend (see tree_core_registry.py). To know whether enabling it is worth any work, this
times the Python tree core itself on CPU tensors with the same calls one scheduler step makes: match a request's prefix,
lock it, insert the new tokens, unlock. No card: the times are host-only lower bounds; the call counts are exact.

Run (Kunpeng):   python bench_tree_core.py
"""
import json
import random
import statistics
import time
from types import SimpleNamespace

import torch

import nocard_prelude  # noqa: F401

from sglang.srt.mem_cache.base_prefix_cache import (
    DecLockRefParams,
    InsertParams,
    MatchPrefixParams,
)
from sglang.srt.mem_cache.cache_init_params import CacheInitParams
from sglang.srt.mem_cache.radix_cache import RadixKey
from sglang.test.tree_slots import slot_of, tree_slots_of
from sglang.srt.mem_cache.unified_cache.component_type import ComponentType
from sglang.srt.mem_cache.unified_cache.components.full import FullComponent
from sglang.srt.mem_cache.unified_cache.unified_tree_core import UnifiedTreeCore

PAGE = 128
random.seed(0)


def make(page_size):
    params = CacheInitParams(
        disable=False,
        req_to_token_pool=None,
        token_to_kv_pool_allocator=None,
        page_size=page_size,
        tree_slots=tree_slots_of((ComponentType.FULL,)),
    )
    cache = SimpleNamespace(enable_session_radix_cache=False)
    return UnifiedTreeCore(
        params,
        {ComponentType.FULL: FullComponent(cache, params, slot_of(params, ComponentType.FULL))},
    )


def insert(core, ids):
    step = core.begin_insert(InsertParams(key=RadixKey(ids), value=torch.arange(len(ids), dtype=torch.int64)))
    while step.result is None:
        step = core.resume_insert()
    core.end_insert()


def main():
    for page_size in (1, 128):
        core = make(page_size)
        n = 64 // page_size  # tokens per request, counted in pages when the page is larger
        # A tree with a shared system prompt and 512 distinct continuations.
        prompt = [1000 + t for t in range(n)]
        for i in range(512):
            insert(core, prompt + [10_000 + i * 200 + t for t in range(n)])
        out = {"tag": "tree_core", "page_size": page_size, "tokens_per_request": 64}
        for bs in (1, 8, 32):
            state = {"n": 0}

            def one_step():
                for i in range(bs):
                    i = (state["n"] + i) % 512
                    hit = core.match_prefix(MatchPrefixParams(key=RadixKey(prompt + [10_000 + i * 200 + t for t in range(n // 2)])))
                    node = hit.last_device_node if hit.last_device_node is not None else hit.last_host_node
                    core.inc_lock_ref(node)
                    insert(core, prompt + [10_000 + i * 200 + t for t in range(n)])
                    core.dec_lock_ref(node, DecLockRefParams(node_id=node))
                state["n"] += bs

            for _ in range(30):
                one_step()
            ts = []
            for _ in range(200):
                t = time.perf_counter()
                one_step()
                ts.append((time.perf_counter() - t) * 1e6)
            out[f"step_us_median_bs{bs}"] = round(statistics.median(ts), 1)
            out[f"per_request_us_median_bs{bs}"] = round(statistics.median(ts) / bs, 1)
        print(json.dumps(out))


if __name__ == "__main__":
    main()
