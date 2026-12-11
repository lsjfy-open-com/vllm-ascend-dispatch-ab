"""On a card: for one decode step, is the host the bottleneck or the card? And how many calls does one step send?

Reuses sglang's own single-batch benchmark (`sglang.benchmark.one_batch`), so the model, the batch and the sampling
are what a real run uses. Around each decode step it records two durations:
  - issue: how long the call that builds and launches the step took to return, before waiting for the card. When the
    host is the bottleneck this is most of the step. The input-processing step is timed the same way and reported
    with "step": "input_processing" (it decides the first-token latency);
  - wait: how long the following device synchronization blocked, i.e. the time the host spent waiting for the card.
            When the card is the bottleneck this is most of the step.
The first decode step and the input-processing step of every run are excluded from the timing statistics: during
them, calls sent to the card are counted three ways (all on the same, untimed step):
  - torch_npu_calls: every torch_npu function is wrapped (what earlier versions of this script counted);
  - triton_launches: Triton kernel launches, counted around Triton's launch entry (JITFunction.run);
  - npu_ops_seen_by_dispatch: operators reached through torch.ops.npu directly, counted with a dispatch mode. Set
    HOSTCARD_NO_DISPATCH=1 if that mode does not work together with torch_npu: the step then stops with an error.
  Counting slows the input-processing step down, so its time is not readable on that run: run again with
  HOSTCARD_NO_COUNT=1 to time it without counting.
  HOSTCARD_TIME=1 (with HOSTCARD_NO_COUNT=1) also times, during that step, every Ascend-operator call and Triton
  launch: the "time" line gives the seconds inside them and per-call averages; issue time minus that is everything
  else (the framework's own Python code and ordinary torch operations).
  HOSTCARD_CPROFILE=<directory> writes a per-function profile of each input-processing step to
  <directory>/extend-<n>.prof (read it with pstats); the profiled step is slower than a normal one.
  HOSTCARD_TORCH_PROF=<directory> writes torch's own per-operator record of each input-processing step (every
  operator torch dispatched, with the host time spent in each) to <directory>/extend-<n>.txt.
  HOSTCARD_LINETRACE=file.py:function,... (e.g. ascend_backend.py:init_forward_metadata) prints, for each listed
  function, its 30 slowest lines ("line_time" lines).
The counted step runs slower than a normal one; never read its issue or wait time.

Run it twice, once without and once with the decode graph, and compare:
  python card_host_or_device.py --model-path <model> --batch-size 1 4 --input-len 64 --output-len 16 --disable-decode-cuda-graph
  python card_host_or_device.py --model-path <model> --batch-size 1 4 --input-len 64 --output-len 16
Lines starting with HOSTCARD are the results (JSON); everything else is sglang's own log.
"""
import collections
import json
import os
import statistics
import sys
import time

from sglang.benchmark import one_batch as ob


if os.environ.get("HOSTCARD_SEED"):
    # Fix the random input tokens (sglang's benchmark draws them with numpy) so that two runs can be compared
    # token by token. Opt in with HOSTCARD_SEED=<integer>.
    import numpy as np

    _orig_prepare = ob.prepare_synthetic_inputs_for_latency_test

    def _seeded_prepare(*args, **kwargs):
        np.random.seed(int(os.environ["HOSTCARD_SEED"]))
        return _orig_prepare(*args, **kwargs)

    ob.prepare_synthetic_inputs_for_latency_test = _seeded_prepare

DECODE = []  # (batch_size, issue, wait, counted)
STATE = {"first": False, "counted": False, "issue": None}
COUNT = collections.Counter()
TRITON = collections.Counter()
DIRECT = collections.Counter()
ORIGINALS = {}
ORIGINAL_TRITON_RUN = None


try:
    from torch.utils._python_dispatch import TorchDispatchMode
except Exception:  # pragma: no cover - the count through the dispatcher is optional
    TorchDispatchMode = None

