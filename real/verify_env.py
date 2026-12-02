#!/usr/bin/env python3
"""在 vllm-ascend 容器内核对环境：版本栈、NPU 可见、被测源码与 harness 的 A 一致、UpdatableGraph 这条路径确实生效。

    python3 /ab/real/verify_env.py              # 人读的文本
    python3 /ab/real/verify_env.py --json out   # 另存 JSON（out 是目录）

任何一项"不通过"都先交回输出，不要自行修。只读，不改任何文件。
"""
import argparse
import hashlib
import importlib.metadata as md
import json
import os
import platform
import shutil
import subprocess
import sys
from pathlib import Path

FAILS = []


def check(ok, label, detail=""):
    print(f"[{'通过' if ok else '不通过'}] {label}" + (f"：{detail}" if detail else ""))
    if not ok:
        FAILS.append(label)
    return ok


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--json", type=Path, help="结果另存为 JSON 的目录")
    ap.add_argument("--sources-json", type=Path, default=Path("/ab/dispatch_ab_mock/source/SOURCES.json"),
                    help="harness 的源码清单（默认 /ab 挂载下的那份）")
    ap.add_argument("--source-root", type=Path, default=None, help="被核对的 vllm_ascend 包目录（默认取 import 到的那份）")
    ap.add_argument("--sources-only", action="store_true",
                    help="只做源码比对（不需要 torch / NPU；CI 和无卡机器用），一致则退出码 0")
    args = ap.parse_args()
    if args.sources_only:
        base = args.source_root
        info = json.loads(args.sources_json.read_text(encoding="utf-8"))
        if base is None:
            sys.exit("--sources-only 需要 --source-root")
        bad = [e["upstream"] for e in info["files"]
               if not (base / Path(e["local"]).relative_to("vllm_ascend")).exists()
               or hashlib.sha256((base / Path(e["local"]).relative_to("vllm_ascend")).read_bytes()).hexdigest() != e["sha256"]]
        for e in info["files"]:
            print(f"{'一致' if e['upstream'] not in bad else '不同'}  {e['upstream']}")
        print(f"harness 记录的 main commit = {info['head_commit'][:12]}；结论：{'5 个文件逐字节一致' if not bad else '不一致 ' + str(bad)}")
        sys.exit(1 if bad else 0)
    out = {"env": {}, "versions": {}, "npu": {}, "source": {}, "graph_path": {}}

    print("== 基础")
    out["env"] = {"python": sys.version.split()[0], "machine": platform.machine(), "hostname": platform.node().split(".")[0],
                  "in_container": Path("/.dockerenv").exists(), "nproc": os.cpu_count(),
                  "TASK_QUEUE_ENABLE": os.environ.get("TASK_QUEUE_ENABLE"), "OMP_NUM_THREADS": os.environ.get("OMP_NUM_THREADS"),
                  "VLLM_ASCEND_USE_MRV1": os.environ.get("VLLM_ASCEND_USE_MRV1"),
                  "numactl": bool(shutil.which("numactl")), "perf": bool(shutil.which("perf"))}
    for k, v in out["env"].items():
        print(f"  {k} = {v}")
    check(out["env"]["in_container"], "在容器内运行")

    print("\n== 版本栈（镜像内实际安装的）")
    for pkg in ("torch", "torch-npu", "vllm", "vllm-ascend", "vllm_ascend", "triton-ascend", "transformers", "numpy"):
        try:
            out["versions"][pkg] = md.version(pkg)
        except md.PackageNotFoundError:
            out["versions"][pkg] = None
    for k, v in out["versions"].items():
        print(f"  {k} = {v}")
    for cfg in ("/usr/local/Ascend/ascend-toolkit/latest/version.cfg", "/usr/local/Ascend/ascend-toolkit/set_env.sh"):
        print(f"  {cfg}：{'存在' if Path(cfg).exists() else '不存在'}")
    vcfg = Path("/usr/local/Ascend/ascend-toolkit/latest/version.cfg")
    if vcfg.exists():
        out["versions"]["cann_toolkit"] = vcfg.read_text(errors="replace").strip().splitlines()[:6]
        for line in out["versions"]["cann_toolkit"]:
            print("   ", line)
    check(all(out["versions"][p] for p in ("torch", "torch-npu", "vllm", "vllm-ascend")), "四个核心包都已安装")

    print("\n== NPU")
    try:
        import torch
        import torch_npu  # noqa: F401
        out["npu"]["available"] = bool(torch.npu.is_available())
        out["npu"]["count"] = int(torch.npu.device_count())
        out["npu"]["name"] = str(torch.npu.get_device_name(0))
        out["npu"]["capability"] = str(torch.npu.get_device_capability(0))
        free, total = torch.npu.mem_get_info()
        out["npu"]["mem_free_gb"] = round(free / 2**30, 1)
        out["npu"]["mem_total_gb"] = round(total / 2**30, 1)
        x = torch.ones(1024, 1024, device="npu:0")
        out["npu"]["matmul_ok"] = bool(torch.all(x @ x == 1024).item())
    except Exception as e:  # noqa: BLE001
        out["npu"]["error"] = f"{type(e).__name__}: {e}"
    for k, v in out["npu"].items():
        print(f"  {k} = {v}")
    check(out["npu"].get("available") and out["npu"].get("count", 0) >= 1, "容器内能看到 NPU")
    check(out["npu"].get("matmul_ok"), "NPU 上能算（matmul）")

    print("\n== 被测源码与 harness 的 A 一致")
    try:
        import vllm_ascend
        pkg_root = Path(vllm_ascend.__file__).resolve().parent
    except ImportError as e:
        pkg_root = None
        print(f"  import vllm_ascend 失败：{e}")
    out["source"]["pkg_root"] = str(pkg_root) if pkg_root else None
    if pkg_root:
        print(f"  vllm_ascend 包路径 = {pkg_root}")
        editable = not str(pkg_root).startswith(str(Path(sys.prefix) / "lib"))
        out["source"]["editable"] = editable
        check(editable, "是可编辑安装（源码目录直接 import，补丁才打得上）")
    elif not args.source_root:
        check(False, "import vllm_ascend")
    for d in ("/vllm-workspace/vllm-ascend",):
        if Path(d, ".git").exists():
            r = subprocess.run(["git", "-C", d, "rev-parse", "HEAD"], capture_output=True, text=True)
            out["source"]["git_head"] = r.stdout.strip() or None
            print(f"  git HEAD = {out['source']['git_head']}")
    manifest = args.sources_json
    if manifest.exists():
        info = json.loads(manifest.read_text(encoding="utf-8"))
        out["source"]["harness_commit"] = info["head_commit"]
        print(f"  harness 记录的 main commit = {info['head_commit'][:12]}（{info.get('head_commit_date', '')}）")
        mism = []
        base = args.source_root or pkg_root  # 清单里的 local 路径以 vllm_ascend/ 开头
        for e in info["files"]:
            f = base / Path(e["local"]).relative_to("vllm_ascend")
            got = hashlib.sha256(f.read_bytes()).hexdigest() if f.exists() else None
            same = got == e["sha256"]
            print(f"  {'一致' if same else '不同'}  {e['upstream']}")
            if not same:
                mism.append(e["upstream"])
        out["source"]["mismatch"] = mism
        check(not mism, "容器里 5 个被测文件与 harness 的 A 逐字节一致", "不一致：" + ", ".join(mism) if mism else "")
    else:
        print(f"  （没找到 {manifest}，跳过比对；本仓库要以 -v <仓库>:/ab 挂进来）")

    print("\n== 被优化的路径是否生效")
    try:
        from vllm_ascend.attention.attention_v1 import AscendAttentionBackend
        from vllm_ascend.compilation.updatable_graph import UpdatableGraph
        from vllm_ascend.utils import use_updatable_graph
        out["graph_path"]["use_updatable_graph"] = bool(use_updatable_graph(AscendAttentionBackend))
        out["graph_path"]["has_resolve_tasks"] = callable(getattr(UpdatableGraph, "resolve_tasks", None))
        out["graph_path"]["has_update"] = callable(getattr(UpdatableGraph, "update", None))
    except Exception as e:  # noqa: BLE001
        out["graph_path"]["error"] = f"{type(e).__name__}: {e}"
    for k, v in out["graph_path"].items():
        print(f"  {k} = {v}")
    check(out["graph_path"].get("use_updatable_graph"), "AscendAttentionBackend 走 UpdatableGraph（FULL 图 + 主机侧参数更新）")
    check(out["graph_path"].get("has_resolve_tasks") and out["graph_path"].get("has_update"), "UpdatableGraph.resolve_tasks / update 存在")

    print()
    if FAILS:
        print(f"结论：{len(FAILS)} 项不通过 → {'; '.join(FAILS)}")
        print("不要自行修复。把本输出和 `docker run` 的完整命令一起交回。")
    else:
        print("结论：全部通过。可以进入基线 bench。")
    if args.json:
        args.json.mkdir(parents=True, exist_ok=True)
        p = args.json / f"verify_env_{out['env']['hostname']}.json"
        p.write_text(json.dumps({**out, "fails": FAILS}, ensure_ascii=False, indent=2), encoding="utf-8")
        print(f"已写出 {p}")
    return 1 if FAILS else 0


if __name__ == "__main__":
    sys.exit(main())
