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

RUNNER_MODULE = "vllm_ascend.worker.model_runner"
STAGES = ("prep", "build", "sync", "replay", "resolve", "update", "graph_call", "sampler", "forward", "step", "graph_call_update")
CALLS = ("prep", "build", "sync")
# 新加的列放在 STAGES 末尾；旧 CSV 没有这些列，read_csv 按 0 补
NEW_COLS = ("graph_call_update_ns",)
# 老路径 ⑤ 的两个符号（按名字匹配，不依赖具体版本）
OLD_PATH_IMPL_NAME = "AscendAttentionBackendImpl"
OLD_PATH_IMPL_METHOD = "update_graph_params"
OLD_PATH_MODULE_FN = "update_full_graph_params"
CSV_COLS = (["step_idx", "wall_start_ns", "num_reqs", "num_tokens", "dummy_run", "warm"]
            + [f"{s}_ns" for s in STAGES] + [f"{c}_calls" for c in CALLS] + ["hooks"])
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
        self.step_idx += 1
        self.local.cur = cur
        self.local.t0 = time.perf_counter_ns()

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


def install(tracer, target_module=RUNNER_MODULE, spec_factory=real_spec):
    if target_module in _INSTALLED:
        return
    _INSTALLED.add(target_module)

    def on_import(name, module):
        cls = pick_runner_cls(module)
        if cls is None:
            _log(f"{name} 里找不到 ModelRunner 类，放弃打点")
            return
        wrap_execute_model(tracer, cls, spec_factory())
        _log(f"已给 {cls.__name__}.execute_model 挂上打点；输出目录 {tracer.out_dir}")
    sys.meta_path.insert(0, ImportHook(target_module, on_import))
    if target_module in sys.modules:  # 已经导入过（例如 fork 出来的子进程）
        on_import(target_module, sys.modules[target_module])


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
    return out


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
         f"- 挂上的钩子：{summary.get('hooks')}；没挂上的：{summary.get('failed_hooks') or '无'}", "",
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
    return "\n".join(L) + "\n"


