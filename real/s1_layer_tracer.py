#!/usr/bin/env python3
"""S1 逐次调用打点（真机）：不改 vllm-ascend 任何文件，把 ⑤（图参数更新）里 `UpdatableGraph.update` 的每一步拆到每一次调用。

    AB_S1=1 python3 s1_layer_tracer.py launch serve <vllm serve 的参数…>   # 代替 `vllm serve`
    python3 s1_layer_tracer.py summarize s1_trace/*.csv [--labels A,B]
    python3 s1_layer_tracer.py --selftest                                    # 不依赖 NPU

每个解码步，主机侧对每一层做四件事（`GraphUpdateTask.apply`）：
    begin   torch.npu.graph_task_update_begin(update_stream, handle)
    op      算子(**kwargs)          FIA：npu_fused_infer_attention_score.out；PA：_npu_paged_attention
    end     torch.npu.graph_task_update_end(update_stream)
    record  event.record(update_stream)
本脚本对这四次调用分别用 perf_counter_ns() 计时，每步写一行 CSV。另外在更新流上前后各记一个事件，
下一步开始时读出上一步这两个事件之间的时长（dev_us），近似为这一串更新在设备上的执行时间。

每行一步：step_idx, wall_start_ns, n_tasks, update_ns, ws_ns, begin_ns, op_ns, end_ns, rec_ns, loop_ns, dev_us, ops
    update_ns  update() 内部总时间（不含本脚本的开销）；loop_ns = update_ns − ws − begin − op − end − rec，是循环本身的开销
    ops        算子计数，形如 fia=28 或 pa=28（多种混用时用 + 连接）
时间单位 ns（dev_us 是 µs）。前 S1_WARMUP_STEPS 步标 warm=1，汇总默认剔除。

和 s0_tracer.py 的关系：s0_tracer 量的是 resolve_tasks / update 两个整段；本脚本只包 `GraphUpdateTask.apply`
和 `UpdatableGraph.update`，两个脚本可以同时开（本脚本每个任务多 4 次 perf_counter_ns，约 0.2 µs，
会计入 s0_tracer 的 update 一段）。
"""
import argparse
import atexit
import csv
import contextlib
import importlib.abc
import importlib.machinery
import os
import statistics
import sys
import threading
import time
import traceback
from collections import Counter
from pathlib import Path

TARGET = "vllm_ascend.compilation.updatable_graph"
COLS = ["step_idx", "wall_start_ns", "warm", "n_tasks", "update_ns", "ws_ns", "begin_ns", "op_ns", "end_ns", "rec_ns", "loop_ns", "dev_us", "ops"]
OP_NAMES = {"npu_fused_infer_attention_score": "fia", "npu_fused_infer_attention_score_v2": "fia2", "_npu_paged_attention": "pa"}


def op_tag(op):
    """算子对象 → 短名。torch_npu 的 `.out` 变体 __name__ 可能是 "xxx.out" 或 "xxx_out"，两种都认。"""
    n = (getattr(op, "__name__", "") or "").replace(".", "_")
    for k, v in OP_NAMES.items():
        if n in (k, k + "_out"):
            return v
    return n or type(op).__name__


class LayerTracer:
    def __init__(self, out_dir, warmup=50):
        self.dir = Path(out_dir)
        self.dir.mkdir(parents=True, exist_ok=True)
        self.warmup = warmup
        self.lock = threading.Lock()
        self.rows = []
        self.acc = None
        self.pending = None   # (ev_a, ev_b)：上一步的设备计时事件，下一步读
        self.step = 0
        self.pid = os.getpid()
        self.path = self.dir / f"s1_{int(time.time())}_{self.pid}.csv"
        self.f = self.path.open("w", newline="", buffering=1)
        self.w = csv.writer(self.f)
        self.w.writerow(COLS)
        atexit.register(self.close)

    def close(self):
        try:
            self.f.flush()
        except Exception:  # noqa: BLE001
            pass



