"""Self-time by function from py-spy raw stacks. Usage: python3 analyze_l3.py FILE.raw [TOP]"""
import re
import sys
from collections import Counter


def lib(frame):
    m = re.search(r"\(([^()]*)\)\s*$", frame)
    mod = m.group(1) if m else ""
    for key, name in (("libtorch_cpu", "torch核心库"), ("libtorch_python", "torch绑定"), ("libc.so", "libc"),
                      ("libstdc", "libstdc++"), ("ld-linux", "动态链接器"), ("python3.", "Python"),
                      ("l3ext", "扩展"), ("libtorch_npu", "torch_npu"), ("libgomp", "libgomp")):
        if key in mod:
            return name
    return mod[-30:]


def sym(frame):
    return re.sub(r"\s*\([^()]*\)\s*$", "", frame)


def main(path, top):
    self_fn, self_lib, incl, total = Counter(), Counter(), Counter(), 0
    for line in open(path, errors="ignore"):
        stack, _, cnt = line.rstrip("\n").rpartition(" ")
        try:
            cnt = int(cnt)
        except ValueError:
            continue
        frames = stack.split(";")
        total += cnt
        self_fn[sym(frames[-1])[:110]] += cnt
        self_lib[lib(frames[-1])] += cnt
        seen = {sym(f)[:90] for f in frames if "libtorch" in f}
        for s in seen:
            incl[s] += cnt
    print(f"==== {path} samples={total}")
    print("-- 自身耗时按库")
    for k, c in self_lib.most_common(6):
        print(f"  {c / total:6.1%}  {k}")
    print(f"-- 自身耗时最高的 {top} 个函数")
    for fn, c in self_fn.most_common(top):
        print(f"  {c / total:6.1%}  {fn}")
    print("-- 调用栈里出现该函数的占比（torch 库内，取前 25）")
    for fn, c in incl.most_common(25):
        print(f"  {c / total:6.1%}  {fn}")


if __name__ == "__main__":
    main(sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 20)
