#!/usr/bin/env python3
"""B 测试的"覆盖层"机制：不编译、不改容器里的安装文件，把 site-packages/vllm_ascend 拷一份出来、打补丁、用 PYTHONPATH 指过去。

为什么需要它：仓库里 dispatch_ab_mock/variant_b.py 的 B 补丁只适用于 main 的 UpdatableGraph；容器里是 vllm-ascend
v0.23.0 / v0.25.1rc1 / v0.28.0.rc1，⑤ 图参数更新走 attention_v1.update_graph_params 老路径，B 要按版本重写成 patch 文件。
patch 文件放在仓库 patches/<版本>/ 下，容器里只做"拷贝 → 打补丁 → 校验 → diff"四步，原装的 vllm_ascend 一个字节不动。

    A = <site-packages>/vllm_ascend                       原装（不改）
    B = <root>/<版本>/vllm_ascend                          拷贝 + patches/<版本>/*.patch（patch -p1）
    export PYTHONPATH=<root>/<版本>                       让 import vllm_ascend 命中 B（PYTHONPATH 排在 site-packages 之前）

用法：
    python3 acl/patch_overlay.py build  --version v0.23.0 [--site-packages DIR] [--root /ab/patched] [--force]
    python3 acl/patch_overlay.py verify --version v0.23.0 [--site-packages DIR] [--root /ab/patched]
    python3 acl/patch_overlay.py --selftest            # 临时目录里造一个假包，验证拷贝、打补丁、校验、diff 四步
    bash acl/patch_b.sh build|verify|run <版本> [命令…]   # 上面两步的 bash 包装；run = build（没有时）→ verify → 以 PYTHONPATH 前置运行命令

build 做什么（每一步失败即停、退出码 1）：
  1. 找 A：--site-packages，或 --python 指定的解释器（默认当前 python3）的 purelib 目录；下面必须有 vllm_ascend/。
  2. 拷到 B（忽略 __pycache__）；B 已存在时拒绝，除非 --force（先删再拷）。
  3. 对 B 按"目录 + 文件名"排序依次打 patches/<版本>/*.patch（patch -p1 --forward，工作目录 = <root>/<版本>）。
     patches/<版本>/ 不存在或为空也算成功（B == A，就是"原样拷贝"的对照组）。任何一个 patch 打失败：记下来、退出码 1，B 留着供排查。
  4. 写 A、B 两份 sha256 清单（manifest_A.txt / manifest_B.txt，每行 "<sha256>  <相对路径>"），并把 `diff -ru A B` 原文存成 overlay.diff。
     结果写到 --out（默认 acl/overlay_out/<版本>/），汇总在 patch_overlay.json（schema acl_patch_overlay/1）。
verify 做什么：重新算 A、B 的清单，和 build 时存的清单逐行比对；再算"B 相对 A 改了哪些文件"，和 overlay.diff 里的文件集合比对。
  全部一致退出码 0，否则 1。启动测试前跑一次，保证跑的是"打过补丁、且只打了这些补丁"的 B。

退出码：0 成功；1 失败（找不到 A / patch 失败 / 校验不一致 / 自检不通过）；2 用法错误。
只依赖标准库 + 外部命令 patch（打补丁）、diff（存原文）。纯标准库 + bash 是指仓库这边不引入第三方 Python 包。
"""
import argparse
import datetime
import hashlib
import json
import os
import platform
import shutil
import subprocess
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
SCHEMA = "acl_patch_overlay/1"
PKG = "vllm_ascend"
EXIT_OK, EXIT_FAIL, EXIT_USAGE = 0, 1, 2
IGNORE = shutil.ignore_patterns("__pycache__", "*.pyc", "*.pyo")


class OverlayError(RuntimeError):
    pass


# --------------------------------------------------------------------------------------
# 工具
# --------------------------------------------------------------------------------------
def sha256_file(path, bufsize=1 << 20):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while True:
            b = f.read(bufsize)
            if not b:
                break
            h.update(b)
    return h.hexdigest()


