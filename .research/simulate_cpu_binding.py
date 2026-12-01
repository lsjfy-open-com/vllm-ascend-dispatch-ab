#!/usr/bin/env python3
"""离线复现 vllm-ascend `vllm_ascend/cpu_binding.py`（topo_affinity 模式，910B 走这条路径）
在给定拓扑下的 CPU 分配结果，并给出一份修正后的建议分配。

逻辑逐行对照 v0.23.0-16 的 `CpuAlloc`：
    build_cpu_node_map / extend_numa / _build_topo_affinity_cpu_pool /
    average_distribute / _allocate_default_roles / bind_memory

用法（在实验机上，任意目录）：
    lscpu -e=CPU,NODE > lscpu_node.txt
    python3 simulate_cpu_binding.py lscpu_node.txt

可选参数：
    --topo "0:192-223,1:192-223,..."   npu-smi info -t topo 的结果，默认是现场这台 8 卡机器
    --allowed "0-255"                  /proc/self/status 里 Cpus_allowed_list，默认 0-255
    --visible 0,1,2,3                  ASCEND_RT_VISIBLE_DEVICES，默认全部
"""

from __future__ import annotations

import argparse
import sys
from collections import defaultdict

CLUSTER = 4  # 鲲鹏 920：4 个核共享一个 L3


def expand(s: str) -> list[int]:
    out: list[int] = []
    for part in s.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            a, b = map(int, part.split("-"))
            out.extend(range(a, b + 1))
        else:
            out.append(int(part))
    return out


def fmt(cpus: list[int]) -> str:
    """把 CPU 列表压缩成 0-3,8 这种写法。"""
    if not cpus:
        return "-"
    out, start, prev = [], cpus[0], cpus[0]
    for c in cpus[1:]:
        if c != prev + 1:
            out.append(f"{start}-{prev}" if start != prev else str(start))
            start = c
        prev = c
    out.append(f"{start}-{prev}" if start != prev else str(start))
    return ",".join(out)


def load_lscpu(path: str) -> dict[int, int]:
    cpu_node: dict[int, int] = {}
    for line in open(path, encoding="utf-8"):
        line = line.strip()
        if not line or not line[0].isdigit():
            continue
        c, n = line.split()[:2]
        cpu_node[int(c)] = int(n)
    if not cpu_node:
        sys.exit(f"{path} 里没有解析到 CPU,NODE 两列，请用 `lscpu -e=CPU,NODE` 生成")
    return cpu_node


