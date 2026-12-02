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


def _socket_groups(nodes, topo, cpus_of):
    """把可用节点分成"路"。优先用物理封装号；读不到（None）或全是一个值时改用距离矩阵：
    去掉本地距离后，最小的一档算同路，其余算跨路；只有一档则全部互为跨路。返回 {路号: [节点...]}。"""
    usable = sorted(cpus_of)
    by_id = {}
    trust_ids = False
    for n in usable:
        sid = next((topo["cpus"][str(c)][1] for c in cpus_of[n] if str(c) in topo["cpus"]), None)
        if sid is not None:
            by_id.setdefault(sid, []).append(n)
    if len(by_id) > 1:
        return by_id
    dist = lambda a, b: nodes[a]["distance"][b] if b < len(nodes[a]["distance"]) else None
    tiers = sorted({dist(a, b) for a in usable for b in usable if a != b and dist(a, b) is not None and dist(a, b) != dist(a, a)})
    if not tiers:
        return {0: usable}
    near = tiers[0] if len(tiers) > 1 else None  # 只有一档：全部互为跨路
    groups = {}
    for n in usable:
        g = next((g for g, ns in groups.items() if near is not None and any(dist(n, m) == near for m in ns)), None)
        if g is None:
            g = len(groups)
            groups[g] = []
        groups[g].append(n)
    return groups


def build_plan(topo, allowed_cpus):
    nodes = {int(n): d for n, d in topo["nodes"].items()}
    cpus_of = {n: sorted(set(d["cpus"]) & set(allowed_cpus)) for n, d in nodes.items()}
    mems = set(topo.get("allowed_mems") or nodes)
    usable = [n for n in sorted(nodes) if cpus_of[n]]
    plan = [("auto", "", "", "不绑核、不绑内存：现状")]
    if not usable:
        return plan
    local = [n for n in usable if n in mems]
    groups = _socket_groups(nodes, topo, cpus_of)
    route_of = {n: g for g, ns in groups.items() for n in ns}
    dist = lambda a, b: nodes[a]["distance"][b] if b < len(nodes[a]["distance"]) else "?"
    for n in local:
        plan.append(("local", str(cpus_of[n][0]), str(n), f"本地：核 {cpus_of[n][0]} 在节点 {n} / 路 {route_of.get(n)}，内存绑节点 {n}"))
    n0 = usable[0]
    plan.append(("cpu_only", str(cpus_of[n0][0]), "", f"只绑核：核 {cpus_of[n0][0]} 在节点 {n0}，内存默认策略"))
    for g, ns in sorted(groups.items(), key=lambda kv: min(kv[1])):
        ns = [n for n in ns if n in local]
        if len(ns) >= 2:
            a, b = ns[0], ns[-1]
            plan.append(("same_socket", str(cpus_of[a][0]), str(b), f"同路跨节点：核在节点 {a}，内存绑同路的节点 {b}（路 {g}，距离 {dist(a, b)}）"))
    gs = [[n for n in ns if n in local] for g, ns in sorted(groups.items(), key=lambda kv: min(kv[1]))]
    gs = [ns for ns in gs if ns]
    if len(gs) >= 2:
        a, b = gs[0][0], gs[-1][0]
        plan.append(("cross_socket", str(cpus_of[a][0]), str(b), f"跨路：核在节点 {a}，内存绑另一路的节点 {b}（距离 {dist(a, b)}）"))
        plan.append(("cross_socket", str(cpus_of[b][0]), str(a), f"跨路（反向）：核在节点 {b}，内存绑另一路的节点 {a}（距离 {dist(b, a)}）"))
    return plan


def _selftest():
    """用合成的鲲鹏式拓扑（2 路 × 4 节点，距离 10 / 12 / 20 / 32）验证方案生成；不依赖机器真有 NUMA。"""
    import collections
    cpus = {str(c): [c // 4, (c // 4) // 4] for c in range(32)}
    dist = lambda a, b: 10 if a == b else 12 if a // 4 == b // 4 else 20 if abs(a - b) == 4 else 32
    nodes = {str(n): {"cpus": list(range(4 * n, 4 * n + 4)), "distance": [dist(n, m) for m in range(8)], "mem_total_mb": 65536, "mem_free_mb": 32000} for n in range(8)}
    topo = {"nodes": nodes, "cpus": cpus, "allowed_mems": list(range(8)), "numa_balancing": "0"}
    ok = True
    check = lambda name, cond: (print(f"{'通过' if cond else '不通过'}  {name}"), cond)
    full = build_plan(topo, list(range(32)))
    kinds = collections.Counter(k for k, *_ in full)
    r1 = check(f"两路 8 节点 → 14 个方案（auto 1 / local 8 / cpu_only 1 / same_socket 2 / cross_socket 2），实际 {dict(kinds)}", len(full) == 14 and kinds == {"auto": 1, "local": 8, "cpu_only": 1, "same_socket": 2, "cross_socket": 2})
    r2 = check("同路跨节点选的是同一路（0→3），距离 12", any(k == "same_socket" and c == "0" and m == "3" for k, c, m, _ in full) and any(k == "same_socket" and c == "16" and m == "7" for k, c, m, _ in full))
    r3 = check("跨路两个方向（0→4、4→0）", any(k == "cross_socket" and c == "0" and m == "4" for k, c, m, _ in full) and any(k == "cross_socket" and c == "16" and m == "0" for k, c, m, _ in full))
    part = build_plan(topo, list(range(8)))  # 只允许节点 0、1 的核
    kinds = collections.Counter(k for k, *_ in part)
    r4 = check(f"cpuset 只给节点 0–1 → 5 个方案（auto 1 / local 2 / cpu_only 1 / same_socket 1），实际 {dict(kinds)}", len(part) == 5 and kinds == {"auto": 1, "local": 2, "cpu_only": 1, "same_socket": 1})
    topo2 = {**topo, "cpus": {k: [v[0], None] for k, v in cpus.items()}}
    kinds = collections.Counter(k for k, *_ in build_plan(topo2, list(range(32))))
    r5 = check(f"没有物理封装号 → 按距离分路，仍是 {dict(kinds)}", kinds == {"auto": 1, "local": 8, "cpu_only": 1, "same_socket": 2, "cross_socket": 2})
    single = {"nodes": {"0": {"cpus": [0, 1], "distance": [10], "mem_total_mb": 1, "mem_free_mb": 1}}, "cpus": {"0": [0, 0], "1": [0, 0]}, "allowed_mems": [0], "numa_balancing": "0"}
    kinds = collections.Counter(k for k, *_ in build_plan(single, [0, 1]))
    r6 = check(f"单节点 → 3 个方案（auto / local / cpu_only），实际 {dict(kinds)}", kinds == {"auto": 1, "local": 1, "cpu_only": 1})
    ok = all([r1, r2, r3, r4, r5, r6])
    print("numa_plan.py 自检：" + ("通过" if ok else "不通过"))
    return 0 if ok else 1


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--plan-out", help="把方案和依据写到这个文件")
    ap.add_argument("--selftest", action="store_true", help="用合成拓扑自检，不读机器")
    args = ap.parse_args()
    if args.selftest:
        return _selftest()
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