if TorchDispatchMode is not None:
    class _NpuOpCounter(TorchDispatchMode):
        """Counts the operators dispatched under it: those of the "npu" namespace by name."""

        def __torch_dispatch__(self, func, types, args=(), kwargs=None):
            name = getattr(getattr(func, "overloadpacket", None), "name", str(func))
            if getattr(func, "namespace", "") == "npu" or name.startswith("npu_"):
                DIRECT[name] += 1
            return func(*args, **(kwargs or {}))
else:
    class _NpuOpCounter:  # counts nothing
        def __enter__(self):
            return self

        def __exit__(self, *exc):
            return False


def _counted_report(**kw):
    report = dict(tag="count", torch_npu_calls=sum(COUNT.values()), torch_npu_by_operator=COUNT.most_common(12),
                  triton_launches=sum(TRITON.values()), triton_by_kernel=TRITON.most_common(12),
                  npu_ops_seen_by_dispatch=sum(DIRECT.values()), dispatch_by_operator=DIRECT.most_common(12),
                  note="one untimed step; the three counts overlap (a torch_npu function calls the operator of the same "
                       "name through the dispatcher), so do not add them up; ordinary operators on device tensors "
                       "(copies, concatenations, elementwise) are not counted")
    report.update(kw)
    emit(**report)


def emit(**kw):
    print("HOSTCARD " + json.dumps(kw, default=str), flush=True)


def _install_counters():
    import torch_npu

    for name, value in vars(torch_npu).items():
        if name.startswith("npu_") and callable(value) and name not in ORIGINALS:
            ORIGINALS[name] = value

    def wrap(name):
        def counted(*args, **kwargs):
            COUNT[name] += 1
            return ORIGINALS[name](*args, **kwargs)
        return counted

    for name in ORIGINALS:
        setattr(torch_npu, name, wrap(name))

    # Triton kernels: every launch goes through JITFunction.run (grid and warmup are keyword-only in Triton 3.x).
    global ORIGINAL_TRITON_RUN
    from triton.runtime.jit import JITFunction

    ORIGINAL_TRITON_RUN = JITFunction.run

    def counted_run(self, *args, grid=None, warmup=False, **kwargs):
        if not warmup:
            TRITON[getattr(getattr(self, "fn", None), "__name__", "kernel")] += 1
        return ORIGINAL_TRITON_RUN(self, *args, grid=grid, warmup=warmup, **kwargs)

    JITFunction.run = counted_run


REAL = {}  # the untimed functions and operators, recorded once; the timers are installed and removed once per step
TIME = collections.defaultdict(float)  # outermost timed call, by name -> seconds spent inside it
TIME_N = collections.Counter()
TIMED = {"depth": 0, "ops": {}}


def _timed(name, fn):
    def call(*args, **kwargs):
        TIMED["depth"] += 1
        t0 = time.perf_counter()
        try:
            return fn(*args, **kwargs)
        finally:
            TIMED["depth"] -= 1
            if TIMED["depth"] == 0:  # count the outermost call only: a torch_npu function calls the operator of the same name
                TIME[name] += time.perf_counter() - t0
                TIME_N[name] += 1
    return call


def _install_timers():
    """Opt in with HOSTCARD_TIME=1 (together with HOSTCARD_NO_COUNT=1): time every call to an Ascend operator (through
    a torch_npu function or through torch.ops.npu) and every Triton kernel launch during the input-processing step.
    Unlike the dispatch mode this adds one small Python wrapper per call, so the step keeps roughly its real length."""
    import torch
    import torch_npu
    from triton.runtime.jit import JITFunction

    global ORIGINAL_TRITON_RUN
    for name, value in vars(torch_npu).items():
        if name.startswith("npu_") and callable(value) and name not in TIMED.get("installed", ()):
            REAL.setdefault(name, value)
            setattr(torch_npu, name, _timed("torch_npu." + name, value))
    ops = torch.ops.npu
    # The namespace only holds the operators that were already used; touch the ones this model uses so that the very
    # first step is timed too.
    for name in ("npu_dynamic_quant", "npu_quant_matmul", "npu_add_rms_norm", "npu_swiglu", "causal_conv1d",
                 "chunk_gated_delta_rule", "npu_fusion_attention_v3", "npu_gemma_rms_norm", "npu_fused_sigmoid_mul",
                 "split_qkvgate_gemma_rmsnorm_rope"):
        try:
            getattr(ops, name)
        except AttributeError:  # a name this torch_npu build does not have
            pass
    for name, value in list(vars(ops).items()):
        if callable(value) and not name.startswith("_") and name not in TIMED.get("ops_installed", ()):
            TIMED.setdefault("real_ops", {})[name] = value
            TIMED["ops"][name] = value
            setattr(ops, name, _timed("torch.ops.npu." + name, value))
    ORIGINAL_TRITON_RUN = JITFunction.run
    setattr(JITFunction, "run", _timed("triton", ORIGINAL_TRITON_RUN))