class Sim:
    def __init__(self, cpu_node: dict[int, int], affinity: dict[int, list[int]], allowed: list[int]):
        self.cpu_node = cpu_node
        self.affinity = {k: sorted(v) for k, v in affinity.items()}
        self.allowed = sorted(allowed)
        self.numa_to_cpu: dict[int, list[int]] = defaultdict(list)
        for c, n in cpu_node.items():
            self.numa_to_cpu[n].append(c)
        self.pool: dict[int, list[int]] = {}

    # ---- 以下与 cpu_binding.py 保持一致 ----
    def extend_numa(self, cpu_list: list[int]) -> list[int]:
        if not cpu_list:
            return []
        nodes = {self.cpu_node[c] for c in cpu_list}
        if len(nodes) != 1:
            return cpu_list
        node = next(iter(nodes))
        next_node = (node + 1) % len(self.numa_to_cpu)
        extended = cpu_list[:]
        for cpu in self.numa_to_cpu[next_node]:
            if cpu in self.allowed:
                extended.append(cpu)
        return sorted(set(extended))

    def average_distribute(self, npu_list: list[int]) -> dict[int, list[int]]:
        cpu_list = sorted(self.pool[npu_list[0]])
        per = len(cpu_list) // len(npu_list)
        res = {}
        for i, npu in enumerate(npu_list):
            s = i * per
            e = (i + 1) * per if i < len(npu_list) - 1 else len(cpu_list)
            res[npu] = cpu_list[s:e]
        return res

    def build_pools(self) -> None:
        for npu, aff in self.affinity.items():
            base = [c for c in aff if c in self.allowed]
            if not base:
                raise RuntimeError(f"NPU{npu}: Cpus_allowed_list 与拓扑亲和冲突")
            self.pool[npu] = self.extend_numa(base)
        groups: dict[str, list[int]] = defaultdict(list)
        for npu, cpus in self.pool.items():
            groups[str(cpus)].append(npu)
        final: dict[int, list[int]] = {}
        for _, npus in groups.items():
            if len(npus) == 1:
                final[npus[0]] = self.pool[npus[0]]
            else:
                final.update(self.average_distribute(npus))
        self.pool = final

    def roles(self, npu: int) -> dict[str, list[int]]:
        p = self.pool[npu]
        return {
            "irq": p[:2],
            "main": p[2:-2],
            "acl": p[-2:-1],
            "release": p[-1:],
            "migrate_numa": self.cpu_node[p[0]],
        }

    # ---- 修正后的建议分配 ----
    def propose(self, npu: int) -> dict | None:
        """同一组亲和 CPU 上的 k 张卡：亲和范围里有 >= k 个 NUMA 节点时每卡一个节点，
        否则按核簇边界等分。下发线程单独占一个核，其余线程用剩下的核。"""
        peers = sorted(n for n, a in self.affinity.items() if a == self.affinity[npu])
        i = peers.index(npu)
        base = [c for c in self.affinity[npu] if c in self.allowed]
        nodes = sorted({self.cpu_node[c] for c in base})
        if len(nodes) >= len(peers):
            chunk = sorted(c for c in base if self.cpu_node[c] == nodes[i])
        else:
            per = (len(base) // len(peers)) // CLUSTER * CLUSTER
            chunk = base[i * per : (i + 1) * per]
        if len(chunk) < 4:
            return None
        return {
            "irq": chunk[:2],
            "dispatch": chunk[2:3],
            "others": chunk[3:-2],
            "acl": chunk[-2:-1],
            "release": chunk[-1:],
            "nodes": sorted({self.cpu_node[c] for c in chunk}),
        }


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("lscpu_file")
    ap.add_argument("--topo", default="0:192-223,1:192-223,2:128-159,3:128-159,4:0-31,5:0-31,6:64-95,7:64-95")
    ap.add_argument("--allowed", default="0-255")
    ap.add_argument("--visible", default=None)
    a = ap.parse_args()

    cpu_node = load_lscpu(a.lscpu_file)
    affinity = {}
    for item in a.topo.split(","):
        n, rng = item.split(":")
        affinity[int(n)] = expand(rng)
    allowed = expand(a.allowed)
    sim = Sim(cpu_node, affinity, allowed)
    sim.build_pools()
    visible = expand(a.visible) if a.visible else sorted(sim.pool)

    nodes = sorted(sim.numa_to_cpu)
    print(f"NUMA 节点数: {len(nodes)}")
    for n in nodes:
        print(f"  node{n:<3} CPU {fmt(sim.numa_to_cpu[n])}")
    print()

    print("== 现有代码（v0.23 cpu_binding.py, topo_affinity）会得到的分配 ==")
    bad = []
    for npu in visible:
        r = sim.roles(npu)
        p = sim.pool[npu]
        outside = [c for c in p if c not in set(affinity[npu])]
        pool_nodes = sorted({cpu_node[c] for c in p})
        main_nodes = sorted({cpu_node[c] for c in r["main"]})
        flag = ""
        if outside:
            flag = f"  <-- 池里 {fmt(outside)} 不在这张卡的亲和范围内"
            bad.append(npu)
        print(f"NPU{npu}")
        print(f"  CPU 池        {fmt(p)}   跨节点 {pool_nodes}")
        print(f"  中断          {fmt(r['irq'])}")
        print(f"  主线程+其余   {fmt(r['main'])}   跨节点 {main_nodes}")
        print(f"  acl_thread    {fmt(r['acl'])}   release_thread {fmt(r['release'])}")
        print(f"  内存迁移到    node{r['migrate_numa']}{flag}")
    print()
    print(f"结论: {'有 ' + str(len(bad)) + ' 张卡的 Worker 池超出 npu-smi 亲和范围: NPU' + ','.join(map(str, bad)) if bad else '所有卡的 Worker 池都在 npu-smi 亲和范围内'}")

    print()
    print("== 建议分配（下发线程单独占一个核，全部落在本卡亲和范围内） ==")
    for npu in visible:
        r = sim.propose(npu)
        if r is None:
            print(f"NPU{npu}: 亲和 CPU 不够 4 个，无法按建议分配")
            continue
        print(
            f"NPU{npu}  node{r['nodes']}  中断 {fmt(r['irq'])}  下发线程 {fmt(r['dispatch'])}  "
            f"其余线程 {fmt(r['others'])}  acl {fmt(r['acl'])}  release {fmt(r['release'])}"
        )
    print()
    print("注意: 建议分配按 NPU 序号切分。哪张卡离哪一半更近，用 sysfs 核对：")
    print("  cat /sys/bus/pci/devices/<NPU 的 PCI 地址>/local_cpulist")
    print("  （PCI 地址来自 npu-smi info -t board -i <npu>）")


if __name__ == "__main__":
    main()
