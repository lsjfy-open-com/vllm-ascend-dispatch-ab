#!/usr/bin/env python3
"""S0 分环节打点（真机）：不改 vllm-ascend 任何文件，在进程里给 6 个环节套上 `perf_counter_ns()`，逐步落 CSV。

    python3 s0_tracer.py launch serve <vllm serve 的参数…>     # 代替 `vllm serve`，其余参数不变
    python3 s0_tracer.py summarize out/s0_*.csv [--labels A,B]  # 把 CSV 汇成中位数 / P90 / P99 表
    python3 s0_tracer.py --selftest                             # 不依赖 NPU：用假对象验证打点和汇总

六个环节（编号同《鲲鹏920_图下发_技术方案》§2；行号是 main 28e99314 的）：

  ①②  输入准备          model_runner.prepare_inputs 返回              → prep
  ③    注意力元数据 build  AscendAttentionMetadataBuilder.build       → build（含在 prep 里）
  ④    同步 + 图重放      Stream.synchronize / UpdatableGraph.replay  → sync, replay（兜底：ACLGraphWrapper.__call__ → graph_call）
  ⑤    图参数更新         UpdatableGraph.resolve_tasks / .update      → resolve, update
       （0.23–0.28 老路径兜底，按类名 / 函数名匹配）
        AscendAttentionBackendImpl.update_graph_params   → update    （钩子名 update_v1）
        acl_graph.update_full_graph_params                → graph_call_update
  ⑥    采样               Sampler.__call__                            → sampler
  另记  model.forward（含 ④⑤）→ forward；execute_model 全步 → step

怎么挂上去：launch 子命令先装一个 import 钩子，等 `vllm_ascend.worker.model_runner` 被导入后，给它的
ModelRunner.execute_model 套一层；第一次 execute_model 时（此时权重已加载、图已捕获）再挂其余钩子。
vLLM 的引擎子进程是 spawn 起来的，会重新执行本文件的顶层代码，所以钩子在每个进程里都在。

开关与环境变量：
  VLLM_ASCEND_S0_TRACE=1      打开打点（launch 子命令默认设为 1）
  S0_TRACE_DIR=./s0_trace     输出目录
  S0_LOG_EVERY=100            每多少步往日志打一行窗口统计
  S0_WARMUP_STEPS=50          前 N 步标 warm=1，汇总默认剔除

每行一步：step_idx, wall_start_ns, num_reqs, num_tokens, dummy_run, warm, prep_ns, prep_calls, build_ns, build_calls,
sync_ns, sync_calls, replay_ns, resolve_ns, update_ns, graph_call_ns, sampler_ns, forward_ns, step_ns, graph_call_update_ns, hooks
时间单位 ns，perf_counter（单调钟）；wall_start_ns 是 time.time_ns()，用来和 bench 时间线对齐。hooks 列用 + 分隔（CSV 里逗号是分隔符）。
老路径（vllm-ascend 0.23–0.28）没有 UpdatableGraph：replay_ns / resolve_ns 恒为 0，⑤ 的时间在 update_ns（来自
AscendAttentionBackendImpl.update_graph_params）和 graph_call_update_ns（update_full_graph_params 全程）里；④ 的 replay 只能由
graph_call_ns − sync_ns − graph_call_update_ns 近似。新加的列一律放在最后，旧 CSV（没有这一列）summarize 仍能读，缺的列按 0 处理。

读数注意：FULL 图下每步顺序是 prep → [forward: sync(等上一步设备算完) → replay(异步下发) → update(主机侧 ⑤)] → sampler。
所以 sync 反映的是**上一步**设备执行了多久，不是主机开销；主机侧"图下发"看 replay + resolve + update。
"""
import argparse
import atexit
import functools
import importlib.abc
import importlib.machinery
import json
import os
import signal
import statistics
import sys
import threading
import time
import traceback
from pathlib import Path

# 运行器所在的模块，按版本列出：0.23–0.28 是 worker/model_runner.py；0.30 拆成 worker/model_runner_v1.py（默认）
# 和 worker/v2/model_runner.py（开发中，默认不用）。三个都监听，哪个被导入就给哪个挂。
RUNNER_MODULES = ("vllm_ascend.worker.model_runner",
                  "vllm_ascend.worker.model_runner_v1",
                  "vllm_ascend.worker.v2.model_runner")
RUNNER_MODULE = RUNNER_MODULES[0]   # 兼容旧名字
STAGES = ("prep", "build", "sync", "replay", "resolve", "update", "graph_call", "sampler", "forward", "step", "graph_call_update")
CALLS = ("prep", "build", "sync")
# 新加的列放在末尾；旧 CSV 没有这些列，read_csv 按 0 / 空串补
# 掉图记录（r3）：graph_mode = 这一步 vLLM 分到的图模式（FULL / PIECEWISE / NONE…；"没挂上" = 两个掉图钩子都没挂上）；
# graph_padded_tokens = 这一步重放 / 捕获的图对应的补齐后 token 数（没有图时 0）；三个 calls = 这一步里 ACLGraphWrapper 走重放 / 捕获 / 不用图的次数
GRAPH_COLS = ("graph_mode", "graph_padded_tokens", "graph_replay_calls", "graph_capture_calls", "graph_nograph_calls")
NEW_COLS = ("graph_call_update_ns",) + GRAPH_COLS
STR_COLS = ("hooks", "graph_mode")
# 老路径 ⑤ 的两个符号（按名字匹配，不依赖具体版本）
OLD_PATH_IMPL_NAME = "AscendAttentionBackendImpl"
OLD_PATH_IMPL_METHOD = "update_graph_params"
OLD_PATH_MODULE_FN = "update_full_graph_params"
CSV_COLS = (["step_idx", "wall_start_ns", "num_reqs", "num_tokens", "dummy_run", "warm"]
            + [f"{s}_ns" for s in STAGES] + [f"{c}_calls" for c in CALLS] + ["hooks"] + list(GRAPH_COLS))
LOG = print if not os.environ.get("S0_QUIET") else (lambda *a, **k: None)


def _log(msg):
    # 引擎进程里用 vLLM 的日志会混进 serve 日志；这里直接 stderr 一行，前缀好 grep
    sys.stderr.write(f"[s0-tracer] {msg}\n")
    sys.stderr.flush()