def _remove_timers():
    import torch
    import torch_npu
    from triton.runtime.jit import JITFunction

    for name, value in REAL.items():
        setattr(torch_npu, name, value)
    for name, value in TIMED.get("real_ops", {}).items():
        setattr(torch.ops.npu, name, value)
    setattr(JITFunction, "run", ORIGINAL_TRITON_RUN)
    TIMED["ops"].clear()


def _timed_report(**kw):
    inside = sum(TIME.values())
    report = dict(tag="time", timed_calls=sum(TIME_N.values()), seconds_inside_calls=round(inside, 4),
                  seconds_per_call={k: [TIME_N[k], round(TIME[k] / TIME_N[k] * 1e6, 1), round(TIME[k], 4)]
                                    for k in sorted(TIME, key=TIME.get, reverse=True)[:16]},
                  note="seconds inside the outermost Ascend-operator call or Triton launch, host time; the operator's "
                       "device work is not waited for")
    report.update(kw)
    emit(**report)
    TIME.clear()
    TIME_N.clear()


LINE = collections.Counter()  # (file name, function, line) -> seconds, from one line of the function to the next
LINE_N = collections.Counter()
LINE_LAST = {}
LINE_TARGETS = {}
frame_path = {}


def _line_targets():
    """HOSTCARD_LINETRACE=file.py:func,file.py:func: time each line of these functions during the step. A line's time
    runs from it starting to the function reaching its next line, so it includes the functions and operators that the
    line calls; use it to find the line that holds the time, then the operator record to see what the line called."""
    for item in os.environ["HOSTCARD_LINETRACE"].split(","):
        f, name = item.split(":")
        LINE_TARGETS[(f, name)] = f


def _line_local(frame, event, arg):
    t = time.perf_counter()
    if frame in LINE_LAST:
        line = LINE_LAST[frame][0]
        key = (frame.f_code.co_filename.rsplit("/", 1)[-1], frame.f_code.co_name, line)
        frame_path[key] = frame.f_code.co_filename
        LINE[key] += t - LINE_LAST[frame][1]
        LINE_N[key] += 1
    if event == "line":
        LINE_LAST[frame] = (frame.f_lineno, t)
        return _line_local
    LINE_LAST.pop(frame, None)
    return None


def _line_global(frame, event, arg):
    if event == "call" and (frame.f_code.co_filename.rsplit("/", 1)[-1], frame.f_code.co_name) in LINE_TARGETS:
        LINE_LAST[frame] = (frame.f_lineno, time.perf_counter())
        return _line_local
    return None


def _line_report(**kw):
    import linecache

    total = sum(LINE.values())
    rows = []
    for key, sec in LINE.most_common(30):
        file, func, line = key
        src = frame_path.get(key)
        rows.append([file, func, line, round(sec * 1e3, 2), LINE_N[key], linecache.getline(src or file, line).strip()[:110]])
    report = dict(tag="line_time", seconds_in_listed_functions=round(total, 4), rows=rows,
                  note="ms per line = time from this line starting to the function reaching its next line, including what the line calls")
    report.update(kw)
    emit(**report)
    LINE.clear()
    LINE_N.clear()
    LINE_LAST.clear()
    frame_path.clear()