def manifest(tree):
    """{相对路径(POSIX): sha256}，忽略 __pycache__ / *.pyc。"""
    tree = Path(tree)
    out = {}
    for p in sorted(tree.rglob("*")):
        if p.is_file() and "__pycache__" not in p.parts and p.suffix not in (".pyc", ".pyo"):
            out[p.relative_to(tree).as_posix()] = sha256_file(p)
    return out


def manifest_text(m):
    return "".join(f"{h}  {p}\n" for p, h in sorted(m.items()))


def parse_manifest(text):
    out = {}
    for line in text.splitlines():
        if not line.strip():
            continue
        h, _, p = line.partition("  ")
        out[p.strip()] = h.strip()
    return out


def default_site_packages(python=None):
    """用给定解释器算 purelib（不 import vllm_ascend，不触发任何设备相关代码）。"""
    py = python or sys.executable
    try:
        out = subprocess.run([py, "-c", "import sysconfig; print(sysconfig.get_paths()['purelib'])"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=60)
        if out.returncode == 0 and out.stdout.strip():
            return out.stdout.strip()
        raise OverlayError(f"{py} 查 site-packages 失败：{(out.stderr or '').strip()[:300]}")
    except (OSError, subprocess.SubprocessError) as e:
        raise OverlayError(f"执行 {py} 失败：{e}")


def locate_a(site_packages=None, python=None):
    sp = Path(site_packages) if site_packages else Path(default_site_packages(python))
    a = sp / PKG
    if not a.is_dir():
        raise OverlayError(f"{a} 不存在：--site-packages 给错了，或这个 python 里没装 {PKG}")
    return a


def run(cmd, cwd):
    try:
        p = subprocess.run(cmd, cwd=str(cwd), stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, timeout=600)
    except FileNotFoundError as e:
        raise OverlayError(f"缺少外部命令 {cmd[0]}：{e}（openEuler 容器里用 yum install patch diffutils）")
    except subprocess.SubprocessError as e:
        raise OverlayError(f"{cmd[0]} 执行失败：{e}")
    return p.returncode, p.stdout or ""


def read_patch_sets(sets_file):
    """读 patches/<版本>/sets.txt：{集合名: [补丁文件名, …]}。每行 `集合名=补丁1,补丁2`，# 开头是注释，空集合允许（blank=）。"""
    out = {}
    if not Path(sets_file).is_file():
        return out
    for line in Path(sets_file).read_text(encoding="utf-8").splitlines():
        line = line.split("#", 1)[0].strip()
        if not line:
            continue
        name, _, rest = line.partition("=")
        out[name.strip()] = [x.strip() for x in rest.split(",") if x.strip()]
    return out


def patches_of_set(patches_dir, name):
    """集合名 → 补丁路径列表（按 sets.txt 里的顺序）。集合名未知、或集合里的文件不存在时报错。name 为 None 时返回 None（= 全部补丁）。"""
    if name is None:
        return None
    patches_dir = Path(patches_dir)
    sets = read_patch_sets(patches_dir / "sets.txt")
    if name not in sets:
        raise OverlayError(f"补丁集合 {name!r} 不在 {patches_dir / 'sets.txt'} 里（有：{', '.join(sorted(sets)) or '无'}）")
    out = []
    for f in sets[name]:
        p = patches_dir / f
        if not p.is_file():
            raise OverlayError(f"补丁集合 {name} 里的 {f} 不存在：{p}")
        out.append(p)
    return out


def changed_files(a, b):
    """B 相对 A：新增 / 修改 / 删除的文件（忽略 __pycache__）。"""
    ma, mb = manifest(a), manifest(b)
    return {"added": sorted(set(mb) - set(ma)), "modified": sorted(p for p in set(ma) & set(mb) if ma[p] != mb[p]), "removed": sorted(set(ma) - set(mb)),
            "unchanged": sum(1 for p in set(ma) & set(mb) if ma[p] == mb[p]), "a_files": len(ma), "b_files": len(mb)}


def diff_files_from_text(text, a, b):
    """从 `diff -ru A B` 的输出里取出 (类别, 相对路径)：diff 行 → modified；Only in A → removed；Only in B → added。"""
    a, b = str(Path(a).resolve()) + os.sep, str(Path(b).resolve()) + os.sep
    files = set()

    def side_of(p):
        p = str(Path(p).resolve())
        if p.startswith(a):
            return "A", p[len(a):]
        if p.startswith(b):
            return "B", p[len(b):]
        return "?", p
    for line in text.splitlines():
        if line.startswith("diff -ru "):
            parts = line.split()
            if len(parts) >= 4:
                _, rel = side_of(parts[-2])
                files.add(("modified", rel))
        elif line.startswith("Only in "):
            body = line[len("Only in "):]
            d, _, name = body.rpartition(": ")
            side, rel = side_of(str(Path(d) / name.strip()))
            files.add(("removed" if side == "A" else "added", rel))
    return files


def diff_summary(a, b, out_file):
    rc, text = run(["diff", "-ru", "-x", "__pycache__", str(a), str(b)], cwd=a.parent)
    if rc not in (0, 1):
        raise OverlayError(f"diff 返回 {rc}：{text[-300:]}")
    Path(out_file).write_text(text, encoding="utf-8")
    return text


# --------------------------------------------------------------------------------------
# build / verify
# --------------------------------------------------------------------------------------
def overlay_dir(version, patch_set=None):
    """B 的目录名：<版本>，或指定了补丁集合时 <版本>-set-<集合名>（各集合的覆盖层互不覆盖）。"""
    return f"{version}-set-{patch_set}" if patch_set else version


def build(version, site_packages=None, root=None, patches_dir=None, out=None, force=False, python=None, patch_set=None):
    """patch_set=None：目录下全部补丁按文件名顺序打；给了集合名就只打 patches/<版本>/sets.txt 里该集合列出的补丁。"""
    if not version or "/" in version or version.startswith("."):
        raise OverlayError(f"--version 不合法：{version!r}")
    patch_set = patch_set or os.environ.get("AB_PATCH_SET") or None
    root = Path(root or os.environ.get("AB_OVERLAY_ROOT") or "/ab/patched")
    patches_dir = Path(patches_dir or ROOT / "patches")
    vdir = overlay_dir(version, patch_set)
    out = Path(out or os.environ.get("AB_PATCH_OUT") or HERE / "overlay_out" / vdir)
    a = locate_a(site_packages, python)
    b = root / vdir / PKG
    report = {"schema": SCHEMA, "created": datetime.datetime.now().isoformat(timespec="seconds"), "version": version, "patch_set": patch_set,
              "hostname": platform.node(), "A": str(a), "B": str(b), "root": str(root), "pythonpath": str(root / vdir),
              "patches_dir": str(patches_dir / version), "patches": [], "steps": []}
    if b.exists():
        if not force:
            raise OverlayError(f"{b} 已存在。要重建请加 --force（会先删掉它）")
        shutil.rmtree(b)
    t0 = datetime.datetime.now()
    shutil.copytree(a, b, ignore=IGNORE)
    report["steps"].append({"name": "copy", "ok": True, "files": len(manifest(b)), "us": (datetime.datetime.now() - t0).microseconds})
    # 打补丁
    pdir = patches_dir / version
    patch_files = patches_of_set(pdir, patch_set) if patch_set else (sorted(p for p in pdir.glob("*.patch")) if pdir.is_dir() else [])
    patch_ok = True
    for pf in patch_files:
        rc, text = run(["patch", "-p1", "--forward", "--no-backup-if-mismatch", "-i", str(pf)], cwd=root / vdir)
        report["patches"].append({"file": pf.name, "rc": rc, "output_tail": text[-1500:]})
        if rc != 0:
            patch_ok = False
            break  # B 已经不一致，不再打后面的；.rej 文件留着供排查
    report["steps"].append({"name": "patch", "ok": patch_ok, "count": len(patch_files)})
    # 清单 + diff
    out.mkdir(parents=True, exist_ok=True)
    ma, mb = manifest(a), manifest(b)
    (out / "manifest_A.txt").write_text(manifest_text(ma), encoding="utf-8")
    (out / "manifest_B.txt").write_text(manifest_text(mb), encoding="utf-8")
    report["steps"].append({"name": "manifest", "ok": True, "a_files": len(ma), "b_files": len(mb)})
    diff_text = diff_summary(a, b, out / "overlay.diff")
    ch = changed_files(a, b)
    report["changed"] = ch
    report["steps"].append({"name": "diff", "ok": True, "lines": len(diff_text.splitlines()), "file": str(out / "overlay.diff")})
    report["ok"] = patch_ok
    report["out_dir"] = str(out)
    (out / "patch_overlay.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return report


def verify(version, site_packages=None, root=None, out=None, python=None, patch_set=None):
    patch_set = patch_set or os.environ.get("AB_PATCH_SET") or None
    root = Path(root or os.environ.get("AB_OVERLAY_ROOT") or "/ab/patched")
    vdir = overlay_dir(version, patch_set)
    out = Path(out or os.environ.get("AB_PATCH_OUT") or HERE / "overlay_out" / vdir)
    a = locate_a(site_packages, python)
    b = root / vdir / PKG
    problems = []
    if not b.is_dir():
        return {"ok": False, "version": version, "A": str(a), "B": str(b), "problems": [f"{b} 不存在：先 build"], "out_dir": str(out)}
    ma, mb = manifest(a), manifest(b)
    for side, m, fname in (("A", ma, "manifest_A.txt"), ("B", mb, "manifest_B.txt")):
        f = out / fname
        if not f.is_file():
            problems.append(f"缺 {f}：先 build")
            continue
        saved = parse_manifest(f.read_text(encoding="utf-8"))
        if saved != m:
            diff_keys = sorted(set(saved) ^ set(m)) + sorted(k for k in set(saved) & set(m) if saved[k] != m[k])
            problems.append(f"{side} 和 build 时的清单不一致（{len(diff_keys)} 个文件不同）：{diff_keys[:8]}")
    f = out / "overlay.diff"
    if f.is_file():
        ch = changed_files(a, b)
        want = {("added", p) for p in ch["added"]} | {("removed", p) for p in ch["removed"]} | {("modified", p) for p in ch["modified"]}
        got = diff_files_from_text(f.read_text(encoding="utf-8"), a, b)
        if want != got:
            problems.append(f"overlay.diff 里的文件集合和现在的 A/B 差异不一致：现在有、diff 里没有 {sorted(want - got)[:5]}；diff 里有、现在没有 {sorted(got - want)[:5]}")
    else:
        problems.append(f"缺 {f}：先 build")
    return {"ok": not problems, "version": version, "patch_set": patch_set, "A": str(a), "B": str(b), "problems": problems, "out_dir": str(out),
            "a_files": len(ma), "b_files": len(mb)}


def print_report(r):
    if r.get("patches") or r.get("steps"):
        for s in r["steps"]:
            print(f"  {s['name']:<9} {'✓' if s.get('ok') else '✗'}  " + "  ".join(f"{k}={v}" for k, v in s.items() if k not in ("name", "ok", "us", "file")))
        for p in r.get("patches", []):
            print(f"  patch {p['file']:<40} rc={p['rc']}" + ("" if p["rc"] == 0 else "\n" + p["output_tail"]))
        ch = r.get("changed") or {}
        print(f"  B 相对 A：新增 {len(ch.get('added', []))}，修改 {len(ch.get('modified', []))}，删除 {len(ch.get('removed', []))}，未变 {ch.get('unchanged')}；diff 存在 {r.get('out_dir')}/overlay.diff")
        print(f"  清单：{r.get('out_dir')}/manifest_A.txt、manifest_B.txt；汇总：{r.get('out_dir')}/patch_overlay.json")
        print(f"\nexport PYTHONPATH={r['pythonpath']}")
    else:
        print(("校验通过" if r["ok"] else "校验失败") + f"：A={r['A']}  B={r['B']}")
        for p in r["problems"]:
            print(f"  !! {p}")


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--selftest", action="store_true")
    sub = ap.add_subparsers(dest="cmd")
    for name in ("build", "verify"):
        s = sub.add_parser(name)
        s.add_argument("--version", required=True, help="vllm-ascend 版本号，如 v0.23.0；也是 patches/<版本>/ 和 <root>/<版本>/ 的目录名")
        s.add_argument("--site-packages", help="A 所在的 site-packages（默认：--python 的 purelib）")
        s.add_argument("--python", help="用来找 site-packages 的解释器（默认当前 python3）")
        s.add_argument("--root", help="B 的根目录（默认 $AB_OVERLAY_ROOT 或 /ab/patched）")
        s.add_argument("--out", help="清单 / diff / json 的输出目录（默认 $AB_PATCH_OUT 或 acl/overlay_out/<版本>）")
        s.add_argument("--patch-set", help="只打 patches/<版本>/sets.txt 里这个集合列出的补丁（也可用环境变量 AB_PATCH_SET）；B 目录变成 <版本>-set-<集合名>")
        if name == "build":
            s.add_argument("--patches-dir", help=f"补丁根目录（默认 {ROOT / 'patches'}）")
            s.add_argument("--force", action="store_true", help="B 已存在时先删再建")
    a = ap.parse_args(argv)
    if a.selftest:
        return selftest()
    if not a.cmd:
        ap.print_help()
        return EXIT_USAGE
    try:
        if a.cmd == "build":
            r = build(a.version, a.site_packages, a.root, a.patches_dir, a.out, a.force, a.python, a.patch_set)
            print_report(r)
            if not r["ok"]:
                print("!! 有 patch 没打上：B 不可用，不要用它跑测试", file=sys.stderr)
                return EXIT_FAIL
            return EXIT_OK
        r = verify(a.version, a.site_packages, a.root, a.out, a.python, a.patch_set)
        print_report(r)
        return EXIT_OK if r["ok"] else EXIT_FAIL
    except OverlayError as e:
        print(f"!! {e}", file=sys.stderr)
        return EXIT_FAIL


# --------------------------------------------------------------------------------------
# 自检：临时目录里造一个假包
# --------------------------------------------------------------------------------------
def selftest():
    import difflib
    import tempfile
    ok = True

    def check(name, cond, detail=""):
        nonlocal ok
        print(f"{'通过' if cond else '不通过'}  {name}" + (f"  ← {str(detail)[:300]}" if not cond and detail else ""))
        ok = ok and bool(cond)

    with tempfile.TemporaryDirectory() as d:
        d = Path(d)
        sp, root, patches, out = d / "site-packages", d / "patched", d / "patches", d / "out"
        pkg = sp / PKG / "compilation"
        pkg.mkdir(parents=True)
        (sp / PKG / "__init__.py").write_text("__version__ = '0.0-fake'\n", encoding="utf-8")
        orig = "def f():\n    return 1\n\n\ndef g():\n    return 2\n"
        (pkg / "acl_graph.py").write_text(orig, encoding="utf-8")
        (sp / PKG / "__pycache__").mkdir()
        (sp / PKG / "__pycache__" / "x.cpython-39.pyc").write_bytes(b"\x00")
        # 用 difflib 造一个 `patch -p1` 能用的补丁（a/ b/ 前缀，和 git diff 一样）
        new = "def f():\n    return 100\n\n\ndef g():\n    return 2\n"
        patch_text = "".join(difflib.unified_diff(orig.splitlines(True), new.splitlines(True), f"a/{PKG}/compilation/acl_graph.py", f"b/{PKG}/compilation/acl_graph.py"))
        (patches / "v0.23.0").mkdir(parents=True)
        (patches / "v0.23.0" / "010-test.patch").write_text(patch_text, encoding="utf-8")
        # 一个故意打不上的补丁（上下文对不上）
        (patches / "v0.23.0" / "020-broken.patch").write_text(
            "".join(difflib.unified_diff(["def nothing():\n", "    return 0\n"], ["def nothing():\n", "    return 9\n"],
                                         f"a/{PKG}/compilation/acl_graph.py", f"b/{PKG}/compilation/acl_graph.py")), encoding="utf-8")
        # 1. build：拷贝 + 打补丁（第二个会失败）
        r = build("v0.23.0", sp, root, patches, out)
        check("拷贝：B 有 A 的全部 .py，且不带 __pycache__", (root / "v0.23.0" / PKG / "compilation" / "acl_graph.py").is_file() and not (root / "v0.23.0" / PKG / "__pycache__").exists())
        check("补丁按文件名顺序打：010 成功、020 失败被记录，build 报告 ok=false", r["patches"][0]["rc"] == 0 and r["patches"][1]["rc"] != 0 and r["ok"] is False)
        check("打上的补丁生效：f() 返回 100", "return 100" in (root / "v0.23.0" / PKG / "compilation" / "acl_graph.py").read_text(encoding="utf-8"))
        check("A 没被动：f() 仍返回 1，__pycache__ 还在", orig == (sp / PKG / "compilation" / "acl_graph.py").read_text(encoding="utf-8") and (sp / PKG / "__pycache__" / "x.cpython-39.pyc").exists())
        check("两份 sha256 清单写出且 A≠B", (out / "manifest_A.txt").is_file() and (out / "manifest_B.txt").is_file()
              and (out / "manifest_A.txt").read_text(encoding="utf-8") != (out / "manifest_B.txt").read_text(encoding="utf-8"))
        diff = (out / "overlay.diff").read_text(encoding="utf-8")
        check("overlay.diff 里有 acl_graph.py 的 hunk 原文", "return 100" in diff and "return 1" in diff and "acl_graph.py" in diff)
        check("changed 统计：修改 1 个；失败补丁留下 .rej（不留下 .orig）", r["changed"]["modified"] == ["compilation/acl_graph.py"]
              and r["changed"]["added"] == ["compilation/acl_graph.py.rej"], r["changed"])
        check("打印的 PYTHONPATH 指向 <root>/<版本>", r["pythonpath"] == str(root / "v0.23.0"))
        # 2. 只留能打上的补丁重建：ok=true，verify 通过
        (patches / "v0.23.0" / "020-broken.patch").unlink()
        r = build("v0.23.0", sp, root, patches, out, force=True)
        check("--force 重建：只有一个补丁时 build ok=true", r["ok"] is True and len(r["patches"]) == 1)
        v = verify("v0.23.0", sp, root, out)
        check("verify：清单和 diff 都一致，退出码 0", v["ok"], v["problems"])
        # 3. B 被改动 / A 被改动 → verify 必须报出来
        target = root / "v0.23.0" / PKG / "compilation" / "acl_graph.py"
        saved = target.read_text(encoding="utf-8")
        target.write_text(saved.replace("return 100", "return 101"), encoding="utf-8")
        v = verify("v0.23.0", sp, root, out)
        check("B 被手改后：verify 不通过，指出 B 清单不一致", not v["ok"] and any("B 和 build 时的清单不一致" in p for p in v["problems"]))
        target.write_text(saved, encoding="utf-8")
        (sp / PKG / "__init__.py").write_text("__version__ = '0.0-changed'\n", encoding="utf-8")
        v = verify("v0.23.0", sp, root, out)
        check("A 被改动（容器里的安装文件变了）后：verify 不通过，指出 A 清单不一致", not v["ok"] and any(p.startswith("A 和 build") for p in v["problems"]))
        (sp / PKG / "__init__.py").write_text("__version__ = '0.0-fake'\n", encoding="utf-8")
        # 3b. 补丁集合（sets.txt）：只打集合里列出的补丁，B 目录带 -set-<集合名>
        (patches / "v0.23.0" / "sets.txt").write_text("# 注释\nonly010=010-test.patch\nblank=\n", encoding="utf-8")
        r = build("v0.23.0", sp, root, patches, d / "out-set", True, None, "only010")
        check("补丁集合 only010：只打 010，B 目录是 v0.23.0-set-only010，报告里记了 patch_set",
              r["ok"] and len(r["patches"]) == 1 and r["patches"][0]["file"] == "010-test.patch" and r["patch_set"] == "only010" and r["B"] == str(root / "v0.23.0-set-only010" / PKG))
        r = build("v0.23.0", sp, root, patches, d / "out-set", True, None, "blank")
        check("补丁集合 blank（空集合）：一个补丁都不打，B == A", r["ok"] and not r["patches"] and not r["changed"]["modified"])
        v = verify("v0.23.0", sp, root, d / "out-set", None, "blank")
        check("补丁集合 blank 的 verify：通过", v["ok"] and v["patch_set"] == "blank", v["problems"])
        try:
            build("v0.23.0", sp, root, patches, d / "out-set", True, None, "nope")
            rejected = False
        except OverlayError:
            rejected = True
        check("未知的集合名：报错", rejected)
        # 4. 没有补丁目录：B == A 的对照组
        r = build("v9.9.9", sp, root, patches, d / "out9")
        check("patches/<版本>/ 不存在：拷贝成功、无补丁、B 与 A 相同", r["ok"] and not r["patches"] and not r["changed"]["modified"] and r["changed"]["unchanged"] == 2)
        # 5. 错误路径
        try:
            build("v0.23.0", sp, root, patches, out)
            rejected = False
        except OverlayError:
            rejected = True
        check("B 已存在且没加 --force：拒绝", rejected)
        try:
            build("v0.23.0", d / "nope", root, patches, out)
            rejected = False
        except OverlayError:
            rejected = True
        check("site-packages 里没有 vllm_ascend：报错", rejected)
        import contextlib
        import io

        def cli(*argv):
            """跑一次命令行入口；argparse 的用法错误以 SystemExit(2) 抛出，这里换成返回码。"""
            with contextlib.redirect_stderr(io.StringIO()), contextlib.redirect_stdout(io.StringIO()):
                try:
                    return main(list(argv))
                except SystemExit as e:
                    return e.code
        rc, rc2 = cli("build"), cli("nonsense")
        check("缺 --version / 未知子命令：退出码 2", rc == EXIT_USAGE and rc2 == EXIT_USAGE)
        rc = cli("verify", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(root), "--out", str(out))
        check("命令行 verify：退出码 0", rc == EXIT_OK)
        rc = cli("build", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(root), "--patches-dir", str(patches), "--out", str(out), "--force")
        check("命令行 build：退出码 0", rc == EXIT_OK)
        rc = cli("build", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(root), "--patches-dir", str(patches), "--out", str(d / "out-set"), "--force", "--patch-set", "only010")
        check("命令行 build --patch-set：退出码 0", rc == EXIT_OK)
        bad = d / "bad-patches" / "v0.23.0"
        bad.mkdir(parents=True)
        (bad / "010-broken.patch").write_text(
            "".join(difflib.unified_diff(["def nothing():\n", "    return 0\n"], ["def nothing():\n", "    return 9\n"],
                                         f"a/{PKG}/compilation/acl_graph.py", f"b/{PKG}/compilation/acl_graph.py")), encoding="utf-8")
        rc = cli("build", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(root), "--patches-dir", str(bad.parent), "--out", str(out))
        check("补丁打不上时命令行 build：退出码 1", rc == EXIT_FAIL)
        rc = cli()
        check("不带子命令：打印帮助，退出码 2", rc == EXIT_USAGE)
    print("patch_overlay.py 自检：" + ("通过" if ok else "不通过"))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
