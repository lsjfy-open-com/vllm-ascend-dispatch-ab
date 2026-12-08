"""Aggregate py-spy raw (collapsed) native stacks by shared library / interpreter.
Usage: python3 spy_breakdown.py FILE.raw [TOP]
Self time is attributed to the library of the leaf (innermost) frame.
"""
import re
import sys
from collections import Counter

LIBS = [("libtorch_npu", "torch_npu (昇腾插件)"), ("libtorch_python", "torch Python 绑定"), ("libtorch_cpu", "torch 核心库"),
        ("libopapi", "CANN 算子接口库 libopapi"), ("libaclnn", "CANN 算子实现库 libaclnn*"), ("libop_master", "CANN libop_master"),
        ("libacl_op", "CANN libacl_op*"), ("libascendcl", "CANN 驱动接口 libascendcl"), ("libacl_dcmi", "CANN libacl_dcmi"),
        ("libdrvdetect", "驱动 libdrvdetect"), ("libdriver", "驱动 libdriver"), ("libruntime", "CANN libruntime"),
        ("libgert", "CANN 执行图 libgert"), ("libhccl", "通信库 libhccl"), ("libge_executor", "CANN libge_executor"),
        ("libge_common", "CANN libge_common"), ("libregister", "CANN libregister"), ("liberror_manager", "CANN liberror_manager"),
        ("libgraph", "CANN libgraph"), ("libexector", "CANN libexe"), ("libplatform", "CANN libplatform"), ("libfmk", "CANN libfmk"),
        ("python3.", "Python 解释器"), ("libc.so", "系统库 libc"), ("libstdc", "系统库 libstdc++"), ("libgcc", "系统库 libgcc"),
        ("ld-linux", "动态链接器"), ("libpthread", "系统库 libpthread"), ("libm.so", "系统库 libm"), ("libdl", "系统库 libdl"),
        ("libc10", "torch 核心库"), ("libgomp", "系统库 libgomp")]
CAAN = "其他 CANN 库"


def lib_of(frame):
    m = re.search(r"\(([^()]*)\)\s*$", frame)
    mod = m.group(1) if m else ""
    for key, name in LIBS:
        if key in mod:
            return name
    if any(k in mod.lower() for k in ("libacl", "libop", "libtiling", "libsec", "libslog", "libmeta", "libtask", "libaic", "ascend", "libhybrid", "libtikcf", "libtsdclient")):
        return CAAN
    if mod in ("", "?", "unknown") or frame.strip() in ("", "?"):
        return "未知/内核态"
    if mod.startswith("[") or ".so" not in mod:
        return "未归类:" + mod[-40:]
    return "其他:" + mod[-30:]


def main(path, top):
    self_lib, self_sym, incl_lib, total = Counter(), Counter(), Counter(), 0
    for line in open(path):
        line = line.rstrip("\n")
        if not line:
            continue
        stack, _, count = line.rpartition(" ")
        try:
            count = int(count)
        except ValueError:
            continue
        frames = stack.split(";")
        total += count
        self_lib[lib_of(frames[-1])] += count
        self_sym[frames[-1][-110:]] += count
        for name in {lib_of(f) for f in frames}:
            incl_lib[name] += count
    print(f"samples {total}")
    print("== 按库统计：自身耗时占比（采样停在该库的代码里） | 出现占比（调用栈里有该库）")
    for name, c in self_lib.most_common():
        if c / total >= 0.005:
            print(f"{name:<34} {c / total:6.1%} | {incl_lib[name] / total:6.1%}")
    print(f"== 最耗时的 {top} 个函数（自身耗时）")
    for sym, c in self_sym.most_common(top):
        print(f"{c / total:6.1%}  {sym}")


if __name__ == "__main__":
    main(sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 12)