def read_csv(path):
    """读 CSV。旧文件没有后加的列（NEW_COLS）时按 0 补，hooks 缺时为空串；多余忽略。"""
    import csv
    with open(path, newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    for r in rows:
        for c in CSV_COLS:
            v = r.get(c)
            if c == "hooks":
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
    runpy.run_module("vllm.entrypoints.cli.main", run_name="__main__", alter_sys=True)  # 等价于 python -m vllm.entrypoints.cli.main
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
        def __init__(self, fn):
            self.fn = fn

        def __call__(self, *a, **k):
            Stream().synchronize()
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

        def _prep(self, batch):
            Builder().build()
            time.sleep(0.0004)
            return batch

        def execute_model(self, scheduler_output, intermediate_tensors=None, dummy_run=False):
            self.prepare_inputs(scheduler_output)
            out = self.model.forward(out=None)
            return self.sampler(out, None)

    class Sched:
        def __init__(self, n, t):
            self.num_scheduled_tokens = list(range(n))
            self.total_num_scheduled_tokens = t

    with tempfile.TemporaryDirectory() as d:
        os.environ["S0_TRACE_DIR"] = d
        tracer = Tracer(d, log_every=10, warmup_steps=5)
        spec = {"builder_cls": Builder, "graph_cls": Graph, "stream_cls": Stream, "wrapper_cls": Wrapper}
        wrap_execute_model(tracer, Runner, spec)
        r = Runner()
        r.execute_model(Sched(8, 8), dummy_run=True)       # 预热类调用：不计
        for i in range(25):
            r.execute_model(Sched(8, 8 + i % 3))
        tracer.finish()
        csvs = list(Path(d).glob("*.csv"))
        check("写出了 CSV / summary.json / summary.md", len(csvs) == 1 and len(list(Path(d).glob("*.summary.json"))) == 1 and len(list(Path(d).glob("*.summary.md"))) == 1)
        rows = read_csv(csvs[0])
        check("25 步全记、dummy_run 那步没记", len(rows) == 25 and rows[0]["step_idx"] == 0)
        all_hooks = {"prep", "build", "sync", "replay", "resolve", "update", "graph_call", "sampler", "forward", "step"}
        check(f"钩子全挂上（{sorted(all_hooks)}）", set(rows[-1]["hooks"].split("+")) == all_hooks and not tracer.failed)
        last = rows[-1]
        check("每步 build 1 次、sync 1 次", last["build_calls"] == 1 and last["sync_calls"] == 1 and last["prep_calls"] == 1)
        check("嵌套关系成立：build < prep；sync+replay+resolve+update ≤ graph_call ≤ forward ≤ step",
              last["build_ns"] < last["prep_ns"] and last["sync_ns"] + last["replay_ns"] + last["resolve_ns"] + last["update_ns"] <= last["graph_call_ns"] <= last["forward_ns"] <= last["step_ns"])
        check("prep 之外还有时间（step > prep + forward + sampler）", last["step_ns"] > last["prep_ns"] + last["forward_ns"] + last["sampler_ns"])
        check("warm 标记：前 5 步 warm=1", [x["warm"] for x in rows[:6]] == [1, 1, 1, 1, 1, 0])
        # 汇总
        s = summarize_rows([x for x in rows if not x["warm"]])
        med = lambda k: s["stages"][k]["median"]
        check("汇总剔除了 warmup：20 步", s["steps"] == 20)
        # 各环节里放了不同长度的 sleep：顺序必须对（time.sleep 只保证不少于），绝对值只查下限
        check("各环节计时顺序对：sampler < build < replay < update < sync，且都 > 150 µs",
              med("sampler") < med("build") < med("replay") < med("update") < med("sync") and med("sampler") > 150)
        ex = dict(exclusive(s))
        check("互斥拆分里 ①② = prep − build > 0，forward 其余 ≥ 0", ex["①② 输入准备（不含 ③）"] > 0 and ex["forward 其余部分（forward − ④⑤，含非图层 eager 执行的主机时间）"] >= 0)
        check("by_num_tokens 有 3 组", len(s["by_num_tokens"]) == 3)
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
        def __call__(self, *a, **k):
            Stream().synchronize()
            return acl_graph.update_full_graph_params(Backend())

    class OldModel:
        def __init__(self):
            self.wrapped = OldWrapper()

        def forward(self, *a, **k):
            return self.wrapped(*a, **k)

    class OldRunner:
        def __init__(self):
            self.model, self.sampler = OldModel(), Sampler()
            self.prepare_inputs = lambda batch: batch

        def execute_model(self, scheduler_output, intermediate_tensors=None, dummy_run=False):
            self.prepare_inputs(scheduler_output)
            out = self.model.forward(out=None)
            return self.sampler(out, None)
    with tempfile.TemporaryDirectory() as d:
        tracer = Tracer(d, log_every=10, warmup_steps=0)
        # impl_cls 故意不给：验证 update_full_graph_params 包装里借 args[0].get_impl_cls() 懒挂
        spec = {"builder_cls": None, "graph_cls": None, "stream_cls": Stream, "wrapper_cls": OldWrapper, "impl_cls": None, "acl_graph_mod": acl_graph}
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
        # 名字都对不上：只记原因，不抛出
        tracer2 = Tracer(Path(d) / "t3", log_every=10, warmup_steps=0)
        install_class_hooks(tracer2, {"builder_cls": None, "graph_cls": None, "stream_cls": None, "wrapper_cls": None, "impl_cls": OtherBackendImpl, "acl_graph_mod": None})
        check("类名 / 模块函数都对不上：update_v1、graph_call_update 记为失败，不抛出", "update_v1" in tracer2.failed and "graph_call_update" in tracer2.failed and not tracer2.hooks)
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
