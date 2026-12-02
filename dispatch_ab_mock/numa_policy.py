"""NUMA 内存策略与拓扑（纯标准库 + ctypes，不依赖 libnuma / numactl）。

为什么要它：鲲鹏 920/950 每路 4 个 NUMA 节点、两路 8 个。只绑核（sched_setaffinity）不等于内存本地——
进程的堆、导入的字节码、测试对象在哪个节点，取决于它们被首次分配时线程跑在哪。要量"同节点 / 同路跨节点 / 跨路"
的差别，必须显式把内存绑到指定节点，并且事后验证页真的落在那儿。

做法：set_mempolicy(2) 系统调用，MPOL_BIND + MPOL_F_STATIC_NODES（节点号按物理编号解释，容器 cpuset 下也成立）。
验证：get_mempolicy 读回策略；再分配一块内存逐页 touch，用 get_mempolicy(MPOL_F_NODE|MPOL_F_ADDR) 查每页所在节点。

限制：策略只影响**调用之后**新分配的页。所以 run_ab.py 在任何大块导入之前就调用 early_bind()，
让被测源码的字节码、夹具对象、计时循环里的临时对象都落在目标节点上；解释器启动那十几 MB 不受控，文档里写明。

    python3 numa_policy.py --selftest      # CI / 单节点机器自检：绑到允许的第一个节点，读回并查页
    python3 numa_policy.py --topology      # 打印拓扑 JSON
"""
import ctypes
import json
import os
import re
import sys

MPOL_DEFAULT, MPOL_PREFERRED, MPOL_BIND, MPOL_INTERLEAVE, MPOL_LOCAL = 0, 1, 2, 3, 4
MPOL_F_NODE, MPOL_F_ADDR = 1, 2
MPOL_F_RELATIVE_NODES, MPOL_F_STATIC_NODES = 1 << 14, 1 << 15
MODES = {0: "default", 1: "preferred", 2: "bind", 3: "interleave", 4: "local"}
# 头文件里找不到时的兜底（asm-generic / x86_64）。读回验证会兜住错误的号码。
_FALLBACK = {"aarch64": {"set_mempolicy": 237, "get_mempolicy": 236},
             "x86_64": {"set_mempolicy": 238, "get_mempolicy": 239}}
STATE = {"requested": None, "method": None, "mode": None, "nodes": None, "verified": None, "error": None}


# --------------------------------------------------------------------------------------
# 拓扑
# --------------------------------------------------------------------------------------
def _read(path):
    try:
        with open(path, encoding="utf-8") as f:
            return f.read().strip()
    except OSError:
        return ""


def parse_ranges(text):
    out = []
    for part in text.replace("\n", ",").split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            lo, hi = part.split("-")[:2]
            out.extend(range(int(lo), int(hi) + 1))
        else:
            out.append(int(part))
    return out


def allowed_mems():
    """当前进程允许的 NUMA 内存节点（/proc/self/status 的 Mems_allowed_list；容器 --cpuset-mems 会限制它）。"""
    for line in _read("/proc/self/status").splitlines():
        if line.startswith("Mems_allowed_list:"):
            return parse_ranges(line.split(":", 1)[1])
    return []


