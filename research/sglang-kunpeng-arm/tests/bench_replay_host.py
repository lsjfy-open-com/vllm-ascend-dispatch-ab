"""No-card measurement of the host-side hand-off in one decode-step graph replay on Ascend.

`replay_with_input_update` hands `graph.update` to a one-worker thread pool, waits for its future, then creates a new
device event. Neither needs the device to be measured as a lower bound: what is timed here is the thread hand-off and
the object creation, with nothing else in the worker.

Run (Kunpeng):   python bench_replay_host.py
"""
import json
import statistics
import time
from concurrent.futures import ThreadPoolExecutor

import torch
import torch_npu

import nocard_prelude  # noqa: F401

executor = ThreadPoolExecutor(max_workers=1)


def timeit(fn, n=3000, repeat=5):
    meds = []
    for _ in range(repeat):
        ts = []
        for _ in range(n):
            t = time.perf_counter()
            fn()
            ts.append((time.perf_counter() - t) * 1e6)
        meds.append(statistics.median(ts))
    return round(min(meds), 1), round(statistics.median(meds), 1)


def emit(item, **kw):
    print(json.dumps({"tag": "replay_host", "item": item, **kw}))


def main():
    emit("env", torch=torch.__version__, note="CPU only; a lower bound on the host cost, the device work is not included")
    lo, med = timeit(lambda: None)
    emit("direct call of an empty function", us_min=lo, us_median=med)
    lo, med = timeit(lambda: executor.submit(lambda: None).result())
    emit("thread-pool round trip of an empty function (what the replay does per step)", us_min=lo, us_median=med)
    x = torch.zeros(64, dtype=torch.int32)
    lo, med = timeit(lambda: x.add_(1))
    emit("direct call: add 1 to a 64-element tensor", us_min=lo, us_median=med)
    lo, med = timeit(lambda: executor.submit(x.add_, 1).result())
    emit("thread-pool round trip: same add", us_min=lo, us_median=med)
    try:
        ev = torch_npu.npu.Event()
        lo, med = timeit(lambda: torch_npu.npu.Event())
        emit("create a device event", us_min=lo, us_median=med, created="yes")
        lo, med = timeit(lambda: ev.record())
        emit("record an existing device event", us_min=lo, us_median=med)
    except Exception as e:  # noqa: BLE001
        emit("create a device event", error=repr(e)[:160])
    executor.shutdown()


if __name__ == "__main__":
    main()
