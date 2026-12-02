#!/usr/bin/env python3
"""自动挑绑核用的 CPU。只读，不改任何系统配置。

鲲鹏 920 每路两个 NUMA 节点。默认挑三个核：
  c0  所在节点里编号最小的允许核（本地节点基线）
  c1  与 c0 同一路、另一个节点的最小允许核（同路跨节点）
  c2  另一路的最小允许核（跨路）

只用当前进程允许的 CPU（os.sched_getaffinity），所以在 cpuset 受限的容器里也安全。
拓扑先读 /sys/devices/system/cpu/cpu*/topology，读不到再用 lscpu，都没有就退化为单个核。

输出：一行空格分隔的 CPU 编号，如 `0 32 64`（run_all.sh 读它；给 run_ab.py 时每个编号前加 --cpu）。
依据写到 --plan-out 指定的文件。
"""
import argparse
import glob
import os
import re
import subprocess
import sys


def topology_sysfs():
    rows = {}
    for path in glob.glob("/sys/devices/system/cpu/cpu[0-9]*"):
        cpu = int(path.rsplit("cpu", 1)[1])
        try:
            with open(f"{path}/topology/physical_package_id") as f:
                socket = int(f.read().split()[0])
            with open(f"{path}/topology/numa_node_id") as f:
                node = int(f.read().split()[0])
        except (OSError, ValueError, IndexError):
            continue
        if node >= 0:
            rows[cpu] = (node, socket)
    return rows


def topology_lscpu():
    try:
        out = subprocess.run(["lscpu", "-e=CPU,NODE,SOCKET,ONLINE"], capture_output=True, text=True, timeout=20).stdout
    except (OSError, subprocess.TimeoutExpired):
        return {}
    rows = {}
    for line in out.splitlines()[1:]:
        parts = line.split()
        if len(parts) >= 4 and parts[0].isdigit() and parts[1].isdigit() and parts[2].isdigit():
            if parts[3].lower() in ("yes", "true", "y", "1"):
                rows[int(parts[0])] = (int(parts[1]), int(parts[2]))
    return rows


def pick(allowed, topo):
    """返回 [(cpu, 标签)]。"""
    cands = sorted(allowed)
    known = [c for c in cands if c in topo]
    if not known:
        return [(cands[0], "拓扑未知，取允许集合里最小的核")] if cands else []
    c0 = known[0]
    node0, sock0 = topo[c0]
    out = [(c0, f"节点 {node0} / 路 {sock0}：本地节点基线")]
    same_sock = [c for c in known if topo[c][1] == sock0 and topo[c][0] != node0]
    if same_sock:
        c1 = same_sock[0]
        out.append((c1, f"节点 {topo[c1][0]} / 路 {sock0}：同路跨节点"))
    other_sock = [c for c in known if topo[c][1] != sock0]
    if other_sock:
        c2 = other_sock[0]
        out.append((c2, f"节点 {topo[c2][0]} / 路 {topo[c2][1]}：跨路"))
    if len(out) == 1 and len(known) > 1:
        rest = [c for c in known if c != c0]
        out.append((rest[-1], f"节点 {topo[rest[-1]][0]} / 路 {topo[rest[-1]][1]}：另一个允许核（未识别出跨节点 / 跨路）"))
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=__import__("argparse").RawDescriptionHelpFormatter)
    ap.add_argument("--plan-out", help="把选核依据写到这个文件")
    ap.add_argument("--describe", nargs="*", type=int, help="不自动挑，只描述给定的 CPU")
    args = ap.parse_args()

    if hasattr(os, "sched_getaffinity"):
        allowed = sorted(os.sched_getaffinity(0))
    else:
        allowed = []
    topo = topology_sysfs() or topology_lscpu()
    if args.describe is not None:
        chosen = [(c, "") for c in args.describe]
    else:
        if not allowed:
            print("0", end="")
            note = "平台不支持绑核（没有 sched_getaffinity），run_ab.py 会忽略 --cpu\n"
            sys.stderr.write(note)
            if args.plan_out:
                with open(args.plan_out, "w", encoding="utf-8") as f:
                    f.write("# 选核依据（intranet/pick_cpus.py）\n" + note)
            return 0
        chosen = pick(allowed, topo)

    lines = []
    if allowed:
        lo, hi = allowed[0], allowed[-1]
        contiguous = len(allowed) == hi - lo + 1
        lines.append(f"允许的 CPU：{len(allowed)} 个" + (f"（{lo}-{hi} 连续）" if contiguous else f"（不连续，最小 {lo} 最大 {hi}）"))
    lines.append(f"拓扑来源：{'sysfs' if topology_sysfs() else ('lscpu' if topo else '无')}")
    for cpu, label in chosen:
        if cpu in topo:
            node, sock = topo[cpu]
            lines.append(f"  --cpu {cpu:<4} 节点 {node} / 路 {sock}   {label}")
        else:
            lines.append(f"  --cpu {cpu:<4} 拓扑未知   {label}")
    text = "\n".join(lines) + "\n"
    if args.plan_out:
        with open(args.plan_out, "w", encoding="utf-8") as f:
            f.write("# 选核依据（intranet/pick_cpus.py）\n" + text)
    else:
        sys.stderr.write(text)
    if not args.describe:
        print(" ".join(str(cpu) for cpu, _ in chosen), end="")
    return 0


if __name__ == "__main__":
    sys.exit(main())
