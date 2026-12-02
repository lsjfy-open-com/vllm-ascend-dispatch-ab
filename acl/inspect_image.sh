#!/usr/bin/env bash
# 只读查看一个 vllm-ascend 镜像里装了什么：不起服务、不碰卡、不改镜像。
#
#   IMAGE=<镜像名:标签> bash acl/inspect_image.sh              # 例：IMAGE=vllm-ascend:0.23.0 bash acl/inspect_image.sh
#   IMAGE=... OUT=acl/inspect bash acl/inspect_image.sh        # 结果同时存到这个目录（默认就是它）
#
# 它做两件事：
#   1. docker image inspect：镜像 ID、创建时间、大小、入口（在宿主机上，只读元数据）。
#   2. 起一个一次性的容器（--rm，不挂 /dev/davinci*，不挂驱动，不联网）跑一段只读脚本：
#      Python 版本；vllm / vllm-ascend / torch / torch_npu 的版本和安装位置；⑤ 老路径的关键标记在不在；
#      patch / diff / numactl / lscpu 有没有；vllm_ascend 下全部 .py 的 sha256 清单（这就是 A 基线的"身份证"）。
# 输出：acl/inspect/<镜像标签>.txt（人看）和 acl/inspect/<镜像标签>.manifest_A.txt（机器核对）。
# 退出码：0 成功；1 docker 不可用 / 镜像不存在；2 容器内脚本异常。
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
IMAGE=${IMAGE:?请设置 IMAGE=<镜像名:标签>。用 docker images 看这台机器上有哪些镜像}
OUT=${OUT:-$HERE/inspect}
TAG=${IMAGE//[:\/]/_}
mkdir -p "$OUT"
TXT="$OUT/$TAG.txt"
MAN="$OUT/$TAG.manifest_A.txt"

command -v docker >/dev/null || { echo "!! 没有 docker"; exit 1; }
docker image inspect "$IMAGE" >/dev/null 2>&1 || { echo "!! 镜像不存在：$IMAGE（docker images | grep -i ascend）"; exit 1; }

{
  echo "== 镜像 $IMAGE"
  echo "-- 宿主机：$(hostname)  $(date '+%F %T')"
  docker image inspect "$IMAGE" --format 'ID        {{.Id}}
创建时间  {{.Created}}
大小      {{.Size}} 字节
入口      {{json .Config.Entrypoint}}
默认命令  {{json .Config.Cmd}}
工作目录  {{.Config.WorkingDir}}
架构      {{.Architecture}} / {{.Os}}'
  echo
  echo "== 宿主机 CPU / NUMA（测试进程最终跑在这些核上）"
  lscpu 2>/dev/null | grep -E '^(Architecture|BIOS Model name|Model name|Socket\(s\)|NUMA node\(s\)|NUMA node[0-9]|CPU\(s\)|Thread|Core|Socket)' | sed 's/^/  /'
  echo
  echo "== 容器内（一次性容器，不挂卡、不挂驱动、不联网）"
} | tee "$TXT"

# 容器内的只读脚本。每一段独立 try，缺什么就写什么，不让整段中断。
docker run --rm --network none --entrypoint bash "$IMAGE" -s > "$MAN.body" 2>&1 <<'REMOTE' | tee -a "$TXT"
set -u
echo "-- Python：$(python3 --version 2>&1)   $(command -v python3)"
python3 - <<'PY'
import hashlib, importlib, json, os, re, shutil, subprocess, sys

def sh(cmd):
    try:
        return subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=60).stdout.strip()
    except Exception as e:  # noqa: BLE001
        return f"<失败 {type(e).__name__}>"

print("-- pip：" + (sh("python3 -m pip --version") or "<没有 pip>"))
for pkg in ("vllm", "vllm_ascend", "vllm-ascend", "torch", "torch_npu", "torch-npu"):
    out = sh(f"python3 -m pip show {pkg} 2>/dev/null | grep -E '^(Name|Version|Location):'")
    print("   " + (out.replace("\n", "   |   ") if out else f"{pkg}: 没装"))