def _remove_counters():
    import torch_npu

    for name, value in ORIGINALS.items():
        setattr(torch_npu, name, value)
    if ORIGINAL_TRITON_RUN is not None:
        from triton.runtime.jit import JITFunction

        JITFunction.run = ORIGINAL_TRITON_RUN


def _install_presync():
    """HOSTCARD_PRESYNC=1: wait for the card explicitly before each call of the attention backend's
    init_forward_metadata during the input-processing step, and time that wait and the call separately.
    =0: time the call only. If the call is still slow after the explicit wait, the wait was not for earlier card
    work but the cost of fetching a value from the card itself."""
    import importlib

    import torch

    mod = importlib.import_module("sglang.srt.hardware_backend.npu.attention.ascend_backend")
    cls = mod.AscendAttnBackend
    if getattr(cls.init_forward_metadata, "_hostcard_presync", False):
        return
    orig = cls.init_forward_metadata
    mode = os.environ["HOSTCARD_PRESYNC"]

    def wrapped(self, forward_batch, *args, **kwargs):
        if not STATE.get("in_extend"):
            return orig(self, forward_batch, *args, **kwargs)
        t0 = time.perf_counter()
        if mode == "1":
            torch.npu.synchronize()
        t1 = time.perf_counter()
        out = orig(self, forward_batch, *args, **kwargs)
        t2 = time.perf_counter()
        emit(tag="presync", mode=mode, since_step_start_ms=round((t0 - STATE["t0"]) * 1e3, 3),
             explicit_wait_ms=round((t1 - t0) * 1e3, 3), init_forward_metadata_ms=round((t2 - t1) * 1e3, 3))
        return out

    wrapped._hostcard_presync = True
    cls.init_forward_metadata = wrapped


EARLY = {"log": None, "ops": [], "triton": [], "waits": [], "base_run": None}


def _install_early_ops():
    """HOSTCARD_PRESYNC=early: list every operator issued from the start of the input-processing step until the
    attention backend's init_forward_metadata is first entered, then wait for the card and report how long that
    wait is. Shows which card work the host waits for inside init_forward_metadata."""
    import importlib

    import torch
    from torch.utils._python_dispatch import TorchDispatchMode

    mod = importlib.import_module("sglang.srt.hardware_backend.npu.attention.ascend_backend")
    cls = mod.AscendAttnBackend
    if getattr(cls.init_forward_metadata, "_hostcard_early", False):
        return
    orig = cls.init_forward_metadata

    class _Log(TorchDispatchMode):
        def __torch_dispatch__(self, func, types, args=(), kwargs=None):
            try:
                name = func.overloadpacket.__name__
            except Exception:  # noqa: BLE001
                name = str(func)
            shapes = [tuple(a.shape) for a in args if hasattr(a, "shape") and hasattr(a, "dtype")][:3]
            EARLY["ops"].append((name, shapes))
            out = func(*args, **(kwargs or {}))
            if os.environ.get("HOSTCARD_PRESYNC") in ("earlysync", "stepsync"):  # wait for the card after each operator
                _t = time.perf_counter()
                torch.npu.synchronize()
                EARLY["waits"].append([name, shapes, round((time.perf_counter() - _t) * 1e3, 3)])
            return out

    from triton.runtime.jit import JITFunction

    base_run = ORIGINAL_TRITON_RUN or JITFunction.run

    def logged_run(self, *args, grid=None, warmup=False, **kwargs):
        if not warmup and EARLY["log"] is not None:
            EARLY["triton"].append(getattr(getattr(self, "fn", None), "__name__", "kernel"))
        out = base_run(self, *args, grid=grid, warmup=warmup, **kwargs)
        if not warmup and EARLY["log"] is not None and os.environ.get("HOSTCARD_PRESYNC") in ("earlysync", "stepsync"):
            _t = time.perf_counter()
            torch.npu.synchronize()
            EARLY["waits"].append(["triton:" + str(getattr(getattr(self, "fn", None), "__name__", "kernel")), [],
                                   round((time.perf_counter() - _t) * 1e3, 3)])
        return out

    def wrapped(self, forward_batch, *args, **kwargs):
        log = EARLY["log"]
        if STATE.get("in_extend") and log is not None:
            if os.environ.get("HOSTCARD_PRESYNC") != "stepsync":  # "stepsync" keeps logging to the end of the step
                EARLY["log"] = None
                log.__exit__(None, None, None)
                JITFunction.run = base_run
                t0 = time.perf_counter()
                torch.npu.synchronize()
                wait = (time.perf_counter() - t0) * 1e3
                agg = collections.Counter(n for n, _ in EARLY["ops"])
                emit(tag="early_ops", since_step_start_ms=round((t0 - STATE["t0"]) * 1e3, 3), wait_ms=round(wait, 3),
                     n_ops=len(EARLY["ops"]), by_operator=agg.most_common(40),
                     ops=[[n, sh] for n, sh in EARLY["ops"][:200]], triton=collections.Counter(EARLY["triton"]).most_common(20),
                     waits=sorted(EARLY["waits"], key=lambda r: -r[2])[:15])
        return orig(self, forward_batch, *args, **kwargs)

    EARLY["cls"] = _Log
    EARLY["base_run"] = base_run
    wrapped._hostcard_early = True
    cls.init_forward_metadata = wrapped
    JITFunction.run = logged_run