# --------------------------------------------------------------------------------------
# 核心：每步一条记录
# --------------------------------------------------------------------------------------
class Tracer:
    def __init__(self, out_dir, log_every=100, warmup_steps=50):
        self.out_dir = Path(out_dir)
        self.out_dir.mkdir(parents=True, exist_ok=True)
        self.log_every, self.warmup_steps = log_every, warmup_steps
        self.local = threading.local()
        self.rows = []            # 已完成的步
        self.window = []          # 当前窗口
        self.step_idx = 0
        self.hooks = []           # 挂上的钩子名
        self.failed = {}          # 挂不上的钩子名 → 原因
        self.in_graph = 0         # 在 replay/update 里面的深度（sync 不重复计）
        self.csv = None
        self.started = time.time_ns()
        host = os.uname().nodename.split(".")[0]
        self.base = self.out_dir / f"s0_{host}_{os.getpid()}_{time.strftime('%Y%m%d_%H%M%S')}"
        atexit.register(self.finish)
        for sig in (signal.SIGTERM, signal.SIGINT):
            try:
                signal.signal(sig, self._on_signal(sig, signal.getsignal(sig)))
            except (ValueError, OSError):
                pass  # 非主线程 / 平台不支持

    # ---- 一步 ----
    def begin_step(self, num_reqs, num_tokens, dummy_run):
        if dummy_run or not num_tokens:
            self.local.cur = None
            return
        cur = {f"{s}_ns": 0 for s in STAGES}
        cur.update({f"{c}_calls": 0 for c in CALLS})
        cur.update(step_idx=self.step_idx, wall_start_ns=time.time_ns(), num_reqs=num_reqs, num_tokens=num_tokens,
                   dummy_run=0, warm=1 if self.step_idx < self.warmup_steps else 0, hooks="+".join(self.hooks))
        # 掉图记录：graph_mode 先写"没挂上"，钩子挂上后每步会被 dispatch / wrapper 钩子改写
        cur.update(graph_mode="没挂上" if self.graph_hit_unavailable() else "", graph_padded_tokens=0,
                   graph_replay_calls=0, graph_capture_calls=0, graph_nograph_calls=0)
        self.step_idx += 1
        self.local.cur = cur
        self.local.t0 = time.perf_counter_ns()

    def graph_hit_unavailable(self):
        """两个掉图钩子（vLLM 的 dispatch、ACLGraphWrapper.__call__）都确定挂不上时为 True。"""
        return all(f"graph_hit_{k}" in self.failed for k in ("dispatch", "wrapper")) and not any(
            h in self.hooks for h in ("graph_hit_dispatch", "graph_hit_wrapper"))

    def record_graph(self, kind, padded_tokens=0, mode=None):
        """记一次 ACLGraphWrapper 的调用去向：kind ∈ replay / capture / nograph；mode 是 vLLM dispatch 分到的图模式名。"""
        cur = getattr(self.local, "cur", None)
        if cur is None:
            return
        if mode:
            cur["graph_mode"] = mode
        if kind:
            cur[f"graph_{kind}_calls"] += 1
            if kind in ("replay", "capture") and padded_tokens:
                cur["graph_padded_tokens"] = max(cur["graph_padded_tokens"], int(padded_tokens))

    def end_step(self):
        cur = self.local.cur
        self.local.cur = None
        if cur is None:
            return
        cur["step_ns"] = time.perf_counter_ns() - self.local.t0
        self.rows.append(cur)
        self.window.append(cur)
        if len(self.window) >= self.log_every:
            self._flush_window()

    def add(self, stage, ns, count=True):
        cur = getattr(self.local, "cur", None)
        if cur is None:
            return
        cur[f"{stage}_ns"] += ns
        if count and f"{stage}_calls" in cur:
            cur[f"{stage}_calls"] += 1

    # ---- 输出 ----
    def _flush_window(self):
        if not self.window:
            return
        med = lambda s: statistics.median(r[f"{s}_ns"] for r in self.window) / 1000
        _log(f"steps {self.window[0]['step_idx']}–{self.window[-1]['step_idx']}  中位数 µs: "
             + "  ".join(f"{s}={med(s):.0f}" for s in STAGES if any(r[f"{s}_ns"] for r in self.window))
             + f"  reqs={self.window[-1]['num_reqs']} toks={self.window[-1]['num_tokens']}")
        self._append_csv(self.window)
        self.window = []

    def _append_csv(self, rows):
        if self.csv is None:
            new = not self.base.with_suffix(".csv").exists()
            self.csv = open(self.base.with_suffix(".csv"), "a", encoding="utf-8")
            if new:
                self.csv.write(",".join(CSV_COLS) + "\n")
        import csv
        w = csv.writer(self.csv)
        for r in rows:
            w.writerow([r[c] for c in CSV_COLS])
        self.csv.flush()

    def _on_signal(self, sig, prev):
        def handler(signum, frame):
            self.finish()
            if callable(prev) and prev not in (signal.SIG_IGN, signal.SIG_DFL):
                prev(signum, frame)
            else:
                signal.signal(signum, signal.SIG_DFL)
                os.kill(os.getpid(), signum)
        return handler

    _done = False

    def finish(self):
        if self._done:
            return
        self._done = True
        try:
            self._flush_window()
            if self.csv:
                self.csv.close()
            if not self.rows:
                return  # 这个进程没跑过模型（比如 API server 进程）：不留空文件
            rows = [r for r in self.rows if not r["warm"]]
            summary = summarize_rows(rows, all_rows=len(self.rows))
            summary.update(hooks=self.hooks, failed_hooks=self.failed, pid=os.getpid(), started_ns=self.started,
                           finished_ns=time.time_ns(), python=sys.version.split()[0])
            self.base.with_suffix(".summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")
            self.base.with_suffix(".summary.md").write_text(render_summary(summary, title=f"S0 分环节打点 — {self.base.name}"), encoding="utf-8")
            _log(f"已写出 {self.base}.csv（{len(self.rows)} 步）、.summary.json、.summary.md；钩子 {self.hooks}；失败 {self.failed}")
        except Exception:
            traceback.print_exc()


TRACER = None


# --------------------------------------------------------------------------------------
# 挂钩子
# --------------------------------------------------------------------------------------
def timed(tracer, stage, fn, count=True, graph=False):
    """把 fn 包成计时的。只在该步被记录时（tracer.local.cur 非空）才读时钟，否则原样调用。"""
    @functools.wraps(fn)
    def wrapper(*args, **kwargs):
        cur = getattr(tracer.local, "cur", None)
        if cur is None:
            return fn(*args, **kwargs)
        if graph:
            tracer.in_graph += 1
        t0 = time.perf_counter_ns()
        try:
            return fn(*args, **kwargs)
        finally:
            tracer.add(stage, time.perf_counter_ns() - t0, count)
            if graph:
                tracer.in_graph -= 1
    return wrapper


def set_method(cls, name, fn, note=""):
    """按原描述符类型把 fn 放回 cls.name（staticmethod / classmethod 保持）。"""
    import inspect
    raw = inspect.getattr_static(cls, name)
    if isinstance(raw, staticmethod):
        setattr(cls, name, staticmethod(fn))
    elif isinstance(raw, classmethod):
        setattr(cls, name, classmethod(fn))
    else:
        setattr(cls, name, fn)


def install_class_hook(tracer, cls, name, stage, hook_name, count=True, graph=False, skip_in_graph=False):
    """给 cls.name 套计时。成功记进 tracer.hooks，失败记原因，绝不抛出。"""
    if hook_name in tracer.hooks or hook_name in tracer.failed:
        return
    try:
        if cls is None or not hasattr(cls, name):
            raise AttributeError(f"{cls} 没有 {name}")
        import inspect
        raw = inspect.getattr_static(cls, name)
        fn = raw.__func__ if isinstance(raw, (staticmethod, classmethod)) else raw
        if skip_in_graph:
            orig = fn

            def gate(*a, **k):
                if tracer.in_graph:
                    return orig(*a, **k)   # replay/update 内部的 sync 不重复计
                return timed(tracer, stage, orig, count)(*a, **k)
            wrapped = functools.wraps(fn)(gate)
        else:
            wrapped = timed(tracer, stage, fn, count, graph)
        set_method(cls, name, wrapped)
        tracer.hooks.append(hook_name)
    except Exception as e:  # noqa: BLE001
        tracer.failed[hook_name] = f"{type(e).__name__}: {e}"


# ---- 掉图记录（r3）：两个钩子都只读状态、不改调用；任何一个挂不上都只记原因 ----
GRAPH_HIT_WRAPPER, GRAPH_HIT_DISPATCH = "graph_hit_wrapper", "graph_hit_dispatch"


def _mode_name(mode):
    return getattr(mode, "name", None) or str(mode)


def classify_wrapper_call(w, get_forward_context):
    """按 vllm-ascend 0.23.0 ACLGraphWrapper.__call__ 的分支，判断这次调用会走哪条路（调用前判断，不改它的行为）：
    forward_context.cudagraph_runtime_mode 是 NONE 或和这个 wrapper 的 runtime_mode 不同 → 不用图；
    否则 batch_descriptor 在 concrete_aclgraph_entries 里且图已捕获 → 重放；还没有 → 捕获。返回 (kind, 补齐后的 token 数)。"""
    ctx = get_forward_context()
    if ctx is None:
        return None, 0
    mode = ctx.cudagraph_runtime_mode
    if mode is None or _mode_name(mode) == "NONE" or mode != w.runtime_mode:
        return "nograph", 0
    desc = ctx.batch_descriptor
    entry = w.concrete_aclgraph_entries.get(desc) if desc is not None else None
    padded = int(getattr(desc, "num_tokens", 0) or 0)
    return ("replay" if entry is not None and getattr(entry, "aclgraph", None) is not None else "capture"), padded