def install(tracer):
    """给已经导入的 vllm_ascend.compilation.updatable_graph 装钩子。返回挂上的钩子名列表。"""
    mod = sys.modules[TARGET]
    torch = sys.modules["torch"]
    npu = torch.npu
    Task = mod.GraphUpdateTask
    Graph = mod.UpdatableGraph
    pc = time.perf_counter_ns
    orig_apply = Task.apply
    orig_update = Graph.update
    hooks = []

    class _Ws:
        v = 0   # 这一步里查 workspace 花的时间

    def apply(self, update_stream):
        a = pc()
        acc = tracer.acc
        if acc is None:   # 不在 update() 里（不应发生）：走原路径
            return orig_apply(self, update_stream)
        npu.graph_task_update_begin(update_stream, self.handle)
        b = pc()
        self.operation(**self.kwargs)
        c = pc()
        npu.graph_task_update_end(update_stream)
        d = pc()
        self.event.record(update_stream)
        e = pc()
        acc[0] += b - a
        acc[1] += c - b
        acc[2] += d - c
        acc[3] += e - d
        acc[4] += 1
        acc[5][op_tag(self.operation)] += 1

    def update(self, update_stream, resolved_tasks):
        ws = _Ws()
        dev = ""
        if tracer.pending is not None:
            ea, eb = tracer.pending
            if eb.query():
                dev = f"{ea.elapsed_time(eb) * 1000:.1f}"
            tracer.pending = None
        t0 = pc()
        get_ws = sys.modules["torch_npu"]._npu_paged_attention_get_workspace
        acc = [0, 0, 0, 0, 0, Counter()]
        tracer.acc = acc
        ea = npu.Event(enable_timing=True)
        eb = npu.Event(enable_timing=True)
        with npu.stream(update_stream):
            ea.record(update_stream)
            t1 = pc()
            ws_buffer = {}
            pa_op = sys.modules["torch_npu"]._npu_paged_attention
            get_key = mod._get_ws_key
            for task in resolved_tasks:
                if task.operation == pa_op:
                    ws_key = get_key(task.kwargs)
                    if ws_buffer.get(ws_key) is None:
                        ws_kwargs = task.kwargs.copy()
                        ws_kwargs.pop("workspace")
                        w0 = pc()
                        ws_buffer[ws_key] = get_ws(**ws_kwargs)
                        ws.v += pc() - w0
                    task.kwargs["workspace"] = ws_buffer[ws_key]
                task.apply(update_stream)
            t2 = pc()
            eb.record(update_stream)
        t3 = pc()
        tracer.acc = None
        tracer.pending = (ea, eb)
        loop = (t2 - t1) - acc[0] - acc[1] - acc[2] - acc[3] - ws.v
        with tracer.lock:
            tracer.w.writerow([tracer.step, time.time_ns(), int(tracer.step < tracer.warmup), acc[4], t3 - t0, ws.v,
                               acc[0], acc[1], acc[2], acc[3], loop, dev, "+".join(f"{k}={v}" for k, v in sorted(acc[5].items()))])
            tracer.step += 1

    Task.apply = apply
    Graph.update = update
    hooks += ["GraphUpdateTask.apply", "UpdatableGraph.update"]
    if orig_update.__doc__:
        update.__doc__ = orig_update.__doc__
    return hooks


class ImportHook(importlib.abc.MetaPathFinder):
    """等目标模块被导入后再装钩子（vllm_ascend 的 import 顺序不受影响）。"""

    def __init__(self, tracer):
        self.tracer = tracer

    def find_spec(self, fullname, path=None, target=None):
        if fullname != TARGET:
            return None
        for finder in sys.meta_info:
            if finder is self:
                continue
            spec = finder.find_spec(fullname, path, target) if hasattr(finder, "find_spec") else None
            if spec is not None:
                break
        else:
            return None
        orig_exec = spec.loader.exec_module

        def exec_module(module, _orig=orig_exec, _spec=spec):
            _orig(module)
            try:
                hooks = install(self.tracer)
                print(f"[s1] 已装钩子 {hooks}（pid {os.getpid()}）→ {self.tracer.path}", file=sys.stderr, flush=True)
            except Exception:  # noqa: BLE001
                print("[s1] 装钩子失败：\n" + traceback.format_exc(), file=sys.stderr, flush=True)

        spec.loader.exec_module = exec_module
        return spec