_orig_extend, _orig_decode, _orig_sync = ob._TorchBenchRunner.extend, ob._TorchBenchRunner.decode, ob._TorchBenchRunner.synchronize


def extend(self, reqs):
    """The input-processing step (which decides the first-token latency), timed like a decode step: how long the
    call that issues it took to return, and how long the following wait for the card took."""
    STATE["first"] = True
    # Its calls to the card are counted unless HOSTCARD_NO_COUNT=1: counting slows the step down, so set that to get
    # an input-processing time that can be read (the counts are then simply not reported).
    STATE["counted"] = not os.environ.get("HOSTCARD_NO_COUNT")
    timing = bool(os.environ.get("HOSTCARD_TIME")) and not STATE["counted"]
    if STATE["counted"]:
        _install_counters()
    if timing:
        _install_timers()
    prof = None
    if os.environ.get("HOSTCARD_CPROFILE"):  # per-function profile of this step; it slows the step down
        import cProfile

        STATE["extend_n"] = STATE.get("extend_n", 0) + 1
        prof = cProfile.Profile()
        prof.enable()
    tprof = None
    if os.environ.get("HOSTCARD_TORCH_PROF"):  # per-operator record of this step, kept by torch itself (low overhead)
        from torch.profiler import ProfilerActivity, profile

        STATE["extend_n"] = STATE.get("extend_n", 0) + 1
        tprof = profile(activities=[ProfilerActivity.CPU])
        tprof.__enter__()
    if os.environ.get("HOSTCARD_LINETRACE"):
        _line_targets()
        sys.settrace(_line_global)
    if os.environ.get("HOSTCARD_PRESYNC"):  # is the host wait inside init_forward_metadata waiting for the card?
        _install_presync()
    if os.environ.get("HOSTCARD_PRESYNC") in ("early", "earlysync", "stepsync"):
        _install_early_ops()
        EARLY["ops"], EARLY["triton"], EARLY["waits"] = [], [], []
        EARLY["log"] = EARLY["cls"]()  # switched off by the wrapper above when init_forward_metadata is entered
        EARLY["log"].__enter__()
    if os.environ.get("HOSTCARD_PRESYNC") == "start":
        # How much card work is already queued when the step starts (issued before this step)?
        import torch

        _t = time.perf_counter()
        torch.npu.synchronize()
        emit(tag="presync", mode="start", wait_before_step_ms=round((time.perf_counter() - _t) * 1e3, 3))
    STATE["in_extend"] = True
    t0 = time.perf_counter()
    STATE["t0"] = t0
    try:
        if not STATE["counted"] or os.environ.get("HOSTCARD_NO_DISPATCH"):
            out = _orig_extend(self, reqs)
        else:
            with _NpuOpCounter():
                out = _orig_extend(self, reqs)
    finally:
        if prof is not None:
            prof.disable()
            prof.dump_stats(f"{os.environ['HOSTCARD_CPROFILE']}/extend-{STATE['extend_n']}.prof")
        if tprof is not None:
            tprof.__exit__(None, None, None)
            try:  # a failure to read the record must not end the run
                result = tprof.key_averages()
                table = result.table(sort_by="self_cpu_time_total", row_limit=100000)
                with open(f"{os.environ['HOSTCARD_TORCH_PROF']}/extend-{STATE['extend_n']}.txt", "w") as f:
                    f.write(table)
                short = result.table(sort_by="self_cpu_time_total", row_limit=25)
                emit(tag="torch_prof", step="input_processing", issue_ms=round((time.perf_counter() - t0) * 1e3, 3),
                     table="\n" + short)
            except Exception as e:  # noqa: BLE001 - report and carry on
                import traceback

                emit(tag="torch_prof", error=repr(e), trace=traceback.format_exc()[-1500:])
        if os.environ.get("HOSTCARD_LINETRACE"):
            sys.settrace(None)
            _line_report(step="input_processing")
        if EARLY["log"] is not None and os.environ.get("HOSTCARD_PRESYNC") == "stepsync" and STATE.get("in_extend"):
            # end of the input-processing step: how long the card worked in total, operator by operator
            from triton.runtime.jit import JITFunction

            EARLY["log"].__exit__(None, None, None)
            EARLY["log"] = None
            JITFunction.run = EARLY["base_run"]
            card = collections.defaultdict(float)
            count = collections.Counter()
            for name, _shapes, ms in EARLY["waits"]:
                card[name] += ms
                count[name] += 1
            emit(tag="step_ops", issue_ms=round((time.perf_counter() - STATE["t0"]) * 1e3, 3), n_ops=len(EARLY["ops"]),
                 n_waits=len(EARLY["waits"]), card_ms=round(sum(card.values()), 3),
                 by_operator_ms=sorted([[n, count[n], round(v, 2)] for n, v in card.items()], key=lambda r: -r[2])[:40],
                 waits=sorted(EARLY["waits"], key=lambda r: -r[2])[:40])
        if EARLY["log"] is not None:  # init_forward_metadata was never reached
            EARLY["log"].__exit__(None, None, None)
            EARLY["log"] = None
        STATE["in_extend"] = False
        t1 = time.perf_counter()
        STATE.update(issue=t1 - t0, kind="input_processing")
        if STATE["counted"]:
            _remove_counters()
            _counted_report(step="input_processing",
                            dispatch_mode="off" if os.environ.get("HOSTCARD_NO_DISPATCH") else "ok")
            COUNT.clear()
            TRITON.clear()
            DIRECT.clear()
            STATE["counted"] = False
        if timing:
            _remove_timers()
            _timed_report(step="input_processing", issue_ms=round(STATE["issue"] * 1e3, 3),
                          torch_npu_functions_timed=len([k for k in TIME if k.startswith("torch_npu.")]),
                          direct_operators_timed=len([k for k in TIME if k.startswith("torch.ops.npu.")]))
    return out


