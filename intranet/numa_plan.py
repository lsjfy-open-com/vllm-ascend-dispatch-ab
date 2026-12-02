#!/usr/bin/env python3
"""按 NUMA 拓扑生成"放置方案"矩阵（核 × 内存节点）。只读。

鲲鹏 920/950 每路 4 个节点、两路 8 个。一个 decode 步的主机 Python 工作集（字节码、堆对象）落在哪个节点，
决定它是走本地内存、同路跨节点（SCCL）还是跨路（HCL）。这里生成能把这些差别分开的放置方案：

  auto          不绑核、不绑内存 —— 什么都不做时的现状
  local         每个节点一个：核在节点 N，内存也绑到 N —— 本地基线，同时暴露节点间不对称
  cpu_only      核在节点 N，内存不绑 —— 以前 harness 做到的程度（新分配的落在 N，启动时的堆在别处）
  same_socket   核在节点 N，内存绑到同一路的另一个节点 M
  cross_socket  核在节点 N，内存绑到另一路的节点 K（两个方向各一个）

只用当前进程允许的 CPU 和内存节点（容器 cpuset / --cpuset-mems 受限时也能跑，能生成几个就几个）。

输出（stdout）：分号分隔的 `kind;cpu;mem;说明`，每行一个方案；cpu / mem 为空表示不绑。
依据写到 --plan-out。
"""
import argparse
import os
import sys
from pathlib import Path

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "dispatch_ab_mock"))
import numa_policy  # noqa: E402


def build_plan(topo, allowed_cpus):
    nodes = {int(n): d for n, d in topo["nodes"].items()}
    cpus_of = {n: sorted(set(d["cpus"]) & set(allowed_cpus)) for n, d in nodes.items()}
    mems = set(topo.get("allowed_mems") or nodes)
    sock_of = {n: next((topo["cpus"][str(c)][1] for c in cs if str(c) in topo["cpus"]), None) for n, cs in cpus_of.items()}
    usable = [n for n in sorted(nodes) if cpus_of[n]]
    plan = [("auto", "", "", "不绑核、不绑内存：现状")]
    if not usable:
        return plan
    local = [n for n in usable if n in mems]
    for n in local:
        plan.append(("local", str(cpus_of[n][0]), str(n), f"本地：核 {cpus_of[n][0]} 在节点 {n} / 路 {sock_of[n]}，内存绑节点 {n}"))
    n0 = usable[0]
    plan.append(("cpu_only", str(cpus_of[n0][0]), "", f"只绑核：核 {cpus_of[n0][0]} 在节点 {n0}，内存默认策略"))
    sockets = {}
    for n in local:
        sockets.setdefault(sock_of[n], []).append(n)
    for s, ns in sorted(sockets.items(), key=lambda kv: (kv[0] is None, kv[0])):
        if len(ns) >= 2:
            a, b = ns[0], ns[-1]
            plan.append(("same_socket", str(cpus_of[a][0]), str(b), f"同路跨节点：核在节点 {a}，内存绑同路的节点 {b}（路 {s}，距离 {nodes[a]['distance'][b] if b < len(nodes[a]['distance']) else '?'}）"))
    ss = [ns for s, ns in sorted(sockets.items(), key=lambda kv: (kv[0] is None, kv[0])) if ns]
    if len(ss) >= 2:
        a, b = ss[0][0], ss[-1][0]
        plan.append(("cross_socket", str(cpus_of[a][0]), str(b), f"跨路：核在节点 {a}，内存绑另一路的节点 {b}（距离 {nodes[a]['distance'][b] if b < len(nodes[a]['distance']) else '?'}）"))
        plan.append(("cross_socket", str(cpus_of[b][0]), str(a), f"跨路（反向）：核在节点 {b}，内存绑另一路的节点 {a}（距离 {nodes[b]['distance'][a] if a < len(nodes[b]['distance']) else '?'}）"))
    return plan


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--plan-out", help="把方案和依据写到这个文件")
    args = ap.parse_args()
    if not sys.platform.startswith("linux"):
        print("auto;;;非 Linux：没有 NUMA，只跑不绑的方案\n", end="")
        if args.plan_out:
            Path(args.plan_out).write_text("平台不支持 NUMA 放置，只跑 auto。\n", encoding="utf-8")
        return 0
    topo = numa_policy.topology()
    if not topo:
        print("auto;;;读不到 NUMA 拓扑，只跑不绑的方案\n", end="")
        return 0
    allowed = sorted(os.sched_getaffinity(0))
    plan = build_plan(topo, allowed)
    nodes_brief = ", ".join(f"{n}({len(d['cpus'])} 核, {d['mem_total_mb']} MB, 距离 {' '.join(map(str, d['distance']))})"
                            for n, d in sorted(topo["nodes"].items(), key=lambda kv: int(kv[0])))
    lines = [f"# NUMA 放置方案（intranet/numa_plan.py）",
             f"节点 {len(topo['nodes'])} 个：{nodes_brief}",
             f"允许的 CPU {len(allowed)} 个（{allowed[0]}–{allowed[-1]}），允许的内存节点 {topo.get('allowed_mems')}；kernel.numa_balancing = {topo.get('numa_balancing')}",
             "", f"共 {len(plan)} 个方案：", ""]
    for kind, cpu, mem, note in plan:
        lines.append(f"  {kind:13} cpu={cpu or '-':>4} mem={mem or '-':>3}   {note}")
    text = "\n".join(lines) + "\n"
    if args.plan_out:
        Path(args.plan_out).write_text(text, encoding="utf-8")
    else:
        sys.stderr.write(text)
    sys.stdout.write("\n".join(";".join(row) for row in plan) + ("\n" if plan else ""))  # 用 ; 分隔：bash 的 IFS 对制表符会折叠连续空字段
    return 0


if __name__ == "__main__":
    sys.exit(main())