def install_graph_hit_hooks(tracer, spec):
    """掉图记录的两个钩子（按类名 / 方法名挂，挂不上记"没挂上"，不抛出）：
    1. graph_hit_dispatch：vLLM 的 CudagraphDispatcher.dispatch —— vLLM 决定这一步用哪种图模式、补齐到多大的图的地方；
       记下返回的 (cudagraph_mode, BatchDescriptor.num_tokens)。
    2. graph_hit_wrapper：vllm-ascend 的 ACLGraphWrapper.__call__（0.23–0.28）—— 记下每次调用是重放 / 捕获 / 不用图。
    只挂上其中一个也能出掉图结论：wrapper 钩子能直接数重放次数；dispatch 钩子能看模式是否为 NONE。"""
    get_ctx = spec.get("forward_context_fn")
    if get_ctx is None:
        def get_ctx():
            from vllm.forward_context import get_forward_context
            return get_forward_context()
    # 1. dispatch
    if GRAPH_HIT_DISPATCH not in tracer.hooks and GRAPH_HIT_DISPATCH not in tracer.failed:
        try:
            cls = spec.get("dispatcher_cls")
            if not (isinstance(cls, type) and hasattr(cls, "dispatch")):
                raise AttributeError(f"没拿到 vllm.v1.cudagraph_dispatcher.CudagraphDispatcher（拿到的是 {cls!r}）")
            orig = cls.dispatch

            @functools.wraps(orig)
            def dispatch(self, *args, **kwargs):
                out = orig(self, *args, **kwargs)
                try:
                    mode, desc = out
                    tracer.record_graph(None, int(getattr(desc, "num_tokens", 0) or 0), _mode_name(mode))
                except Exception as e:  # noqa: BLE001  只记录，不影响 vLLM
                    tracer.failed.setdefault(GRAPH_HIT_DISPATCH + "_record", repr(e))
                return out
            cls.dispatch = dispatch
            tracer.hooks.append(GRAPH_HIT_DISPATCH)
        except Exception as e:  # noqa: BLE001
            tracer.failed[GRAPH_HIT_DISPATCH] = f"没挂上：{type(e).__name__}: {e}"
    # 2. wrapper.__call__
    if GRAPH_HIT_WRAPPER not in tracer.hooks and GRAPH_HIT_WRAPPER not in tracer.failed:
        try:
            cls = spec.get("wrapper_cls")
            if not (isinstance(cls, type) and hasattr(cls, "__call__")):
                raise AttributeError(f"没拿到 ACLGraphWrapper（拿到的是 {cls!r}）")
            fn = cls.__call__

            @functools.wraps(fn)
            def call(self, *args, **kwargs):
                try:
                    kind, padded = classify_wrapper_call(self, get_ctx)
                    tracer.record_graph(kind, padded)
                except Exception as e:  # noqa: BLE001  判断不了就不记，调用照常
                    tracer.failed.setdefault(GRAPH_HIT_WRAPPER + "_record", repr(e))
                return fn(self, *args, **kwargs)
            cls.__call__ = call
            tracer.hooks.append(GRAPH_HIT_WRAPPER)
        except Exception as e:  # noqa: BLE001
            tracer.failed[GRAPH_HIT_WRAPPER] = f"没挂上：{type(e).__name__}: {e}"


# spec：把"从哪拿类"和"怎么挂"分开，selftest 用假对象替掉
def real_spec():
    import torch  # noqa: F401
    spec = {}
    try:
        from vllm_ascend.attention import attention_v1
        spec["builder_cls"] = attention_v1.AscendAttentionMetadataBuilder
    except Exception as e:  # noqa: BLE001
        spec["builder_cls"], spec["builder_err"] = None, repr(e)
    try:
        from vllm_ascend.compilation import updatable_graph
        spec["graph_cls"] = updatable_graph.UpdatableGraph
    except Exception as e:  # noqa: BLE001
        spec["graph_cls"], spec["graph_err"] = None, repr(e)
    try:
        from vllm_ascend.compilation import acl_graph
        spec["wrapper_cls"] = acl_graph.ACLGraphWrapper
        spec["acl_graph_mod"] = acl_graph  # 老路径 ⑤：模块级函数 update_full_graph_params 在这里
    except Exception as e:  # noqa: BLE001
        spec["wrapper_cls"], spec["wrapper_err"] = None, repr(e)
    try:
        from vllm_ascend.attention import attention_v1
        spec["impl_cls"] = attention_v1.AscendAttentionBackendImpl  # 老路径 ⑤：update_graph_params 在这个类上
    except Exception:  # noqa: BLE001
        spec["impl_cls"] = None  # 拿不到也不算错：挂 update_full_graph_params 时会借 args[0].get_impl_cls() 再试
    try:
        from vllm.v1.cudagraph_dispatcher import CudagraphDispatcher
        spec["dispatcher_cls"] = CudagraphDispatcher  # 掉图记录：vLLM 决定图模式和补齐大小的点（dispatch）
    except Exception as e:  # noqa: BLE001
        spec["dispatcher_cls"], spec["dispatcher_err"] = None, repr(e)
    try:
        spec["stream_cls"] = type(torch.npu.current_stream())
    except Exception as e:  # noqa: BLE001
        spec["stream_cls"], spec["stream_err"] = None, repr(e)
    return spec


def install_update_v1(tracer, cls):
    """老路径 ⑤：给 AscendAttentionBackendImpl.update_graph_params 套计时，记到 update 列（钩子名 update_v1）。
    cls 按名字匹配；拿不到类时记原因，之后（懒挂时）还会再试。"""
    if "update_v1" in tracer.hooks:
        return
    if not (isinstance(cls, type) and OLD_PATH_IMPL_NAME in cls.__name__ and hasattr(cls, OLD_PATH_IMPL_METHOD)):
        tracer.failed["update_v1"] = f"没拿到 {OLD_PATH_IMPL_NAME}（拿到的是 {cls!r}）"
        return
    tracer.failed.pop("update_v1", None)
    install_class_hook(tracer, cls, OLD_PATH_IMPL_METHOD, "update", "update_v1", count=False, graph=True)


def install_old_path_hooks(tracer, spec):
    """UpdatableGraph 的 update 钩子没挂上（vllm-ascend 0.23–0.28 老路径）时的兜底，按类名 / 函数名匹配。
    默认行为不变：主路径的 update 钩子在时这里什么都不做。"""
    if "update" in tracer.hooks:
        return
    install_update_v1(tracer, spec.get("impl_cls"))
    if "graph_call_update" in tracer.hooks or "graph_call_update" in tracer.failed:
        return
    mod, name = spec.get("acl_graph_mod"), OLD_PATH_MODULE_FN
    try:
        if mod is None or not hasattr(mod, name):
            raise AttributeError(f"{getattr(mod, '__name__', mod)} 没有 {name}")
        orig = getattr(mod, name)

        def lazy(*args, **kwargs):
            # 实际用的 impl 类可能和 attention_v1 里导入到的不是同一个：每步核对，没挂上就借 args[0].get_impl_cls() 再试
            if "update_v1" not in tracer.hooks and args:
                get_impl = getattr(args[0], "get_impl_cls", None)
                if callable(get_impl):
                    install_update_v1(tracer, get_impl())
            return orig(*args, **kwargs)
        setattr(mod, name, timed(tracer, "graph_call_update", functools.wraps(orig)(lazy), count=False, graph=True))
        tracer.hooks.append("graph_call_update")
    except Exception as e:  # noqa: BLE001
        tracer.failed["graph_call_update"] = f"{type(e).__name__}: {e}"


def install_class_hooks(tracer, spec):
    install_class_hook(tracer, spec.get("builder_cls"), "build", "build", "build")
    install_class_hook(tracer, spec.get("graph_cls"), "replay", "replay", "replay", count=False, graph=True)
    install_class_hook(tracer, spec.get("graph_cls"), "resolve_tasks", "resolve", "resolve", count=False)
    install_class_hook(tracer, spec.get("graph_cls"), "update", "update", "update", count=False, graph=True)
    install_class_hook(tracer, spec.get("stream_cls"), "synchronize", "sync", "sync", skip_in_graph=True)
    # 掉图记录先挂（内层），graph_call 的计时包装在外面：graph_call_ns 仍覆盖 __call__ 全程
    install_graph_hit_hooks(tracer, spec)
    install_class_hook(tracer, spec.get("wrapper_cls"), "__call__", "graph_call", "graph_call", count=False)
    install_old_path_hooks(tracer, spec)
    for k, err in spec.items():
        if k.endswith("_err"):
            tracer.failed.setdefault(k[:-4], err)