def topology():
    """返回 {nodes: {n: {cpus, distance, mem_total_mb, mem_free_mb}}, cpus: {cpu: [node, socket]}, allowed_mems, numa_balancing}。
    读不到 sysfs（非 Linux）时返回 None。"""
    base = "/sys/devices/system"
    online = parse_ranges(_read(f"{base}/node/online"))
    if not online:
        return None
    nodes = {}
    for n in online:
        mi = _read(f"{base}/node/node{n}/meminfo")
        total = re.search(r"MemTotal:\s+(\d+)", mi)
        free = re.search(r"MemFree:\s+(\d+)", mi)
        nodes[n] = {"cpus": parse_ranges(_read(f"{base}/node/node{n}/cpulist")),
                    "distance": [int(x) for x in _read(f"{base}/node/node{n}/distance").split()],
                    "mem_total_mb": int(total.group(1)) // 1024 if total else None,
                    "mem_free_mb": int(free.group(1)) // 1024 if free else None}
    cpus = {}
    for name in sorted(os.listdir(f"{base}/cpu") if os.path.isdir(f"{base}/cpu") else []):
        if not name.startswith("cpu") or not name[3:].isdigit():
            continue
        node, sock = _read(f"{base}/cpu/{name}/topology/numa_node_id"), _read(f"{base}/cpu/{name}/topology/physical_package_id")
        # 物理封装号（路号）读不到时记 None，不影响 CPU→节点的映射；numa_plan.py 会改用距离矩阵分"同路 / 跨路"
        if node.lstrip("-").isdigit() and int(node) >= 0:
            cpus[int(name[3:])] = [int(node), int(sock) if sock.lstrip("-").isdigit() and int(sock) >= 0 else None]
    return {"nodes": nodes, "cpus": {str(k): v for k, v in sorted(cpus.items())}, "allowed_mems": allowed_mems(),
            "numa_balancing": _read("/proc/sys/kernel/numa_balancing")}


# --------------------------------------------------------------------------------------
# 系统调用
# --------------------------------------------------------------------------------------
class _Syscalls:
    def __init__(self):
        self.libc = ctypes.CDLL(None, use_errno=True)
        self.libc.syscall.restype = ctypes.c_long
        self.nr = {}
        for name in ("set_mempolicy", "get_mempolicy"):
            nr = self._from_header(name) or _FALLBACK.get(os.uname().machine, {}).get(name)
            self.nr[name] = nr

    @staticmethod
    def _from_header(name):
        for h in ("/usr/include/x86_64-linux-gnu/asm/unistd_64.h", "/usr/include/asm-generic/unistd.h",
                  "/usr/include/x86_64-linux-gnu/asm/unistd.h", "/usr/include/asm/unistd.h",
                  "/usr/include/aarch64-linux-gnu/asm/unistd.h", "/usr/include/generic/unistd.h"):
            m = re.search(rf"#define\s+__NR_{name}\s+(\d+)\s*$", _read(h) + "\n", re.M)
            if m:
                return int(m.group(1))
        return None

    def set_mempolicy(self, mode, nodes=None, flags=0):
        if self.nr["set_mempolicy"] is None:
            raise RuntimeError("不支持的架构：找不到 set_mempolicy 的系统调用号")
        mask = None
        maxnode = 0
        if nodes:
            words = max(nodes) // 64 + 1
            mask = (ctypes.c_ulong * words)()
            for n in nodes:
                mask[n // 64] |= 1 << (n % 64)
            maxnode = 64 * words
        # set_mempolicy(mode, nodemask, maxnode, flags)：每个参数显式带类型，不设 argtypes（get_mempolicy 的参数个数不同）
        r = self.libc.syscall(ctypes.c_long(self.nr["set_mempolicy"]), ctypes.c_long(mode),
                              ctypes.c_void_p(ctypes.addressof(mask)) if mask else ctypes.c_void_p(0),
                              ctypes.c_ulong(maxnode), ctypes.c_ulong(flags))
        if r != 0:
            e = ctypes.get_errno()
            raise OSError(e, f"set_mempolicy 失败：{os.strerror(e)}（mode={MODES.get(mode, mode)} nodes={sorted(nodes or [])} flags={flags:#x}）")
        return True

    def get_mempolicy(self):
        """进程当前的策略 → (mode, {nodes})。"""
        mode = ctypes.c_int(-1)
        mask = (ctypes.c_ulong * 16)()
        # get_mempolicy(mode*, nodemask*, maxnode, addr, flags)
        r = self.libc.syscall(ctypes.c_long(self.nr["get_mempolicy"]), ctypes.byref(mode), ctypes.c_void_p(ctypes.addressof(mask)),
                              ctypes.c_ulong(1024), ctypes.c_void_p(0), ctypes.c_ulong(0))
        if r != 0:
            raise OSError(ctypes.get_errno(), "get_mempolicy 失败")
        return mode.value, {i for w in range(16) for i in range(64) if mask[w] >> i & 1}

    def page_node(self, address):
        node = ctypes.c_int(-1)
        r = self.libc.syscall(ctypes.c_long(self.nr["get_mempolicy"]), ctypes.byref(node), ctypes.c_void_p(0), ctypes.c_ulong(0),
                              ctypes.c_void_p(address), ctypes.c_ulong(MPOL_F_NODE | MPOL_F_ADDR))
        return node.value if r == 0 else None


_SYSCALLS = None


def _sys():
    global _SYSCALLS
    if _SYSCALLS is None:
        _SYSCALLS = _Syscalls()
    return _SYSCALLS


# --------------------------------------------------------------------------------------
# 绑定与验证
# --------------------------------------------------------------------------------------
def bind(nodes):
    """MPOL_BIND 到给定节点集合（物理节点号）。返回读回的策略。"""
    _sys().set_mempolicy(MPOL_BIND, set(nodes), MPOL_F_STATIC_NODES)
    return _sys().get_mempolicy()


def unbind():
    _sys().set_mempolicy(MPOL_DEFAULT)
    return _sys().get_mempolicy()


def verify(node):
    """实测验证：分配大块 + 大量小对象，逐页 touch 后查所在节点。返回 {"large_pages": {node: 页数}, "small_pages": {node: 页数}}。"""
    syscalls = _sys()
    out = {"large_pages": {}, "small_pages": {}}
    buf = bytearray(32 << 20)
    for i in range(0, len(buf), 4096):
        buf[i] = 1
    base = ctypes.addressof(ctypes.c_char.from_buffer(buf))
    for off in range(0, len(buf), 4096):
        n = syscalls.page_node(base + off)
        out["large_pages"][n] = out["large_pages"].get(n, 0) + 1
    del buf
    # 约 100 MB 小对象，逼出新的 pymalloc arena。采样每个元组里的 dict / list / f-string（都是新建对象，地址各不相同）；
    # 不采样 dict 的键——字面量键是共享的常量，查它们只能查到一处。
    objs = [[dict(a=i, b=2, c=3), [i, i + 1, i + 2], f"s{i}"] for i in range(400_000)]
    pages = {}
    for o in objs[::997]:
        for x in o:
            n = syscalls.page_node(id(x))
            pages[n] = pages.get(n, 0) + 1
    out["small_pages"] = pages
    return out


def early_bind():
    """在 run_ab.py 的任何大块导入之前调用：从环境变量 AB_MEMBIND 或命令行 --membind 读目标节点并绑定。
    失败直接退出（宁可不出数字，也不要出一份"以为绑了其实没绑"的数字）。"""
    target = None
    for i, a in enumerate(sys.argv):
        if a == "--membind" and i + 1 < len(sys.argv):
            target = sys.argv[i + 1]
        elif a.startswith("--membind="):
            target = a.split("=", 1)[1]
    target = target or os.environ.get("AB_MEMBIND")
    if not target or not sys.platform.startswith("linux"):
        return
    try:
        node = int(target)
    except ValueError:
        sys.exit(f"--membind 要一个整数节点号，收到 {target!r}")
    STATE["requested"] = node
    allowed = allowed_mems()
    if allowed and node not in allowed:
        sys.exit(f"--membind {node} 不在当前进程允许的内存节点里（容器 --cpuset-mems 限制）。允许的是：{allowed}")
    try:
        mode, nodes = bind({node})
    except (OSError, RuntimeError) as e:
        sys.exit(f"内存绑定失败：{e}")
    STATE.update({"method": "set_mempolicy(MPOL_BIND|MPOL_F_STATIC_NODES)", "mode": MODES.get(mode, mode), "nodes": sorted(nodes)})


def describe(cpu, membind_arg):
    """给报告用的 NUMA 小节。只读；若已 early_bind，会再做一次实测验证（约 130 MB 临时内存，不计时）。"""
    topo = topology()
    info = {"cpu": cpu, "membind": membind_arg, "early_bind": dict(STATE), "topology": topo}
    if topo and cpu is not None and str(cpu) in topo["cpus"]:
        info["cpu_node"], info["cpu_socket"] = topo["cpus"][str(cpu)]
    if STATE["requested"] is not None:
        try:
            info["verified"] = verify(STATE["requested"])
        except (OSError, RuntimeError) as e:
            info["verified"] = {"error": str(e)}
    return info


# --------------------------------------------------------------------------------------
def _selftest():
    if not sys.platform.startswith("linux"):
        print(f"非 Linux（{sys.platform}）：没有 set_mempolicy，run_ab.py 会忽略 --membind。跳过。")
        return 0
    topo = topology()
    if not topo:
        print("读不到 /sys/devices/system/node：内核无 NUMA 支持。跳过。")
        return 0
    print("系统调用号：", _sys().nr, f"（机器 {os.uname().machine}）")
    allowed = topo["allowed_mems"] or sorted(topo["nodes"])
    node = allowed[0]
    before = _sys().get_mempolicy()
    print("绑定前：", MODES.get(before[0], before[0]), sorted(before[1]))
    mode, nodes = bind({node})
    ok = mode == MPOL_BIND and nodes == {node}
    print(f"绑定到节点 {node}：读回 {MODES.get(mode, mode)} {sorted(nodes)} → {'通过' if ok else '不通过'}")
    v = verify(node)
    lp, sp = v["large_pages"], v["small_pages"]
    print(f"查页：大块 {dict((k, round(100 * n / sum(lp.values()))) for k, n in lp.items())}，小对象 {dict((k, round(100 * n / sum(sp.values()))) for k, n in sp.items())}  （节点: %）")
    ok_pages = set(lp) == {node} and set(sp) <= {node}
    print(f"页落在节点 {node} → {'通过' if ok_pages else '不通过'}")
    unbind()
    after = _sys().get_mempolicy()
    print("解绑后：", MODES.get(after[0], after[0]), sorted(after[1]))
    bad = allowed[-1] + 1000
    try:
        bind({bad})
        print(f"绑到不存在的节点 {bad}：竟然成功了 → 不通过")
        ok = False
    except OSError as e:
        print(f"绑到不存在的节点 {bad}：按预期失败（{e.strerror}）")
    return 0 if (ok and ok_pages and after[0] in (MPOL_DEFAULT,)) else 1


if __name__ == "__main__":
    if "--selftest" in sys.argv:
        sys.exit(_selftest())
    print(json.dumps(topology(), ensure_ascii=False, indent=2) if topology() else "{}")
