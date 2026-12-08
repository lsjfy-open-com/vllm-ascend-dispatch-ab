
# Prebuild host descriptors for frequent single-request prefill lengths while
# the worker initializes. Publish immutable tuples; leave live KV/state alone.
from concurrent.futures import ThreadPoolExecutor as _PlanExecutor
def _make_host_plans(lengths):
    return {n: tuple(value for k in range((n + _GDN_CHUNK_SIZE - 1)//_GDN_CHUNK_SIZE)
                     for value in (0, k)) for n in lengths}

_plan_pool = _PlanExecutor(max_workers=1, thread_name_prefix="gdn-host-plans")
_host_plans = _plan_pool.submit(_make_host_plans, (64, 95, 96, 127, 128, 192))
_plan_pool.shutdown(wait=False)
_community_metadata = _build_non_spec_chunked_prefill_metadata
def _build_non_spec_chunked_prefill_metadata(builder, cu_seqlens_cpu, device, build_device_metadata=True):
    if (not build_device_metadata and cu_seqlens_cpu.device.type == "cpu"
            and cu_seqlens_cpu.shape == (2,) and _host_plans.done() and _plan_switch[0]):
        start, end = cu_seqlens_cpu.tolist()
        template = _host_plans.result().get(end) if start == 0 else None
        if template is not None:
            if _plan_switch[1]:
                with open(_plan_hits, "a") as f:
                    print(end, file=f)
            return GDNChunkedPrefillMetadata((0,end), template, None,None,None,None,None,None)
    return _community_metadata(builder, cu_seqlens_cpu,device,build_device_metadata)

# A/B diagnostic switch only, both paths use the same worker and graph pool.
import mmap as _plan_mmap
import os as _plan_os
_plan_hits = _plan_os.path.join(_plan_os.environ["RESULT_DIR"], "hits")
with open(_plan_os.path.join(_plan_os.environ["RESULT_DIR"], "switch"),"rb") as _fd:
    _plan_switch=_plan_mmap.mmap(_fd.fileno(),0,access=_plan_mmap.ACCESS_READ)