class InstanceHooks:
    """第一次 execute_model 时挂到这个 model_runner 实例上；之后每步核对对象没被换掉（换了就重挂）。"""
    def __init__(self, tracer, spec):
        self.tracer, self.spec = tracer, spec
        self.runner = self.model = self.sampler_cls = None
        self.done_class_hooks = False

    def __call__(self, runner):
        if not self.done_class_hooks:
            install_class_hooks(self.tracer, self.spec)
            self.done_class_hooks = True
            # 已完成步里 hooks 列补全（只有前几步可能缺）
            for r in self.tracer.rows:
                r["hooks"] = "+".join(self.tracer.hooks)
        if runner is not self.runner:
            self.runner = runner
            try:
                runner.prepare_inputs = timed(self.tracer, "prep", runner.prepare_inputs)
                self.tracer.hooks.append("prep") if "prep" not in self.tracer.hooks else None
            except Exception as e:  # noqa: BLE001
                self.tracer.failed["prep"] = repr(e)
        model = getattr(runner, "model", None)
        if model is not None and model is not self.model:
            self.model = model
            try:
                model.forward = timed(self.tracer, "forward", model.forward, count=False)
                self.tracer.hooks.append("forward") if "forward" not in self.tracer.hooks else None
            except Exception as e:  # noqa: BLE001
                self.tracer.failed["forward"] = repr(e)
        sampler = getattr(runner, "sampler", None)
        if sampler is not None and type(sampler) is not self.sampler_cls:
            self.sampler_cls = type(sampler)
            owner = next((c for c in type(sampler).__mro__ if "__call__" in vars(c)), None)
            install_class_hook(self.tracer, owner, "__call__", "sampler", "sampler", count=False)
            # Sampler 可能换了类：旧的包装留着也没关系（计时写入当前步，不会串）


def wrap_execute_model(tracer, runner_cls, spec):
    """给 ModelRunner.execute_model 套一层：开步 / 关步 + 懒挂实例钩子。"""
    if getattr(runner_cls, "_s0_wrapped", False):
        return runner_cls._s0_wrapped
    inst = InstanceHooks(tracer, spec)
    orig = runner_cls.execute_model

    @functools.wraps(orig)
    def execute_model(self, scheduler_output, *args, **kwargs):
        try:
            inst(self)
            dummy = kwargs.get("dummy_run", args[1] if len(args) >= 2 else False)
            reqs = len(getattr(scheduler_output, "num_scheduled_tokens", ()) or ())
            toks = getattr(scheduler_output, "total_num_scheduled_tokens", 0) or 0
            tracer.begin_step(reqs, toks, bool(dummy))
            try:
                return orig(self, scheduler_output, *args, **kwargs)
            finally:
                tracer.end_step()
        except Exception:
            if getattr(tracer.local, "cur", None) is not None:
                tracer.local.cur = None  # 这一步作废，但异常照常抛给 vLLM
            raise
    runner_cls.execute_model = execute_model
    runner_cls._s0_wrapped = True
    tracer.hooks.append("step")
    return True


def pick_runner_cls(module):
    """模块里名字带 ModelRunner、有 execute_model 的类；优先 NPUModelRunner（vllm-ascend 自己的 runner）。"""
    cands = [c for c in vars(module).values()
             if isinstance(c, type) and "ModelRunner" in c.__name__ and hasattr(c, "execute_model")]
    for c in cands:
        if c.__name__ == "NPUModelRunner":
            return c
    return cands[0] if cands else None


class ImportHook(importlib.abc.MetaPathFinder):
    """等目标模块导入完成后回调一次。"""
    def __init__(self, target, on_import):
        self.target, self.on_import = target, on_import

    def find_spec(self, fullname, path=None, target=None):
        if fullname != self.target:
            return None
        try:
            spec = importlib.machinery.PathFinder.find_spec(fullname, path)
        except Exception:  # noqa: BLE001
            return None
        if spec is None or spec.loader is None or not hasattr(spec.loader, "exec_module"):
            if os.environ.get("S0_DEBUG"):
                _log(f"调试：{fullname} 没拿到可用的模块定位信息（path={path!r}，spec={spec!r}）")
            return None
        orig_exec = spec.loader.exec_module

        def exec_module(module):
            orig_exec(module)
            try:
                self.on_import(fullname, module)
            except Exception:  # noqa: BLE001
                _log("挂钩子失败：\n" + traceback.format_exc())
        spec.loader.exec_module = exec_module
        return spec


_INSTALLED = set()


def install(tracer, target_module=RUNNER_MODULES, spec_factory=real_spec):
    """target_module 可以是一个模块名，也可以是多个（默认按版本列出的几个）。"""
    targets = (target_module,) if isinstance(target_module, str) else tuple(target_module)
    for target in targets:
        if target in _INSTALLED:
            continue
        _INSTALLED.add(target)

        def on_import(name, module):
            cls = pick_runner_cls(module)
            if cls is None:
                _log(f"{name} 里找不到 ModelRunner 类，放弃打点")
                return
            wrap_execute_model(tracer, cls, spec_factory())
            _log(f"已给 {cls.__name__}.execute_model 挂上打点（{name}）；输出目录 {tracer.out_dir}")
        sys.meta_path.insert(0, ImportHook(target, on_import))
        if target in sys.modules:  # 已经导入过（例如 fork 出来的子进程）
            on_import(target, sys.modules[target])


def get_tracer():
    global TRACER
    if TRACER is None:
        TRACER = Tracer(os.environ.get("S0_TRACE_DIR", "s0_trace"),
                        int(os.environ.get("S0_LOG_EVERY", "100")), int(os.environ.get("S0_WARMUP_STEPS", "50")))
    return TRACER


# --------------------------------------------------------------------------------------
# 汇总
# --------------------------------------------------------------------------------------
def pct(xs, p):
    if not xs:
        return None
    xs = sorted(xs)
    k = (len(xs) - 1) * p
    lo, hi = int(k), min(int(k) + 1, len(xs) - 1)
    return xs[lo] + (xs[hi] - xs[lo]) * (k - lo)


def summarize_rows(rows, all_rows=None):
    rows = [r for r in rows if r.get("step_ns")]
    out = {"steps": len(rows), "steps_including_warmup": all_rows if all_rows is not None else len(rows),
           "num_tokens_seen": sorted({r["num_tokens"] for r in rows}), "unit": "us", "stages": {}}
    for s in STAGES:
        xs = [r[f"{s}_ns"] / 1000 for r in rows if r.get(f"{s}_ns")]
        if xs:
            out["stages"][s] = {"median": round(statistics.median(xs), 1), "p90": round(pct(xs, 0.9), 1), "p99": round(pct(xs, 0.99), 1),
                                "covered_steps": len(xs), "all_steps": len(rows)}
    by_tok = {}
    for r in rows:
        by_tok.setdefault(r["num_tokens"], []).append(r)
    out["by_num_tokens"] = {str(k): {"steps": len(v), **{s: round(statistics.median(x[f"{s}_ns"] / 1000 for x in v), 1) for s in STAGES if any(x[f"{s}_ns"] for x in v)}}
                            for k, v in sorted(by_tok.items())}
    out["graph"] = summarize_graph(rows)
    return out


