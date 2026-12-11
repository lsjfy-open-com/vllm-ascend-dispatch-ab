"""Where the host's time goes during sglang's input-processing step, from a py-spy "raw" recording.

Usage: python analyze_pyspy_prefill.py <file.raw> [--all]
Each raw line is "thread (id): Name;frame;...;frame <count>" (root first, leaf last). Only samples whose stack passes
through the script's `extend` (the input-processing step) are classified, by the file of the LEAF frame, i.e. the code
the thread was executing: a torch_npu frame means the call had already entered the Ascend plugin's Python function and
everything beneath it (the plugin's native part, the operator library's host part, the task queue).
"""
import collections
import re
import sys

path = sys.argv[1]
only_extend = "--all" not in sys.argv
cls = collections.Counter()
detail = collections.defaultdict(collections.Counter)
sg_fn = collections.Counter()
total = 0
for line in open(path, encoding="utf-8", errors="replace"):
    if not line.startswith("thread"):
        continue
    m = re.match(r"thread \(\d+\): ([^;]*?)((?:;[^;]*)*?) (\d+)$", line.rstrip("\n"))
    if not m:
        continue
    n = int(m.group(3))
    frames = [f for f in m.group(2).split(";") if f]
    if only_extend and not any("extend (card_host_or_device.py" in f for f in frames):
        continue
    total += n
    leaf = frames[-1] if frames else "?"
    lf = re.search(r"\(([^()]*):(\d+)\)$", leaf)
    fname, func = (lf.group(1), leaf[: lf.start()]) if lf else ("?", leaf)
    if fname.startswith("torch_npu/") or "/torch_npu/" in fname or fname.startswith("torch/ops/npu") or "npu/_ops" in fname:
        c = "inside the Ascend plugin's call (torch_npu, and the native code beneath it)"
    elif fname.startswith("triton/") or "/triton/" in fname:
        c = "inside triton (kernel launches)"
    elif fname.startswith("torch/"):
        c = "inside other torch Python code (tensor methods, aten calls, dispatcher)"
    elif fname.startswith("sglang/") or "/sglang/" in fname:
        c = "sglang's own Python code"
        sg_fn[f"{fname.split('python/')[-1]}:{func}"] += n
    elif fname in ("<built-in>", "<frozen importlib._bootstrap>", "?") or "built-in" in fname or "importlib" in fname:
        c = "built-ins and imports"
    else:
        c = "other"
    cls[c] += n
    if c.startswith("inside the Ascend"):
        # which torch_npu function was the thread in
        for f in reversed(frames):
            if "/torch_npu/" in f or f.startswith("torch_npu/"):
                detail[c][f.split(" (")[0]] += n
                break
    elif c.startswith("sglang"):
        for f in reversed(frames):
            g = re.search(r"\(([^()]*sglang/srt/[^()]*):\d+\)$", f)
            if g:
                detail[c][g.group(1).split("python/")[-1]] += n
                break

print(f"samples in the input-processing step: {total}  (50 samples per second => about {total / 50:.1f} s)")
for c, n in cls.most_common():
    print(f"{n / total * 100:5.1f}%  {n:6d}  {c}")
for c in list(detail)[:1] + [c for c in detail if c.startswith("sglang")]:
    print(f"\n-- {c}: largest items")
    for k, n in detail[c].most_common(14):
        print(f"{n / total * 100:5.1f}%  {k}")
print("\n-- sglang's own code: functions the thread was executing (leaf frame)")
for k, n in sg_fn.most_common(16):
    print(f"{n / total * 100:5.1f}%  {k}")
