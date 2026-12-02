#!/usr/bin/env python3
"""用 perf stat 给 run_ab.py 的 --bench 模式数硬件计数器，折算成"每步"的 cycles / instructions。

为什么要它：墙钟时间受频率、governor、机器负载影响；指令数不受。有了它，鲲鹏 920 的结果能和
CI 里 x86_64 / aarch64 的结果按"每步指令数"对齐，再由 cycles/instructions 得到 IPC，判断差距
来自"指令多"还是"每条指令慢"。

做法：对每个（阶段 × 变体）跑两次 bench，loops 分别为 L1 和 L2，计数相减除以 (L2-L1)，
消掉进程启动、源码加载、正确性核对那部分。每步只跑指定阶段，-o 文件里 -x, 逗号分隔。

perf 不可用（没装、容器没权限、事件不支持）时打印原因并以 0 退出，不影响主测试。
输出 CSV：host,cpu,stage,variant,op,layers,batch,event,value_per_step
"""
import argparse
import csv
import os
import platform
import socket
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
PKG = HERE.parent / "dispatch_ab_mock"
RUN_AB = PKG / "run_ab.py"
CANDIDATE_EVENTS = ["cycles", "instructions", "branch-instructions", "branch-misses", "cache-references", "cache-misses", "task-clock"]


def sh(cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True, **kw)


def usable_events():
    events = []
    for ev in CANDIDATE_EVENTS:
        r = sh(["perf", "stat", "-x,", "-e", ev, "true"])
        if r.returncode == 0 and parse_stat(r.stdout).get(ev) is not None:
            events.append(ev)
    return events


def parse_stat(text):
    """perf stat -x, 的行：value,unit,event,running,enabled,..."""
    out = {}
    for line in text.splitlines():
        parts = line.split(",")
        if len(parts) < 3:
            continue
        try:
            value = float(parts[0])
        except ValueError:
            continue
        out[parts[2]] = value
    return out


def count(events, cpu, stage, variant, loops, op, layers, batch):
    cmd = ["perf", "stat", "-x,", "-e", ",".join(events), "--", sys.executable, str(RUN_AB),
           "--bench", stage, "--variant", variant, "--loops", str(loops), "--op", op,
           "--layers", str(layers), "--batch", str(batch)]
    if cpu is not None:
        cmd += ["--cpu", str(cpu)]
    if args.membind is not None:
        cmd += ["--membind", str(args.membind)]
    r = sh(cmd, cwd=str(PKG))
    if r.returncode != 0:
        raise RuntimeError(f"perf 失败（rc={r.returncode}）：{r.stderr.strip()[-300:]}")
    got = parse_stat(r.stdout)
    missing = [e for e in events if e not in got]
    if missing:
        raise RuntimeError(f"perf 输出里没有事件 {missing}")
    return got


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--cpus", nargs="*", type=int, default=None, help="要测的 CPU；不给则用 run_ab.py 的默认核")
    ap.add_argument("--op", default="fia")
    ap.add_argument("--layers", type=int, default=36)
    ap.add_argument("--batch", type=int, default=8)
    ap.add_argument("--loops", type=int, default=20000, help="L2；L1 取其 1/5")
    ap.add_argument("--output", type=Path, default=None)
    ap.add_argument("--membind", type=int, default=None, help="透传给 run_ab.py --membind：指令数不会变，但 cache-misses 会")
    args = ap.parse_args()

    host = socket.gethostname().split(".")[0]
    out_path = args.output or (PKG / "results" / f"perf_{host}.csv")
    if not shutil_which("perf"):
        print("perf 不可用：没有 perf 命令。跳过（不影响主测试）。")
        return 0
    events = usable_events()
    if "cycles" not in events or "instructions" not in events:
        print(f"perf 不可用：cycles / instructions 计不了（权限或 PMU 不支持；试过的事件里可用：{events or '无'}）。跳过。")
        return 0
    cpus = args.cpus if args.cpus else [None]
    l1, l2 = max(200, args.loops // 5), args.loops
    rows = []
    for cpu in cpus:
        for stage in ("resolve", "update", "step"):
            for variant in ("A", "B"):
                try:
                    a = count(events, cpu, stage, variant, l1, args.op, args.layers, args.batch)
                    b = count(events, cpu, stage, variant, l2, args.op, args.layers, args.batch)
                except RuntimeError as e:
                    print(f"跳过 cpu={cpu} {stage} {variant}：{e}")
                    continue
                for ev in events:
                    per = (b[ev] - a[ev]) / float(l2 - l1)
                    rows.append({"host": host, "cpu": "" if cpu is None else cpu, "stage": stage, "variant": variant,
                                 "op": args.op, "layers": args.layers, "batch": args.batch, "event": ev, "value_per_step": f"{per:.3f}"})
                ins = (b["instructions"] - a["instructions"]) / (l2 - l1)
                cyc = (b["cycles"] - a["cycles"]) / (l2 - l1)
                tc = (b.get("task-clock", 0) - a.get("task-clock", 0)) / (l2 - l1)
                print(f"cpu={cpu} {stage:8} {variant}: {ins:>12.0f} instr/步  {cyc:>12.0f} cycles/步  IPC={ins / cyc if cyc else 0:.2f}"
                      + (f"  {tc:.3f} ms CPU/步" if tc else ""))
    out_path.parent.mkdir(parents=True, exist_ok=True)
    new = not out_path.exists()
    with out_path.open("a", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        if new:
            w.writeheader()
        w.writerows(rows)
    print(f"已写出：{out_path}（{len(rows)} 行；平台 {platform.machine()}）")
    return 0


def shutil_which(name):
    for d in os.environ.get("PATH", "").split(os.pathsep):
        if os.path.isfile(os.path.join(d, name)) and os.access(os.path.join(d, name), os.X_OK):
            return True
    return False


if __name__ == "__main__":
    sys.exit(main())