def summarize_graph(rows):
    """掉图汇总（r3 起的 CSV 才有 graph_* 列；旧 CSV 读进来全是 0 / 空串，这里返回 hooked=False）。
    "掉图" = 这一步没有任何一次图重放或捕获（graph_replay_calls == graph_capture_calls == 0）。整步 decode 的步（num_tokens == num_reqs，即每个请求 1 个 token）
    在 FULL_DECODE_ONLY 下本该走整图，所以另外单列它们的掉图数；混有 prefill 的步本来就不走整图，不算掉图。"""
    g = {"hooked": any(r.get("graph_mode") and r["graph_mode"] != "没挂上" for r in rows), "steps": len(rows)}
    if not g["hooked"]:
        return g
    hit = [r for r in rows if r.get("graph_replay_calls", 0) > 0 or r.get("graph_capture_calls", 0) > 0]
    dec = [r for r in rows if r["num_reqs"] > 0 and r["num_tokens"] == r["num_reqs"]]
    g.update(hit_steps=len(hit), drop_steps=len(rows) - len(hit), decode_steps=len(dec),
             decode_drop_steps=sum(1 for r in dec if not r.get("graph_replay_calls", 0)),
             modes=sorted({r["graph_mode"] for r in rows}), unhooked_steps=sum(1 for r in rows if r.get("graph_mode") == "没挂上"))
    by_reqs = {}
    for r in rows:
        d = by_reqs.setdefault(str(r["num_reqs"]), {"steps": 0, "drop_steps": 0, "padded_tokens": []})
        d["steps"] += 1
        d["drop_steps"] += 0 if (r.get("graph_replay_calls", 0) or r.get("graph_capture_calls", 0)) else 1
        if r.get("graph_padded_tokens"):
            d["padded_tokens"].append(r["graph_padded_tokens"])
        
    for d in by_reqs.values():
        d["padded_tokens"] = sorted(set(d["padded_tokens"]))
    g["by_num_reqs"] = by_reqs
    return g


def graph_line(g):
    """summary 里的一行：掉图步数 / 总步数。"""
    if not g or not g.get("hooked"):
        return "- 掉图记录：没有（这份 CSV 没有 graph_* 列，或掉图钩子没挂上）"
    L = [f"- 掉图步数 / 总步数：{g['drop_steps']} / {g['steps']}（既没有重放也没有捕获的步）"
         f"；其中整步 decode 的步：{g['decode_drop_steps']} / {g['decode_steps']}"]
    if g["unhooked_steps"]:
        L.append(f"；有 {g['unhooked_steps']} 步钩子还没挂上，没记录")
    if "NONE" in g["modes"]:
        L.append("；有步被 vLLM 分到 NONE 模式（不用图）")
    return "".join(L)


def exclusive(summary):
    """把嵌套的时间拆成互斥的几段（中位数相减，近似）。"""
    m = lambda s: (summary["stages"].get(s) or {}).get("median") or 0.0
    parts = [("①② 输入准备（不含 ③）", m("prep") - m("build")), ("③ 注意力元数据 build", m("build")),
             ("④ sync（等上一步设备算完；不是主机开销）", m("sync")), ("④ 图 replay 下发", m("replay")),
             ("⑤ resolve_tasks", m("resolve")), ("⑤ update（逐层参数更新下发）", m("update")),
             ("forward 其余部分（forward − ④⑤，含非图层 eager 执行的主机时间）", m("forward") - m("sync") - m("replay") - m("resolve") - m("update")),
             ("⑥ sampler", m("sampler")), ("其余（step − prep − forward − sampler：调度、批处理、回写等）", m("step") - m("prep") - m("forward") - m("sampler"))]
    if m("graph_call_update"):
        # 老路径（vllm-ascend 0.23–0.28）：update_full_graph_params 全程，和 ⑤ update 基本重合，单列供核对
        parts.append(("⑤ 老路径：update_full_graph_params 全程（含 update；仅钩子 update_v1 / graph_call_update 在时有值）", m("graph_call_update")))
    return [(n, round(v, 1)) for n, v in parts]


def render_summary(summary, title):
    st = summary["stages"]
    L = [f"# {title}", "", f"- 有效步数 {summary['steps']}（含 warmup 共 {summary['steps_including_warmup']}，默认剔除前 N 步）；每步 token 数：{summary['num_tokens_seen']}", 
         f"- 挂上的钩子：{summary.get('hooks')}；没挂上的：{summary.get('failed_hooks') or '无'}",
         graph_line(summary.get("graph")), "",
         "| 环节 | 列 | 中位数 µs | P90 | P99 | 覆盖步数 |", "|---|---|---:|---:|---:|---:|"]
    names = {"prep": "①② 输入准备（含 ③）", "build": "③ build", "sync": "④ sync", "replay": "④ replay", "resolve": "⑤ resolve", "update": "⑤ update",
             "graph_call": "④ 兜底：ACLGraphWrapper.__call__ 全程", "sampler": "⑥ sampler", "forward": "model.forward（含 ④⑤）", "step": "execute_model 全步",
             "graph_call_update": "⑤ 老路径兜底：update_full_graph_params 全程（含 update）"}
    for s in STAGES:
        if s in st:
            d = st[s]
            L.append(f"| {names[s]} | {s}_ns | {d['median']} | {d['p90']} | {d['p99']} | {d['covered_steps']}/{d['all_steps']} |")
    L += ["", "## 互斥拆分（中位数相减，近似；负值说明两列不是同一集合的步）", "", "| 段 | µs |", "|---|---:|"]
    L += [f"| {n} | {v} |" for n, v in exclusive(summary)]
    L += ["", "## 按 token 数", "", "| num_tokens | 步数 | " + " | ".join(STAGES) + " |", "|---:|---:|" + "---:|" * len(STAGES)]
    for k, d in summary["by_num_tokens"].items():
        L.append(f"| {k} | {d['steps']} | " + " | ".join(str(d.get(s, "—")) for s in STAGES) + " |")
    g = summary.get("graph")
    if g and g.get("hooked") and g.get("by_num_reqs"):
        L += ["", "## 按请求数的掉图情况（graph_* 列）", "", "| num_reqs | 步数 | 掉图步数 | 重放时补齐到的 token 数 |", "|---:|---:|---:|---|"]
        for k, d in sorted(g["by_num_reqs"].items(), key=lambda kv: int(kv[0])):
            L.append(f"| {k} | {d['steps']} | {d['drop_steps']} | {', '.join(map(str, d['padded_tokens'])) or '—'} |")
    return "\n".join(L) + "\n"