def decode(self, next_token_ids, batch):
    STATE["counted"] = STATE["first"]
    if STATE["counted"]:
        _install_counters()
    t0 = time.perf_counter()
    try:
        # A counted step is never re-run if the dispatch mode fails: it may have run halfway.
        if STATE["counted"] and not os.environ.get("HOSTCARD_NO_DISPATCH"):
            with _NpuOpCounter():
                out = _orig_decode(self, next_token_ids, batch)
        else:
            out = _orig_decode(self, next_token_ids, batch)
    finally:
        t1 = time.perf_counter()
        if STATE["counted"]:
            _remove_counters()
            _counted_report(batch_size=len(next_token_ids),
                            dispatch_mode="off" if os.environ.get("HOSTCARD_NO_DISPATCH") else "ok")
            COUNT.clear()
            TRITON.clear()
            DIRECT.clear()
    STATE.update(first=False, issue=t1 - t0, batch_size=len(next_token_ids), kind="decode")
    OUT.append((STATE["counted"], _token_ids(next_token_ids)))
    return out


OUT = []


def _token_ids(x):
    """Token ids of one decode step (at most the first 16), to compare outputs between runs."""
    try:
        if hasattr(x, "detach"):
            return [int(v) for v in x.detach().reshape(-1)[:16].tolist()]
        return [int(v) for v in list(x)[:16]]
    except Exception as e:  # noqa: BLE001
        return repr(e)[:80]