_TRACER = None


def get_tracer():
    global _TRACER
    if _TRACER is None:
        _TRACER = LayerTracer(os.environ.get("S1_TRACE_DIR", "s1_trace"), int(os.environ.get("S1_WARMUP_STEPS", "50")))
    return _TRACER


def read_csv(path):
    with open(path, newline="") as f:
        return [dict(r) for r in csv.DictReader(f)]


def med(xs):
    return statistics.median(xs) if xs else 0.0


def summarize_rows(rows):
    rows = [r for r in rows if r.get("warm") != "1"] or rows
    out = {"steps": len(rows)}
    for c in ("n_tasks", "update_ns", "ws_ns", "begin_ns", "op_ns", "end_ns", "rec_ns", "loop_ns", "dev_us"):
        out[c] = med([float(r[c]) for r in rows if r.get(c) not in ("", None)])
    out["ops"] = Counter(r["ops"] for r in rows).most_common(1)[0][0] if rows else ""
    return out


def render(summaries, labels):
    lines = ["| 指标（每步中位数） | " + " | ".join(labels) + " |", "|---|" + "---|" * len(labels)]

    def row(name, key, unit, per_task=False, scale=1.0):
        cells = []
        for s in summaries:
            v = s[key] * scale
            if per_task and s["n_tasks"]:
                v = v / s["n_tasks"]
            cells.append(f"{v:.1f} {unit}" if v else "—")
        lines.append(f"| {name} | " + " | ".join(cells) + " |")

    row("步数（去掉预热）", "steps", "", scale=1.0)
    row("每步任务数（层数）", "n_tasks", "")
    row("update() 总时间", "update_ns", "µs", scale=1e-3)
    row("其中 begin", "begin_ns", "µs", scale=1e-3)
    row("其中 算子调用", "op_ns", "µs", scale=1e-3)
    row("其中 end", "end_ns", "µs", scale=1e-3)
    row("其中 record", "rec_ns", "µs", scale=1e-3)
    row("其中 查 workspace（PA）", "ws_ns", "µs", scale=1e-3)
    row("其中 循环本身", "loop_ns", "µs", scale=1e-3)
    row("设备上执行时长（估）", "dev_us", "µs", scale=1.0)
    lines.append("| 算子 | " + " | ".join(s["ops"] for s in summaries) + " |")
    lines.append("")
    lines.append("每层平均（µs）：")
    for name, key in (("begin", "begin_ns"), ("算子调用", "op_ns"), ("end", "end_ns"), ("record", "rec_ns")):
        cells = []
        for s in summaries:
            cells.append(f"{s[key] / s['n_tasks'] / 1000:.2f}" if s["n_tasks"] else "—")
        lines.append(f"- {name}：{', '.join(cells)}")
    return "\n".join(lines)


def cmd_summarize(args):
    labels = (args.labels or ",".join(Path(p).stem[-8:] for p in args.csv)).split(",")
    summaries = [summarize_rows(read_csv(p)) for p in args.csv]
    text = render(summaries, labels)
    print(text)
    if args.out_dir:
        d = Path(args.out_dir)
        d.mkdir(parents=True, exist_ok=True)
        (d / "s1_summary.md").write_text("# S1 逐次调用打点\n\n" + text + "\n", encoding="utf-8")
    return 0


def cmd_launch(args):
    os.environ["AB_S1"] = "1"   # 子进程继承；被 spawn 的引擎进程重新执行本文件顶层时据此装钩子
    hook = ImportHook(get_tracer())
    sys.meta_path.insert(0, hook)
    sys.argv = ["vllm", *args.vllm_args]
    import runpy
    runpy.run_module("vllm.entrypoints.cli.main", run_name="__main__", alter_sys=True)
    return 0


