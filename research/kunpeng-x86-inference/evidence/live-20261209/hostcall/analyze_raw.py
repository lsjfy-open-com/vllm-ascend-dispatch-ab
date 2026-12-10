"""Function-level view of py-spy raw (collapsed) native stacks. Offline, no server needed.
Usage: python3 analyze_raw.py FILE.raw [FILE.raw ...]
"""
import re
import sys
from collections import Counter

GROUPS = [
    ("正则表达式", r"regex|_M_expression_term|_Compiler"),
    ("字符串处理", r"basic_string|basic_regex|char_traits|std::string|strlen|strcmp|memcmp|__cxx11"),
    ("参数解析/类型转换(torch::jit)", r"torch::jit|createStackForSchema|toIValue|IValue|pybind11::"),
    ("内存分配与释放", r"malloc|free|operator new|operator delete|memalign|calloc|realloc"),
    ("内存拷贝", r"memcpy|memmove|memset"),
    ("锁与线程同步", r"mutex|pthread_|futex|__lll|cond_wait|atomic"),
    ("系统调用", r"\(libc\.so\.6\)$"),
    ("动态链接器", r"\(ld-linux|\(libdl"),
    ("昇腾算子接口 aclnn", r"aclnn|OpApi|aclOp"),
]


def short(frame, n=150):
    return frame[-n:]


def main(paths):
    for path in paths:
        total = 0
        self_fn, incl_grp, self_lib_fn = Counter(), Counter(), Counter()
        for line in open(path, errors="ignore"):
            stack, _, cnt = line.rstrip("\n").rpartition(" ")
            try:
                cnt = int(cnt)
            except ValueError:
                continue
            frames = stack.split(";")
            total += cnt
            self_fn[short(frames[-1])] += cnt
            for name, pat in GROUPS:
                if any(re.search(pat, f) for f in frames):
                    incl_grp[name] += cnt
            for f in frames:
                if "libtorch_npu" in f:
                    m = re.search(r"^(.*?) \(", f)
                    self_lib_fn[m.group(1)[-150:] if m else f[-150:]] += cnt
                    break
        print(f"==== {path}  samples={total}")
        print("-- 调用栈里出现该类函数的采样占比（各类之间有重叠）")
        for name, _ in GROUPS:
            print(f"  {name:<28} {incl_grp[name] / total:6.1%}")
        print("-- 自身耗时最高的 14 个函数")
        for fn, c in self_fn.most_common(14):
            print(f"  {c / total:6.1%}  {fn[-140:]}")
        print("-- 调用栈里最靠近 Python 的那个昇腾插件函数（即昇腾插件对外入口）")
        for fn, c in self_lib_fn.most_common(6):
            print(f"  {c / total:6.1%}  {fn[-140:]}")


if __name__ == "__main__":
    main(sys.argv[1:])