def read_csv(path):
    """读 CSV。旧文件没有后加的列（NEW_COLS）时按 0 补（字符串列 hooks / graph_mode 补空串）；多余忽略。"""
    import csv
    with open(path, newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    for r in rows:
        for c in CSV_COLS:
            v = r.get(c)
            if c in STR_COLS:
                r[c] = v or ""
            else:
                r[c] = int(v) if v not in (None, "") else 0
    return rows


def cmd_summarize(args):
    labels = (args.labels or ",".join(Path(p).stem for p in args.csv)).split(",")
    out = []
    for label, path in zip(labels, args.csv):
        rows = [r for r in read_csv(path) if not r["warm"] or args.include_warmup]
        s = summarize_rows(rows)
        s.update(hooks=rows[0]["hooks"].replace("+", ", ") if rows else "", source=str(path))
        out.append((label, s))
        if args.out_dir:
            d = Path(args.out_dir); d.mkdir(parents=True, exist_ok=True)
            (d / f"{Path(path).stem}.summary.md").write_text(render_summary(s, f"S0 分环节打点 — {path}"), encoding="utf-8")
            (d / f"{Path(path).stem}.summary.json").write_text(json.dumps(s, ensure_ascii=False, indent=2), encoding="utf-8")
    if args.out_dir:
        print(f"已写出 {len(out)} 份 summary 到 {args.out_dir}")
        return 0
    if len(out) == 1:
        print(render_summary(out[0][1], f"S0 分环节打点 — {out[0][0]}"))
        return 0
    L = ["# S0 多份对比（中位数 µs）", "", "| 列 | " + " | ".join(l for l, _ in out) + " |", "|---|" + "---:|" * len(out)]
    for s in STAGES:
        L.append(f"| {s} | " + " | ".join(str((r["stages"].get(s) or {}).get("median", "—")) for _, r in out) + " |")
    L += ["", "| 段 | " + " | ".join(l for l, _ in out) + " |", "|---|" + "---:|" * len(out)]
    ex = {l: dict(exclusive(r)) for l, r in out}
    for name in ex[out[0][0]]:
        L.append(f"| {name} | " + " | ".join(str(ex[l].get(name, "—")) for l, _ in out) + " |")
    L += ["", "| 掉图步数 / 总步数（整步 decode 的步） | " + " | ".join(
        f"{r['graph']['drop_steps']} / {r['graph']['steps']}（{r['graph'].get('decode_drop_steps', '—')} / {r['graph'].get('decode_steps', '—')}）"
        if r["graph"].get("hooked") else "没有记录" for _, r in out) + " |"]
    print("\n".join(L))
    return 0


# --------------------------------------------------------------------------------------
# launch 子命令
# --------------------------------------------------------------------------------------
def cmd_launch(args):
    os.environ["VLLM_ASCEND_S0_TRACE"] = "1"   # 子进程继承；被 spawn 的引擎进程重新执行本文件顶层时据此装钩子
    install(get_tracer())
    sys.argv = ["vllm", *args.vllm_args]
    import runpy
    # alter_sys 必须为 False：若为 True，sys.modules["__main__"] 会被换成 vllm 的入口模块，之后 spawn 出来的
    # 引擎子进程重新导入的就是 vllm 的入口而不是本文件，下面的钩子安装代码不会执行（真机上踩过）。
    # 为 False 时等价于 python -m vllm.entrypoints.cli.main，且主模块仍是本文件。
    runpy.run_module("vllm.entrypoints.cli.main", run_name="__main__", alter_sys=False)
    return 0


# --------------------------------------------------------------------------------------
# selftest：假对象
# --------------------------------------------------------------------------------------
def _selftest():
    import tempfile
    ok = True

    def check(name, cond):
        nonlocal ok
        print(f"{'通过' if cond else '不通过'}  {name}")
        ok = ok and bool(cond)
    # 掉图记录用的假对象：vLLM 的 CudagraphDispatcher / BatchDescriptor / CUDAGraphMode，forward_context
    import enum

    class Mode(enum.Enum):
        NONE = 0
        PIECEWISE = 1
        FULL = 2
        FULL_DECODE_ONLY = 3

    class Desc:
        def __init__(self, num_tokens, num_reqs=None):
            self.num_tokens, self.num_reqs = num_tokens, num_reqs

        def __hash__(self):
            return hash((self.num_tokens, self.num_reqs))

        def __eq__(self, o):
            return isinstance(o, Desc) and (self.num_tokens, self.num_reqs) == (o.num_tokens, o.num_reqs)

    class Entry:
        aclgraph = None

    class Ctx:
        def __init__(self, mode, desc):
            self.cudagraph_runtime_mode, self.batch_descriptor = mode, desc

    STATE = {"ctx": None}   # 当前步的 forward_context（假 runner 每步写、假 wrapper 每步读）

    def fake_get_ctx():
        return STATE["ctx"]

    class FakeDispatcher:
        """照 vLLM v0.23.0 CudagraphDispatcher.dispatch：超过最大捕获大小 → (NONE, 不补齐)；否则补齐到最近的捕获大小。"""
        sizes = (1, 2, 4, 8, 16)

        def dispatch(self, num_tokens, **kwargs):
            if num_tokens > max(self.sizes):
                return Mode.NONE, Desc(num_tokens)
            return Mode.FULL, Desc(next(s for s in self.sizes if s >= num_tokens), num_tokens)

    # 假的 vllm_ascend 对象
    class Builder:
        calls = 0

        def build(self, *a, **k):
            Builder.calls += 1
            time.sleep(0.0005)
            return "meta"

    class Graph:
        def replay(self):
            time.sleep(0.0007)

        def resolve_tasks(self, src):
            time.sleep(0.0003)
            return ()

        def update(self, stream, tasks):
            time.sleep(0.0009)

    class Stream:
        def synchronize(self):
            time.sleep(0.0011)

    class Wrapper:
        """照 vllm-ascend 0.23.0 ACLGraphWrapper.__call__ 的三条路写的假 wrapper：不用图 / 捕获 / 重放。"""
        runtime_mode = Mode.FULL   # FULL_DECODE_ONLY 配置下，forward_context 里的运行时模式和整图 wrapper 都是 FULL

        def __init__(self, fn):
            self.fn = fn
            self.concrete_aclgraph_entries = {}

        def __call__(self, *a, **k):
            ctx = fake_get_ctx()
            if ctx is None or ctx.cudagraph_runtime_mode == Mode.NONE or ctx.cudagraph_runtime_mode != self.runtime_mode:
                return self.fn(*a, **k)          # 不用图
            entry = self.concrete_aclgraph_entries.get(ctx.batch_descriptor)
            if entry is None or entry.aclgraph is None:
                self.concrete_aclgraph_entries.setdefault(ctx.batch_descriptor, Entry()).aclgraph = object()
                return self.fn(*a, **k)          # 捕获
            Stream().synchronize()               # 重放
            g = Graph()
            g.replay()
            g.resolve_tasks(None)
            g.update(None, ())
            return self.fn(*a, **k)

    class Sampler:
        def __call__(self, *a, **k):
            time.sleep(0.0002)
            return "tok"

    class Model:
        def __init__(self):
            self.wrapped = Wrapper(lambda *a, **k: "out")

        def forward(self, *a, **k):
            return self.wrapped(*a, **k)

    class Runner:
        def __init__(self):
            self.model, self.sampler = Model(), Sampler()
            self.prepare_inputs = self._prep
            self.cudagraph_dispatcher = FakeDispatcher()   # 同 vLLM：model_runner 持有一个 dispatcher

        def _prep(self, batch):
            Builder().build()
            time.sleep(0.0004)
            return batch

        def execute_model(self, scheduler_output, intermediate_tensors=None, dummy_run=False):
            self.prepare_inputs(scheduler_output)
            # 同 vLLM：先问 dispatcher 这一步用哪种图模式、补齐到多大，再带着 forward_context 调 model.forward
            STATE["ctx"] = Ctx(*self.cudagraph_dispatcher.dispatch(scheduler_output.total_num_scheduled_tokens))
            out = self.model.forward(out=None)
            return self.sampler(out, None)

    class Sched:
        def __init__(self, n, t):
            self.num_scheduled_tokens = list(range(n))
            self.total_num_scheduled_tokens = t

    with tempfile.TemporaryDirectory() as d:
        os.environ["S0_TRACE_DIR"] = d
        tracer = Tracer(d, log_every=10, warmup_steps=5)
        spec = {"builder_cls": Builder, "graph_cls": Graph, "stream_cls": Stream, "wrapper_cls": Wrapper,
                "dispatcher_cls": FakeDispatcher, "forward_context_fn": fake_get_ctx}
        wrap_execute_model(tracer, Runner, spec)
        r = Runner()
        r.execute_model(Sched(8, 8), dummy_run=True)       # 预热类调用：不计
        toks = [8 + i % 3 + (16 if i % 5 == 4 and i != 24 else 0) for i in range(25)]   # 每 5 步有 1 步超过最大捕获大小 → 掉图（最后一步保留为命中）
        for t in toks:
            r.execute_model(Sched(8, t))
        tracer.finish()
        csvs = list(Path(d).glob("*.csv"))
        check("写出了 CSV / summary.json / summary.md", len(csvs) == 1 and len(list(Path(d).glob("*.summary.json"))) == 1 and len(list(Path(d).glob("*.summary.md"))) == 1)
        rows = read_csv(csvs[0])
        check("25 步全记、dummy_run 那步没记", len(rows) == 25 and rows[0]["step_idx"] == 0)
        all_hooks = {"prep", "build", "sync", "replay", "resolve", "update", "graph_call", "sampler", "forward", "step", "graph_hit_wrapper", "graph_hit_dispatch"}
        check(f"钩子全挂上（{sorted(all_hooks)}）", set(rows[-1]["hooks"].split("+")) == all_hooks and not tracer.failed)
        last = rows[-1]
        check("每步 build 1 次、sync 1 次", last["build_calls"] == 1 and last["sync_calls"] == 1 and last["prep_calls"] == 1)
        check("嵌套关系成立：build < prep；sync+replay+resolve+update ≤ graph_call ≤ forward ≤ step",
              last["build_ns"] < last["prep_ns"] and last["sync_ns"] + last["replay_ns"] + last["resolve_ns"] + last["update_ns"] <= last["graph_call_ns"] <= last["forward_ns"] <= last["step_ns"])
        check("prep 之外还有时间（step > prep + forward + sampler）", last["step_ns"] > last["prep_ns"] + last["forward_ns"] + last["sampler_ns"])
        check("warm 标记：前 5 步 warm=1", [x["warm"] for x in rows[:6]] == [1, 1, 1, 1, 1, 0])
        # 掉图记录：dispatch 钩子记模式，wrapper 钩子记 重放 / 捕获 / 不用图
        exp_drop = [i for i, t in enumerate(toks) if t > 16]
        got_drop = [x["step_idx"] for x in rows if x["graph_replay_calls"] == 0 and x["graph_capture_calls"] == 0]
        def kind(x):
            return "replay" if x["graph_replay_calls"] else "capture" if x["graph_capture_calls"] else "nograph"
        check(f"掉图记录：超过最大捕获大小（16）的 {len(exp_drop)} 步 graph_mode=NONE、graph_nograph_calls=1；其余 {25 - len(exp_drop)} 步 mode=FULL、重放或捕获",
              got_drop == exp_drop and all(kind(x) == "nograph" and x["graph_mode"] == "NONE" and x["graph_nograph_calls"] == 1 for x in rows if x["step_idx"] in exp_drop)
              and all(kind(x) in ("replay", "capture") and x["graph_mode"] == "FULL" and x["graph_nograph_calls"] == 0 for x in rows if x["step_idx"] not in exp_drop))
        first16 = [x["step_idx"] for x in rows if toks[x["step_idx"]] in (9, 10)]
        check("掉图记录：8 个 token 的图在 dummy_run 预热时已捕获 → 第 0 步直接重放（补齐 8）；补齐到 16 的图在第一次遇到时捕获（第 1、2 步），之后重放",
              kind(rows[0]) == "replay" and rows[0]["graph_padded_tokens"] == 8 and [x["step_idx"] for x in rows if kind(x) == "capture"] == first16[:2]
              and all(x["graph_padded_tokens"] == 16 for x in rows if x["step_idx"] in first16) and kind(rows[first16[2]]) == "replay")
        check("掉图记录：wrapper 走不用图那条路时返回值照常（掉图的步也有 sampler 输出）", last["sampler_ns"] > 0)
        # 汇总
        s = summarize_rows([x for x in rows if not x["warm"]])
        med = lambda k: s["stages"][k]["median"]
        check("汇总剔除了 warmup：20 步", s["steps"] == 20)
        # 各环节里放了不同长度的 sleep：顺序必须对（time.sleep 只保证不少于），绝对值只查下限
        check("各环节计时顺序对：sampler < build < replay < update < sync，且都 > 150 µs",
              med("sampler") < med("build") < med("replay") < med("update") < med("sync") and med("sampler") > 150)
        ex = dict(exclusive(s))
        check("互斥拆分里 ①② = prep − build > 0，forward 其余 ≥ 0", ex["①② 输入准备（不含 ③）"] > 0 and ex["forward 其余部分（forward − ④⑤，含非图层 eager 执行的主机时间）"] >= 0)
        check("by_num_tokens 有 6 组（8, 9, 10 和各 +16）", len(s["by_num_tokens"]) == 6)
        # 掉图汇总（只算去掉 warmup 的 20 步）
        g = s["graph"]
        exp_drop_warm = [i for i, t in enumerate(toks) if t > 16 and i >= 5]
        check(f"掉图汇总：掉图步数 / 总步数 = {len(exp_drop_warm)} / 20；整步 decode（num_tokens == num_reqs=8）的步里掉图 "
              f"{sum(1 for i in exp_drop_warm if toks[i] == 8)} / {sum(1 for i, t in enumerate(toks) if t == 8 and i >= 5)} 个",
              g["hooked"] and g["steps"] == 20 and g["drop_steps"] == len(exp_drop_warm)
              and g["decode_drop_steps"] == sum(1 for i in exp_drop_warm if toks[i] == 8) and g["decode_steps"] == sum(1 for i, t in enumerate(toks) if t == 8 and i >= 5))
        check("summary.md 里有「掉图步数 / 总步数」一行和按请求数的掉图表", f"掉图步数 / 总步数：{len(exp_drop_warm)} / 20" in render_summary(s, "t") and "## 按请求数的掉图情况" in render_summary(s, "t"))
        sj = json.loads(json.dumps(s))  # 可序列化
        check("汇总 json 里有 graph 段、modes 含 NONE 和 FULL", sj["graph"]["modes"] == ["FULL", "NONE"] and "8" in sj["graph"]["by_num_reqs"])
        # 汇总子命令
        md = render_summary(s, "t")
        check("summary.md 有互斥拆分表和按 token 表", "## 互斥拆分" in md and "## 按 token 数" in md)
        check("主路径（有 UpdatableGraph）：兜底钩子没有被装上", "update_v1" not in tracer.hooks and "graph_call_update" not in tracer.hooks)
    # 老路径 ⑤（vllm-ascend 0.23–0.28）：没有 UpdatableGraph，兜底钩子按类名 / 函数名匹配
    import types

    class AscendAttentionBackendImpl:
        @staticmethod
        def update_graph_params(stream, ctx, *a):
            time.sleep(0.0009)
            return "updated"

    class OtherBackendImpl:  # 名字不符：不能被挂上
        @staticmethod
        def update_graph_params(*a):
            return "other"
    other_orig = OtherBackendImpl.__dict__["update_graph_params"]

    class Backend:
        def get_impl_cls(self):
            return AscendAttentionBackendImpl

    acl_graph = types.ModuleType("fake_acl_graph")

    def update_full_graph_params(attn_backend, *a):
        time.sleep(0.0001)
        return attn_backend.get_impl_cls().update_graph_params(None, None)
    acl_graph.update_full_graph_params = update_full_graph_params

    class OldWrapper:
        runtime_mode = Mode.FULL   # FULL_DECODE_ONLY 配置下，forward_context 里的运行时模式和整图 wrapper 都是 FULL

        def __init__(self):
            self.concrete_aclgraph_entries = {}

        def __call__(self, *a, **k):
            ctx = fake_get_ctx()
            if ctx is None or ctx.cudagraph_runtime_mode != self.runtime_mode:
                return None                       # 不用图（0.23：runtime_mode 是 NONE 或不匹配 → 直接调 runnable）
            if ctx.batch_descriptor not in self.concrete_aclgraph_entries:
                self.concrete_aclgraph_entries[ctx.batch_descriptor] = Entry()   # 捕获
            self.concrete_aclgraph_entries[ctx.batch_descriptor].aclgraph = object()
            Stream().synchronize()
            return acl_graph.update_full_graph_params(Backend())   # 重放前后的老路径 ⑤

    class OldModel:
        def __init__(self):
            self.wrapped = OldWrapper()

        def forward(self, *a, **k):
            return self.wrapped(*a, **k)

    class OldRunner:
        def __init__(self):
            self.model, self.sampler = OldModel(), Sampler()
            self.prepare_inputs = lambda batch: batch
            self.cudagraph_dispatcher = FakeDispatcher()

        def execute_model(self, scheduler_output, intermediate_tensors=None, dummy_run=False):
            self.prepare_inputs(scheduler_output)
            STATE["ctx"] = Ctx(*self.cudagraph_dispatcher.dispatch(scheduler_output.total_num_scheduled_tokens))
            out = self.model.forward(out=None)
            return self.sampler(out, None)
    with tempfile.TemporaryDirectory() as d:
        tracer = Tracer(d, log_every=10, warmup_steps=0)
        # impl_cls 故意不给：验证 update_full_graph_params 包装里借 args[0].get_impl_cls() 懒挂
        spec = {"builder_cls": None, "graph_cls": None, "stream_cls": Stream, "wrapper_cls": OldWrapper, "impl_cls": None, "acl_graph_mod": acl_graph,
                "dispatcher_cls": FakeDispatcher, "forward_context_fn": fake_get_ctx}
        wrap_execute_model(tracer, OldRunner, spec)
        r = OldRunner()
        for _ in range(6):
            r.execute_model(Sched(4, 4))
        tracer.finish()
        rows = read_csv(next(Path(d).glob("*.csv")))
        hooks = set(rows[-1]["hooks"].split("+"))
        last = rows[-1]
        check("老路径：挂上了 update_v1 / graph_call_update，没有装 replay / resolve / update（没有 UpdatableGraph）",
              {"update_v1", "graph_call_update", "graph_call", "sync"} <= hooks and not ({"replay", "resolve", "update"} & hooks)
              and not ({"update_v1", "graph_call_update"} & set(tracer.failed)))
        check("老路径：update_ns > 0，graph_call_update_ns ≥ update_ns，sync 仍计 1 次，replay_ns = 0",
              last["update_ns"] > 0 and last["graph_call_update_ns"] >= last["update_ns"] > 0 and last["sync_calls"] == 1 and last["sync_ns"] > 0 and last["replay_ns"] == 0)
        check("老路径：懒挂后 update_graph_params 的返回值原样透传", AscendAttentionBackendImpl.update_graph_params(None, None) == "updated")
        check("名字不符的类没有被碰", OtherBackendImpl.__dict__["update_graph_params"] is other_orig)
        s = summarize_rows(rows)
        ex = dict(exclusive(s))
        check("老路径汇总：互斥拆分里有 update_full_graph_params 一行，summary.md 有 graph_call_update 列",
              ex.get("⑤ 老路径：update_full_graph_params 全程（含 update；仅钩子 update_v1 / graph_call_update 在时有值）", 0) > 0 and "graph_call_update_ns" in render_summary(s, "t"))
        # 旧 CSV（没有 graph_call_update_ns 列）仍能读、能汇总
        old_csv = Path(d) / "old.csv"
        old_cols = [c for c in CSV_COLS if c not in NEW_COLS]
        old_csv.write_text(",".join(old_cols) + "\n" + ",".join(str(last[c]) for c in old_cols) + "\n", encoding="utf-8")
        old_rows = read_csv(old_csv)
        check("旧 CSV（没有新列）可读：缺的列按 0 补，summarize 不报错", old_rows[0]["graph_call_update_ns"] == 0 and old_rows[0]["update_ns"] == last["update_ns"]
              and summarize_rows(old_rows)["steps"] == 1)
        check("旧 CSV 没有掉图列：graph_mode 为空串、graph 汇总标记为未记录、summary.md 写明「没有」",
              old_rows[0]["graph_mode"] == "" and not summarize_rows(old_rows)["graph"]["hooked"] and "掉图记录：没有" in render_summary(summarize_rows(old_rows), "t"))
        check("老路径（0.23）的掉图记录：6 步都挂上了 graph_hit_wrapper / graph_hit_dispatch；第 1 步捕获、后 5 步重放，补齐到 4",
              {"graph_hit_wrapper", "graph_hit_dispatch"} <= hooks and rows[0]["graph_capture_calls"] == 1 and all(x["graph_replay_calls"] == 1 and x["graph_padded_tokens"] == 4 for x in rows[1:])
              and summarize_graph(rows)["drop_steps"] == 0)
        # 名字都对不上：只记原因，不抛出
        tracer2 = Tracer(Path(d) / "t3", log_every=10, warmup_steps=0)
        install_class_hooks(tracer2, {"builder_cls": None, "graph_cls": None, "stream_cls": None, "wrapper_cls": None, "impl_cls": OtherBackendImpl, "acl_graph_mod": None})
        check("类名 / 模块函数都对不上：update_v1、graph_call_update 记为失败，不抛出", "update_v1" in tracer2.failed and "graph_call_update" in tracer2.failed and not tracer2.hooks)
        check("掉图钩子都拿不到类：graph_hit_dispatch / graph_hit_wrapper 记为「没挂上」，不抛出",
              all(tracer2.failed.get(k, "").startswith("没挂上") for k in (GRAPH_HIT_DISPATCH, GRAPH_HIT_WRAPPER)) and tracer2.graph_hit_unavailable())
        tracer2.begin_step(1, 1, False); tracer2.end_step()
        check("没挂上时这一步的 graph_mode 写「没挂上」，汇总里写明「没有记录」", tracer2.rows[0]["graph_mode"] == "没挂上" and "掉图记录：没有" in graph_line(summarize_graph(tracer2.rows)))
        tracer2.finish()
        # wrapper 拿到了但不是 0.23 的样子（没有 runtime_mode）：调用照常、只记原因
        class OddWrapper:
            def __call__(self, x):
                return x + 1
        tracer3 = Tracer(Path(d) / "t4", log_every=10, warmup_steps=0)
        install_graph_hit_hooks(tracer3, {"wrapper_cls": OddWrapper, "dispatcher_cls": None, "forward_context_fn": lambda: Ctx(Mode.FULL, Desc(1))})
        tracer3.begin_step(1, 1, False)
        check("wrapper 不是 0.23 的样子：钩子挂上了、调用照常返回，判断不了的那次记原因不抛出",
              GRAPH_HIT_WRAPPER in tracer3.hooks and OddWrapper()(1) == 2 and tracer3.failed.get(GRAPH_HIT_WRAPPER + "_record") and not tracer3.rows)
        tracer3.local.cur = None
    # import 钩子：假包
    with tempfile.TemporaryDirectory() as d:
        pkg = Path(d) / "fakeva"; (pkg / "worker").mkdir(parents=True)
        (pkg / "__init__.py").write_text(""); (pkg / "worker" / "__init__.py").write_text("")
        (pkg / "worker" / "model_runner.py").write_text(
            "class NPUModelRunner:\n    def execute_model(self, s, *a, **k):\n        return 'ran'\n")
        sys.path.insert(0, d)
        try:
            tracer = Tracer(Path(d) / "t2", log_every=10, warmup_steps=0)
            install(tracer, "fakeva.worker.model_runner", lambda: {})
            import importlib
            m = importlib.import_module("fakeva.worker.model_runner")
            r = m.NPUModelRunner()

            class S:
                num_scheduled_tokens = [1]
                total_num_scheduled_tokens = 1
            check("import 钩子在模块导入后生效：execute_model 被包了", r.execute_model(S()) == "ran" and len(tracer.rows) == 1 and tracer.rows[0]["step_ns"] > 0)
            tracer.finish()
        finally:
            sys.path.remove(d)
            sys.meta_path[:] = [h for h in sys.meta_path if not isinstance(h, ImportHook)]
    check("没钩子的列不会出现在汇总里（没有 Sampler 的类不会被伪造出 sampler）", "sampler" in s["stages"] and "graph_call" in s["stages"])
    print("s0_tracer.py 自检：" + ("通过" if ok else "不通过"))
    return 0 if ok else 1


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--selftest", action="store_true")
    sub = ap.add_subparsers(dest="cmd")
    l = sub.add_parser("launch", help="代替 vllm：launch serve …")
    l.add_argument("vllm_args", nargs=argparse.REMAINDER)
    s = sub.add_parser("summarize", help="汇总 CSV")
    s.add_argument("csv", nargs="+")
    s.add_argument("--labels", help="逗号分隔，和 csv 一一对应，如 A,B")
    s.add_argument("--out-dir", help="每份各写一个 .summary.md/.json（不给则打印对比表）")
    s.add_argument("--include-warmup", action="store_true")
    args = ap.parse_args()
    if args.selftest:
        return _selftest()
    if args.cmd == "launch":
        return cmd_launch(args)
    if args.cmd == "summarize":
        return cmd_summarize(args)
    ap.print_help()
    return 2


# 被 spawn 的子进程会把本文件当 __main__ 重新导入（multiprocessing 的 prepare 机制）：环境变量在，钩子就在。
# fork 出来的子进程直接继承已装好的钩子。
if os.environ.get("VLLM_ASCEND_S0_TRACE") == "1" and __name__ != "__main__":
    try:
        install(get_tracer())
    except Exception:  # noqa: BLE001
        _log("装钩子失败：\n" + traceback.format_exc())

if __name__ == "__main__":
    sys.exit(main())