def synchronize(self):
    t0 = time.perf_counter()
    _orig_sync(self)
    wait = time.perf_counter() - t0
    issue, STATE["issue"] = STATE["issue"], None
    if issue is not None:  # the synchronization that closes a decode step
        kind = STATE.get("kind", "decode")
        if kind != "decode":  # the input-processing step is reported on its own line
            emit(tag="step", step=kind, batch_size=STATE.get("batch_size"), issue_ms=round(issue * 1e3, 3),
                 wait_ms=round(wait * 1e3, 3), total_ms=round((issue + wait) * 1e3, 3), counted=False)
            return
        DECODE.append((wait, issue, STATE["counted"]))
        emit(tag="step", batch_size=STATE.get("batch_size"), issue_ms=round(issue * 1e3, 3), wait_ms=round(wait * 1e3, 3),
             total_ms=round((issue + wait) * 1e3, 3), counted=STATE["counted"])


def summarize():
    timed = [(w, i) for w, i, counted in DECODE if not counted]
    if not timed:
        emit(tag="summary", error="no decode step was timed")
        return
    issue = statistics.median(i for _, i in timed)
    wait = statistics.median(w for w, _ in timed)
    share = issue / (issue + wait)
    verdict = ("host-bound: most of the step is the host issuing work" if share > 0.8 else
               "card-bound: the host issues quickly and waits for the card" if share < 0.5 else
               "mixed: host and card take comparable time")
    emit(tag="summary", timed_decode_steps=len(timed), issue_ms=round(issue * 1e3, 3), wait_ms=round(wait * 1e3, 3),
         step_ms=round((issue + wait) * 1e3, 3), host_share_of_step=round(share, 3), verdict=verdict,
         output_token_ids=[ids for counted, ids in OUT if not counted],
         note="issue is an upper bound on host work when the launch queue is full; medians over steps except the counted one")


ob._TorchBenchRunner.extend = extend
ob._TorchBenchRunner.decode = decode
ob._TorchBenchRunner.synchronize = synchronize

def _use_torch_native_argmax():
    """Opt in with HOSTCARD_ARGMAX_TORCH_NATIVE=1.

    On this machine (triton 3.6.0, triton-ascend 3.6.0.post2, operator package 2026.9.0.post12) the package's Triton
    row_argmax launcher fails with "launch expects 16 arguments, got 11". Point the operator's "auto" and "triton"
    choices at the package's own torch-native implementation of the same operator (x.argmax). Sampling then does not
    take the Triton path a run would take elsewhere; say so whenever these results are reported.
    """
    import sgl_kernel_npu.operators.sample.row_argmax  # noqa: F401  (importing registers the implementations)
    import sgl_kernel_npu.operators.utils.registry as registry

    native = registry.get_impl_by_name("sample.row_argmax", "torch_native")
    registry._IMPLS[("sample.row_argmax", "auto")] = native
    registry._IMPLS[("sample.row_argmax", "triton")] = native
    emit(tag="note", note="row_argmax uses the operator package's torch-native implementation "
                         "(HOSTCARD_ARGMAX_TORCH_NATIVE=1): its Triton launcher does not match the installed triton")


if __name__ == "__main__":
    if os.environ.get("HOSTCARD_ARGMAX_TORCH_NATIVE"):
        _use_torch_native_argmax()
    try:
        ob.cli_main()
    finally:
        summarize()