import sysconfig
sp = sysconfig.get_paths().get("purelib")
print("-- site-packages：" + sp)
# 装的是不是源码可读的 .py（我们只打 Python 补丁；.so 不碰）
va = os.path.join(sp, "vllm_ascend")
if os.path.isdir(va):
    py = sum(len(fs) for _, _, fs in os.walk(va) if fs for f in fs if f.endswith(".py"))
    so = [f for _, _, fs in os.walk(va) for f in fs if f.endswith(".so")]
    print(f"-- vllm_ascend 目录：{va}   .py 文件 {py} 个，.so 文件 {len(so)} 个（.so 不打补丁）")
    for rel in ("attention/attention_v1.py", "compilation/acl_graph.py", "compilation/updatable_graph.py", "worker/model_runner.py", "platform.py"):
        p = os.path.join(va, rel)
        print(f"   {'有' if os.path.exists(p) else '无'}  {rel}" + (f"  {sum(1 for _ in open(p, encoding='utf-8', errors='replace'))} 行" if os.path.exists(p) else ""))
    # ⑤ 老路径的标记
    def marks(rel):
        p = os.path.join(va, rel)
        if not os.path.exists(p):
            return "<没有这个文件>"
        s = open(p, encoding="utf-8", errors="replace").read()
        return "  ".join(f"{k}={s.count(k)}" for k in ("def update_graph_params", "graph_task_update_begin", "pin_memory()", "get_max_workspace", "UpdatableGraph"))
    print("-- ⑤ 的代码路径标记（出现次数）：")
    print("   attention_v1.py  " + marks("attention/attention_v1.py"))
    print("   acl_graph.py     " + marks("compilation/acl_graph.py"))
    # A 基线清单：全部 .py 的 sha256（patch_overlay.py 会自己再算一份并和它对照）
    lines = []
    for d, _, fs in os.walk(va):
        for f in sorted(fs):
            if f.endswith(".py"):
                p = os.path.join(d, f)
                lines.append(f"{hashlib.sha256(open(p, 'rb').read()).hexdigest()}  {os.path.relpath(p, sp)}")
    print(f"MANIFEST_BEGIN {len(lines)}")
    print("\n".join(sorted(lines)))
    print("MANIFEST_END")
else:
    print(f"!! {va} 不存在：这个镜像可能不是 vllm-ascend 镜像，或者装在别的位置")
# 能不能 import（不碰卡：只 import，不建上下文）。失败也只记录
for mod in ("torch", "torch_npu", "vllm", "vllm_ascend"):
    try:
        m = importlib.import_module(mod)
        print(f"-- import {mod}：成功  version={getattr(m, '__version__', '?')}  file={getattr(m, '__file__', '?')}")
    except Exception as e:  # noqa: BLE001
        print(f"-- import {mod}：失败  {type(e).__name__}: {str(e)[:160]}")
for tool in ("patch", "diff", "numactl", "lscpu", "npu-smi", "perf", "git"):
    print(f"-- 工具 {tool}：{'有' if shutil.which(tool) else '无'}")
print("-- 容器内 CPU 数：", os.cpu_count(), " 允许的核数：", len(os.sched_getaffinity(0)))
PY
REMOTE
RC=${PIPESTATUS[0]}

# 把清单从正文里抽出来单独存
awk '/^MANIFEST_BEGIN/{f=1; next} /^MANIFEST_END/{f=0} f' "$MAN.body" > "$MAN"
rm -f "$MAN.body"
echo
echo "== A 基线清单：$MAN（$(wc -l < "$MAN" | tr -d ' ') 个 .py 文件）"
echo "== 全文：$TXT"
[ "$RC" -eq 0 ] || { echo "!! 容器内脚本退出码 $RC，看上面输出"; exit 2; }