def _selftest():
    import tempfile
    import types

    d = tempfile.mkdtemp(prefix="s1_")
    # 假的 updatable_graph 模块
    ug = types.ModuleType(TARGET)
    calls = []

    class Task:
        def __init__(self, op, kw, handle=1):
            self.operation, self.kwargs, self.handle, self.event = op, kw, handle, types.SimpleNamespace(record=lambda s: calls.append("rec"))

        def apply(self, update_stream):
            self.operation(**self.kwargs)

    class Graph:
        def update(self, update_stream, resolved_tasks):
            with fake_npu.stream(update_stream):
                for t in resolved_tasks:
                    t.apply(update_stream)

    def op_fia(**kw):
        calls.append("fia")

    op_fia.__name__ = "npu_fused_infer_attention_score_out"

    class Ev:
        def record(self, s):
            pass

        def query(self):
            return True

        def elapsed_time(self, other):
            return 1.5

    fake_npu = types.SimpleNamespace(Event=lambda enable_timing=False: Ev(), stream=lambda s: contextlib.nullcontext(),
                                   graph_task_update_begin=lambda *a: calls.append("begin"), graph_task_update_end=lambda *a: calls.append("end"))
    tn = types.SimpleNamespace(_npu_paged_attention=lambda **kw: None, _npu_paged_attention_get_workspace=lambda **kw: None)
    tn._npu_paged_attention.__name__ = "_npu_paged_attention"
    sys.modules["torch"] = types.SimpleNamespace(npu=fake_npu)
    sys.modules["torch_npu"] = tn
    sys.modules["vllm.logger"] = types.SimpleNamespace(logger=types.SimpleNamespace(debug_once=lambda *a, **k: None))
    ug.GraphUpdateTask = Task
    ug.UpdatableGraph = Graph
    ug._get_ws_key = lambda kw: 1
    sys.modules[TARGET] = ug
    tr = LayerTracer(d, warmup=1)
    hooks = install(tr)
    ok = hooks == ["GraphUpdateTask.apply", "UpdatableGraph.update"]
    g = Graph()
    pa = tn._npu_paged_attention
    for i in range(3):
        g.update(0, [Task(op_fia, {"a": 1}) for _ in range(4)] + [Task(pa, {"workspace": None})])
    tr.f.flush()
    rows = read_csv(tr.path)
    ok = ok and len(rows) == 3 and rows[-1]["n_tasks"] == "5" and rows[-1]["ops"] == "fia=4+pa=1" and rows[-1]["warm"] == "0" and rows[0]["warm"] == "1"
    ok = ok and float(rows[-1]["dev_us"]) > 0 and all(int(rows[-1][c]) >= 0 for c in ("begin_ns", "op_ns", "end_ns", "rec_ns", "loop_ns", "ws_ns"))
    s = summarize_rows(rows)
    print("s1_layer_tracer.py 自检：" + ("通过" if ok else "不通过") + f"  {rows[-1]}")
    print(render([s], ["selftest"]))
    return 0 if ok else 1


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--selftest", action="store_true")
    sub = ap.add_subparsers(dest="cmd")
    l = sub.add_parser("launch", help="代替 vllm：launch serve …")
    l.add_argument("vllm_args", nargs=argparse.REMAINDER)
    s = sub.add_parser("summarize", help="汇总 CSV")
    s.add_argument("csv", nargs="+")
    s.add_argument("--labels", help="逗号分隔，和 csv 一一对应")
    s.add_argument("--out-dir")
    args = ap.parse_args()
    if args.selftest:
        return _selftest()
    if args.cmd == "launch":
        return cmd_launch(args)
    if args.cmd == "summarize":
        return cmd_summarize(args)
    ap.print_help()
    return 2


# 被 spawn 的子进程会把本文件当 __main__ 重新导入：环境变量在，钩子就在。fork 出来的子进程直接继承已装好的钩子。
if os.environ.get("AB_S1") == "1" and __name__ != "__main__":
    try:
        sys.meta_path.insert(0, ImportHook(get_tracer()))
    except Exception:  # noqa: BLE001
        print("[s1] 装钩子失败：\n" + traceback.format_exc(), file=sys.stderr)

if __name__ == "__main__":
    sys.exit(main())
