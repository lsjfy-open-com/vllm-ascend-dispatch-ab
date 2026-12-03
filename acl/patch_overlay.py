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
  3. 对 B 按"目录 + 文件名"排序依次打 patches/<版本>/*.patch（-p1，工作目录 = <root>/<版本>）。打补丁的工具由 --patch-tool / AB_PATCH_TOOL 选择
     （auto / external / python，默认 auto）：external = 外部命令 `patch -p1 --forward`；python = 本文件内置的应用器 apply_unified_diff()（纯标准库）；
     auto = 有 patch 命令就用它，没有就用内置的。两种工具打同一个补丁的结果应逐字节相同（--selftest 拿 patches/ 里的真实补丁比对）。
     patches/<版本>/ 不存在或为空也算成功（B == A，就是"原样拷贝"的对照组）。任何一个 patch 打失败：记下来、退出码 1，B 留着供排查。
  4. 写 A、B 两份 sha256 清单（manifest_A.txt / manifest_B.txt，每行 "<sha256>  <相对路径>"），并把 `diff -ru A B` 原文存成 overlay.diff。
     结果写到 --out（默认 acl/overlay_out/<版本>/），汇总在 patch_overlay.json（schema acl_patch_overlay/1）。
verify 做什么：重新算 A、B 的清单，和 build 时存的清单逐行比对；再算"B 相对 A 改了哪些文件"，和 overlay.diff 里的文件集合比对。
  全部一致退出码 0，否则 1。启动测试前跑一次，保证跑的是"打过补丁、且只打了这些补丁"的 B。

    python3 acl/patch_overlay.py --print-patch-tool   # 只打印 auto 模式下会用的工具（external / python），acl/run_023.sh 开头打印用
    AB_PATCH_TOOL=python|external|auto                 # 强制打补丁的工具（也可用 build --patch-tool）；不设 = auto

退出码：0 成功；1 失败（找不到 A / patch 失败 / 校验不一致 / 自检不通过）；2 用法错误。
依赖：Python 只用标准库（不引入第三方包）。外部命令：patch（打补丁，可选 —— 没有时自动改用内置应用器）、diff（存 overlay.diff 原文，仍需要）。

内置应用器 apply_unified_diff() 的边界（宁可失败，不可打错）：
  - 只认文本的 unified diff：`--- a/路径` / `+++ b/路径` 文件头 + `@@ -旧起,旧长 +新起,新长 @@` 的 hunk；不做模糊匹配（fuzz）、不支持二进制补丁和重命名、
    不判断"已经打过"（对不上就报错）。文件和补丁都按 UTF-8 读写，不是 UTF-8 直接报错。
  - hunk 头里的起始行是锚点：锚点处对不上时，只在附近 ±MAX_SEARCH_OFFSET 行内找**唯一**一处匹配；找不到或多于一处都报错，不猜。
  - 一个补丁里的全部文件先全部匹配、后一次性写盘：任何一处对不上，这个补丁一个字节都不写（不像 patch 那样留下 .rej / .orig）。
  - 未改动的行保留它原来的换行符；新增的行用原文件里占多数的换行风格（LF / CRLF）。
"""
import argparse
import datetime
import hashlib
import json
import os
import platform
import re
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


PATCH_TOOLS = ("auto", "external", "python")   # auto = 有 patch 命令用 patch，没有用内置应用器；后两个是强制
PATCH_TOOL_NAME = {"external": "patch 命令", "python": "内置应用器"}


# --------------------------------------------------------------------------------------
# 内置的 unified diff 应用器（纯标准库；没有 patch 命令时用它打补丁。行为保守：宁可失败，不可打错）
# --------------------------------------------------------------------------------------
HUNK_RE = re.compile(r"^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@")
LINE_RE = re.compile(r"([^\r\n]*)(\r\n|\n|\r|)")   # 一行 = 内容 + 行尾；文件最后一行可能没有行尾（行尾为空串）
NO_NEWLINE = "\\ No newline"                      # git / diff 的 `\ No newline at end of file` 标记行
MAX_SEARCH_OFFSET = 500                           # hunk 头的起始行处对不上时，只在 ±这么多行内找唯一匹配


def _split_lines(text):
    """文件内容 → [(行内容, 行尾)]，行尾 ∈ {"\\r\\n", "\\n", "\\r", ""}。空文本 → []。"""
    out, pos = [], 0
    while pos < len(text):
        m = LINE_RE.match(text, pos)
        out.append((m.group(1), m.group(2)))
        pos = m.end()
    return out


def _dominant_eol(lines):
    """原文件里占多数的换行风格（没有可依据的行时用 LF）。新增的行用它。"""
    n_crlf = sum(1 for _, e in lines if e == "\r\n")
    n_lf = sum(1 for _, e in lines if e == "\n")
    return "\r\n" if n_crlf > n_lf else "\n"


def _decode(data, what):
    try:
        return data.decode("utf-8")
    except UnicodeDecodeError as e:
        raise OverlayError(f"内置应用器只处理 UTF-8 文本，{what} 不是（{e}）；二进制补丁 / 文件请用外部 patch 命令")


def _strip_path(raw, strip, what, patch_name):
    """去掉前 strip 段路径（patch -p1 的 strip=1 就是去掉 a/ 或 b/）。/dev/null → None；拒绝绝对路径、.. 和段数不够的路径。"""
    if raw == "/dev/null":
        return None
    parts = raw.split("\t", 1)[0].rstrip("\r").split("/")
    if len(parts) <= strip:
        raise OverlayError(f"内置应用器：{patch_name} 里 {what} 的路径 {raw!r} 不足 {strip} 段，-p{strip} 之后没有剩余")
    rel = "/".join(parts[strip:])
    if not rel or rel.startswith("/") or any(x in ("", ".", "..") for x in rel.split("/")):
        raise OverlayError(f"内置应用器：{patch_name} 里 {what} 的路径不合法：{raw!r}")
    return rel


def _finish_hunk(hunk, sec, patch_name):
    """hunk 结束（遇到下一个 @@ / 文件头，或补丁结束）时核对：行数和 hunk 头一致；`无换行` 标记只能在各自一侧的最后一行上。"""
    rel = sec["new"] or sec["old"]
    hunk["old"] = [(c, nl) for t, c, nl in hunk["lines"] if t in " -"]   # 旧文件的行：上下文 + 要删的
    hunk["new"] = [(c, nl) for t, c, nl in hunk["lines"] if t in " +"]   # 新文件的行：上下文 + 新增的
    if len(hunk["old"]) != hunk["old_len"] or len(hunk["new"]) != hunk["new_len"]:
        raise OverlayError(f"内置应用器：{patch_name} 对 {rel} 的第 {hunk['index']} 个 hunk 行数和 hunk 头对不上"
                           f"（头：-{hunk['old_start']},{hunk['old_len']} +{hunk['new_start']},{hunk['new_len']}；实际：旧 {len(hunk['old'])} 行、新 {len(hunk['new'])} 行）")
    for side in ("old", "new"):
        for i, (_, no_nl) in enumerate(hunk[side]):
            if no_nl and i != len(hunk[side]) - 1:
                raise OverlayError(f"内置应用器：{patch_name} 对 {rel} 的第 {hunk['index']} 个 hunk 里 `\\ No newline` 不在{'旧' if side == 'old' else '新'}文件的最后一行上")


def parse_unified_diff(patch_text, strip=1, patch_name="<补丁>"):
    """unified diff 文本 → [{old, new, hunks: [...]}]。old / new 是去掉前 strip 段后的相对路径（/dev/null → None）；
    每个 hunk：old_start / old_len / new_start / new_len（来自 hunk 头）、index（这个文件里第几个 hunk，从 1 起）、
    old = 旧文件各行 [(内容, 无换行标记)]（上下文 + 要删的）、new = 新文件各行（上下文 + 新增的）。
    只认 `---` / `+++` 文件头和 `@@` hunk；diff --git / index / mode 行和补丁开头的说明文字跳过。
    行数和 hunk 头对不上、二进制补丁、重命名、看不懂的行都报错。"""
    sections, cur, hunk, minus = [], None, None, None
    raw_lines = patch_text.split("\n")
    if raw_lines and raw_lines[-1] == "":
        raw_lines.pop()   # 补丁以换行结尾时 split 多出的空串不是一行
    for ln, line in enumerate(raw_lines, 1):
        if line.startswith(("GIT binary patch", "Binary files ", "BIN(")):
            raise OverlayError(f"内置应用器：{patch_name} 第 {ln} 行是二进制补丁，不支持（请用外部 patch 命令）")
        if line.startswith("--- ") and not (hunk is not None and hunk["lines"] and (sum(t in " -" for t, _, _ in hunk["lines"]) < hunk["old_len"])):
            # 补丁里要删的一行本身以 "-- " 开头时也写成 "--- …"：hunk 还没收满行数时它是内容，不是文件头
            if hunk is not None:
                _finish_hunk(hunk, cur, patch_name)
                hunk = None
            minus = line
            continue
        if line.startswith("+++ ") and not (hunk is not None and hunk["lines"] and (sum(t in " -" for t, _, _ in hunk["lines"]) < hunk["old_len"])):
            if minus is None:
                raise OverlayError(f"内置应用器：{patch_name} 第 {ln} 行：+++ 前面没有 ---")
            cur = {"old": _strip_path(minus[4:].strip(), strip, "--- ", patch_name), "new": _strip_path(line[4:].strip(), strip, "+++ ", patch_name),
                   "hunks": [], "header_line": ln}
            minus = None
            if cur["old"] is None and cur["new"] is None:
                raise OverlayError(f"内置应用器：{patch_name} 第 {ln} 行：--- 和 +++ 不能都是 /dev/null")
            if cur["old"] is not None and cur["new"] is not None and cur["old"] != cur["new"]:
                raise OverlayError(f"内置应用器：{patch_name} 第 {ln} 行：不支持重命名（{cur['old']} → {cur['new']}）")
            sections.append(cur)
            continue
        if line.startswith("@@"):
            m = HUNK_RE.match(line.rstrip("\r"))
            if not m:
                raise OverlayError(f"内置应用器：{patch_name} 第 {ln} 行的 hunk 头看不懂：{line[:80]}")
            if cur is None:
                raise OverlayError(f"内置应用器：{patch_name} 第 {ln} 行：@@ 前面没有 --- / +++ 文件头")
            if hunk is not None:
                _finish_hunk(hunk, cur, patch_name)
            o1, o2, n1, n2 = m.groups()
            hunk = {"old_start": int(o1), "old_len": 1 if o2 is None else int(o2), "new_start": int(n1), "new_len": 1 if n2 is None else int(n2),
                    "lines": [], "index": len(cur["hunks"]) + 1, "header_line": ln}
            cur["hunks"].append(hunk)
            continue
        if hunk is None:
            continue   # diff --git / index / mode 行，或补丁开头的说明文字
        if line.startswith(NO_NEWLINE):
            if not hunk["lines"]:
                raise OverlayError(f"内置应用器：{patch_name} 第 {ln} 行：`\\ No newline` 前面没有行")
            tag, content, _ = hunk["lines"][-1]
            hunk["lines"][-1] = (tag, content, True)   # 跟在哪种行后面就作用于哪一侧：'-' → 旧文件，'+' → 新文件，' '（上下文）→ 两侧
            continue
        if line[:1] in (" ", "-", "+"):
            hunk["lines"].append((line[0], line[1:], False))
            continue
        if line == "":
            hunk["lines"].append((" ", "", False))   # 空行 = 内容为空的上下文行（有些工具会去掉行尾的空格，patch 命令也这么处理）
            continue
        raise OverlayError(f"内置应用器：{patch_name} 第 {ln} 行既不是 hunk 内容也不是文件头：{line[:80]}")
    if hunk is not None:
        _finish_hunk(hunk, cur, patch_name)
    for sec in sections:
        if not sec["hunks"]:
            raise OverlayError(f"内置应用器：{patch_name} 第 {sec['header_line']} 行的文件 {sec['new'] or sec['old']} 没有 hunk")
    return sections


def _hunk_matches(lines, pos, hunk, crlf):
    """hunk 的旧文件各行（上下文 + 要删的）是否和 lines[pos:] 逐行一致。带 `无换行` 标记的行必须是文件最后一行且确实没有换行；
    反过来，文件最后一行没有换行而补丁里有，也算对不上（补丁不是对着这份文件做的，不猜）。"""
    old = hunk["old"]
    if pos < 0 or pos + len(old) > len(lines):
        return False
    for i, (content, no_nl) in enumerate(old):
        fc, feol = lines[pos + i]
        if crlf and content.endswith("\r"):
            content = content[:-1]   # 补丁是从 CRLF 文件生成的时候，行尾的 \r 混在内容里
        at_eof = pos + i == len(lines) - 1
        if fc != content or no_nl != (at_eof and feol == ""):
            return False
    return True


def _locate_hunk(lines, hunk, rel, patch_name, crlf):
    """先用 hunk 头的起始行做锚点；对不上就在 ±MAX_SEARCH_OFFSET 行内找。返回 (行下标, 偏移行数)；找不到或多于一处都报错。"""
    if hunk["old_len"] == 0:
        pos = hunk["old_start"]   # 纯新增（-N,0）= 插在第 N 行之后；没有可匹配的旧行，只信锚点
        if pos > len(lines):
            raise OverlayError(f"内置应用器：{patch_name} 对 {rel} 的第 {hunk['index']} 个 hunk 打不上：纯新增，期望在第 {hunk['old_start']} 行之后，文件只有 {len(lines)} 行")
        return pos, 0
    anchor = hunk["old_start"] - 1
    if _hunk_matches(lines, anchor, hunk, crlf):
        return anchor, 0
    hits = [p for off in range(1, MAX_SEARCH_OFFSET + 1) for p in (anchor - off, anchor + off) if _hunk_matches(lines, p, hunk, crlf)]
    if not hits:
        raise OverlayError(f"内置应用器：{patch_name} 对 {rel} 的第 {hunk['index']} 个 hunk 打不上：期望第 {hunk['old_start']} 行起（±{MAX_SEARCH_OFFSET} 行内）找不到一致的上下文 / 要删除的行")
    if len(hits) > 1:
        raise OverlayError(f"内置应用器：{patch_name} 对 {rel} 的第 {hunk['index']} 个 hunk 打不上：期望第 {hunk['old_start']} 行起，但附近有 {len(hits)} 处都能对上"
                           f"（第 {'、'.join(str(h + 1) for h in sorted(hits)[:5])} 行等），不敢猜")
    return hits[0], hits[0] - anchor


def _apply_hunks(lines, sec, patch_name):
    """把一个文件的全部 hunk 应用到 lines（[(内容, 行尾)]）上，返回 (新的 lines, 各 hunk 的 (实际行号, 偏移))。全部 hunk 都定位成功后才拼接。"""
    rel, eol, located = sec["new"] or sec["old"], _dominant_eol(lines), []
    crlf = eol == "\r\n"
    for hunk in sec["hunks"]:
        p, off = _locate_hunk(lines, hunk, rel, patch_name, crlf)
        if located and p < located[-1][0]:
            raise OverlayError(f"内置应用器：{patch_name} 对 {rel} 的第 {hunk['index']} 个 hunk 和前一个 hunk 重叠或顺序颠倒")
        located.append((p, off, hunk))
    out, pos = [], 0
    for p, off, hunk in located:
        out.extend(lines[pos:p])
        for content, no_nl in hunk["new"]:
            out.append((content[:-1] if crlf and content.endswith("\r") else content, "" if no_nl else eol))
        pos = p + hunk["old_len"]
    out.extend(lines[pos:])
    return out, [(p + 1, off) for p, off, _ in located]


def apply_unified_diff(patch_text, target_root, strip=1, patch_name="<补丁>"):
    """用内置应用器把一个 unified diff（文本）打到 <target_root>/ 下，返回 (改动文件的相对路径列表, 说明文字)。
    先解析、再对每个文件把全部 hunk 定位，全部成功后才写盘：任何一处对不上就抛 OverlayError（信息带补丁名、hunk 序号、期望行号），
    目标树一个字节不动。`--- /dev/null` = 新建文件（已存在则报错）；`+++ /dev/null` = 删除文件（内容和补丁对不上则报错）。"""
    sections = parse_unified_diff(patch_text, strip, patch_name)
    root, loaded, plans, changed, notes = Path(target_root), {}, [], [], []
    for sec in sections:
        rel, h0 = sec["new"] or sec["old"], sec["hunks"][0]
        if sec["old"] in loaded:
            lines = loaded[sec["old"]]   # 同一个补丁里这个文件前面已经改过一次
        elif sec["old"] is None:
            if (root / rel).exists():
                raise OverlayError(f"内置应用器：{patch_name} 要新建 {rel}，但它已经存在")
            lines = []
        else:
            if not (root / sec["old"]).is_file():
                raise OverlayError(f"内置应用器：{patch_name} 对 {rel} 的第 {h0['index']} 个 hunk 打不上：文件不存在（期望第 {h0['old_start']} 行起）")
            lines = _split_lines(_decode((root / sec["old"]).read_bytes(), str(root / sec["old"])))
        if sec["new"] is None:
            if len(sec["hunks"]) != 1 or h0["old_len"] != len(lines) or not _hunk_matches(lines, 0, h0, False):
                raise OverlayError(f"内置应用器：{patch_name} 要删除 {rel}，但文件内容和补丁对不上（期望第 {h0['old_start']} 行起共 {h0['old_len']} 行）")
            new_lines, where = None, []
        else:
            new_lines, where = _apply_hunks(lines, sec, patch_name)
            loaded[rel] = new_lines
        plans.append({"rel": rel, "delete": sec["new"] is None, "lines": new_lines})
        notes.append(f"patching file {rel}\n" + "".join(f"Hunk #{h['index']} 用内置应用器打在第 {n} 行（偏移 {o:+d}）\n" for h, (n, o) in zip(sec["hunks"], where)))
        if rel not in changed:
            changed.append(rel)
    for p in plans:
        target = root / p["rel"]
        if p["delete"]:
            target.unlink()
        elif p["lines"] is not None:
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes("".join(c + e for c, e in p["lines"]).encode("utf-8"))
    return changed, "".join(notes)


def resolve_patch_tool(tool=None, which=None):
    """auto / external / python → 实际用的工具（external / python）。tool 为空时读环境变量 AB_PATCH_TOOL；都没有就是 auto。"""
    tool = (tool or os.environ.get("AB_PATCH_TOOL") or "auto").strip().lower()
    if tool not in PATCH_TOOLS:
        raise OverlayError(f"--patch-tool / AB_PATCH_TOOL 只能是 {' / '.join(PATCH_TOOLS)}（当前 {tool!r}）")
    if tool == "auto":
        return "external" if (which or shutil.which)("patch") else "python"
    return tool


def apply_patch_bytes(raw, tree, patch_name="<补丁>"):
    """内置应用器：把补丁内容（bytes）打到 <tree>（-p1），返回 (rc, 输出文字)，rc 为 0 / 1。给 acl/run_023_ab.py 这种手里是补丁字节、不是补丁文件的调用方用。"""
    try:
        _, notes = apply_unified_diff(_decode(raw, f"补丁 {patch_name}"), tree, 1, patch_name)
        return 0, notes
    except OverlayError as e:
        return 1, f"{e}\n"


def apply_patch_file(pf, target_root, tool):
    """打一个补丁文件到 <target_root>（-p1）。返回 (rc, 输出文字)：external 走 `patch -p1 --forward`，python 走内置应用器（失败不写任何文件）。"""
    if tool == "external":
        return run(["patch", "-p1", "--forward", "--no-backup-if-mismatch", "-i", str(pf)], cwd=target_root)
    return apply_patch_bytes(Path(pf).read_bytes(), target_root, Path(pf).name)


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


def _editable_location(python=None, purelib=None):
    """editable 安装（pip install -e）：site-packages 里没有 vllm_ascend/ 目录，只有指向源码目录的 .pth 或查找器。

    先看 purelib 下的 .pth 文件里有没有哪个路径下有 vllm_ascend/（不 import 任何东西）；找不到再让这个解释器 import 一次、取 __file__。都没有返回 None。"""
    py = python or sys.executable
    try:
        for pth in Path(purelib or default_site_packages(py)).glob("*.pth"):
            for line in pth.read_text(errors="replace").splitlines():
                d = line.strip()
                if d and not d.startswith(("import ", "import\t")) and (Path(d) / PKG).is_dir():
                    return Path(d)
    except (OverlayError, OSError):
        pass
    try:
        out = subprocess.run([py, "-c", f"import {PKG}; print({PKG}.__file__)"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=120)
        f = (out.stdout or "").strip().splitlines()
        if out.returncode == 0 and f:
            a = Path(f[-1]).parent.parent   # __file__ 是 <源码目录>/vllm_ascend/__init__.py，要返回它的上一级（和 <site-packages>/vllm_ascend 同一层）
            if (a / PKG).is_dir():
                return a
    except (OSError, subprocess.SubprocessError):
        pass
    return None


def locate_a(site_packages=None, python=None):
    sp = Path(site_packages) if site_packages else Path(default_site_packages(python))
    a = sp / PKG
    if a.is_dir():
        return a
    if site_packages:
        raise OverlayError(f"{a} 不存在：--site-packages 给错了，或这个目录下没有 {PKG}")
    e = _editable_location(python)   # 没有 --site-packages 时才自动找；显式给了路径就不替用户猜
    if e is not None:
        print(f"site-packages 里没有 {PKG}/：这是 editable 安装，A 取 {e}")
        return e
    raise OverlayError(f"{a} 不存在：这个 python 里没有以普通方式安装 {PKG}，也不是能识别的 editable 安装。"
                       "请用 --site-packages 指出 vllm_ascend/ 所在的目录")


def run(cmd, cwd):
    try:
        p = subprocess.run(cmd, cwd=str(cwd), stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, timeout=600)
    except FileNotFoundError as e:
        hint = "（没有 patch 命令：用 AB_PATCH_TOOL=python 或 --patch-tool python 改用内置应用器）" if cmd[0] == "patch" else "（openEuler 容器里用 yum install diffutils）"
        raise OverlayError(f"缺少外部命令 {cmd[0]}：{e}{hint}")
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


def build(version, site_packages=None, root=None, patches_dir=None, out=None, force=False, python=None, patch_set=None, patch_tool=None):
    """patch_set=None：目录下全部补丁按文件名顺序打；给了集合名就只打 patches/<版本>/sets.txt 里该集合列出的补丁。
    patch_tool：auto / external / python（空 = 环境变量 AB_PATCH_TOOL，再空 = auto），见 resolve_patch_tool()。"""
    if not version or "/" in version or version.startswith("."):
        raise OverlayError(f"--version 不合法：{version!r}")
    patch_set = patch_set or os.environ.get("AB_PATCH_SET") or None
    tool = resolve_patch_tool(patch_tool)
    root = Path(root or os.environ.get("AB_OVERLAY_ROOT") or "/ab/patched")
    patches_dir = Path(patches_dir or ROOT / "patches")
    vdir = overlay_dir(version, patch_set)
    out = Path(out or os.environ.get("AB_PATCH_OUT") or HERE / "overlay_out" / vdir)
    a = locate_a(site_packages, python)
    b = root / vdir / PKG
    report = {"schema": SCHEMA, "created": datetime.datetime.now().isoformat(timespec="seconds"), "version": version, "patch_set": patch_set,
              "hostname": platform.node(), "A": str(a), "B": str(b), "root": str(root), "pythonpath": str(root / vdir),
              "patches_dir": str(patches_dir / version), "patch_tool": tool, "patches": [], "steps": []}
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
        rc, text = apply_patch_file(pf, root / vdir, tool)
        report["patches"].append({"file": pf.name, "sha256": sha256_file(pf), "tool": tool, "rc": rc, "output_tail": text[-1500:]})
        if rc != 0:
            patch_ok = False
            break  # B 已经不一致，不再打后面的；外部 patch 留下的 .rej 文件供排查（内置应用器失败时这个补丁一个字节都不写）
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
    # "已经打过"的凭证：这个覆盖层目录里成功打上的补丁（名字 + sha256）。acl/run_023_ab.py 在没有 patch 命令时靠它判断 B 是否已经打过，
    # 不必再对 B 做反向试打（内置应用器没有这个能力）。放在输出目录而不是 B 目录里，B 的内容和 diff 不受影响。
    applied = {"schema": "acl_patch_applied/1", "dir": str(Path(root) / vdir), "patch_set": patch_set or "all",
               "patches": [{"file": x["file"], "sha256": x["sha256"]} for x in report["patches"] if x["rc"] == 0]}
    (out / "patch_applied.json").write_text(json.dumps(applied, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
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
            print(f"  patch {p['file']:<40} rc={p['rc']}  工具={PATCH_TOOL_NAME.get(p.get('tool'), p.get('tool'))}" + ("" if p["rc"] == 0 else "\n" + p["output_tail"]))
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
    ap.add_argument("--print-patch-tool", action="store_true", help="只打印 auto 模式下会用的打补丁工具（external / python）然后退出；给 acl/run_023.sh 开头打印用")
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
            s.add_argument("--patch-tool", choices=PATCH_TOOLS, help="打补丁的工具（也可用环境变量 AB_PATCH_TOOL）：external = patch 命令；python = 内置应用器；auto = 有 patch 用 patch，没有用内置的（默认）")
    a = ap.parse_args(argv)
    if a.selftest:
        return selftest()
    if a.print_patch_tool:
        try:
            print(resolve_patch_tool())
            return EXIT_OK
        except OverlayError as e:
            print(f"!! {e}", file=sys.stderr)
            return EXIT_FAIL
    if not a.cmd:
        ap.print_help()
        return EXIT_USAGE
    try:
        if a.cmd == "build":
            r = build(a.version, a.site_packages, a.root, a.patches_dir, a.out, a.force, a.python, a.patch_set, a.patch_tool)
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
# 自检
# --------------------------------------------------------------------------------------
class _Selftest:
    """自检用的计数器：check(名称, 条件, 失败详情)。"""

    def __init__(self):
        self.ok = True

    def check(self, name, cond, detail=""):
        self.ok = self.ok and bool(cond)
        print(f"{'通过' if cond else '不通过'}  {name}" + (f"  ← {str(detail)[:300]}" if not cond and detail else ""))

    def skip(self, name, why):
        print(f"跳过    {name}  ← {why}")


def _tree_bytes(root):
    """目录里全部文件 → {相对路径: 内容}，用来逐字节比较。"""
    root = Path(root)
    return {p.relative_to(root).as_posix(): p.read_bytes() for p in sorted(root.rglob("*")) if p.is_file()}


def _selftest_overlay(st, d, tool):
    """假包上的 build / verify 全流程（原来的自检），用指定的打补丁工具跑一遍。"""
    import contextlib
    import difflib
    import io
    name = f"[{PATCH_TOOL_NAME[tool]}] "
    with contextlib.ExitStack() as stack:
        if tool != "auto":
            stack.enter_context(_env(AB_PATCH_TOOL=tool))

        def cli(*argv):
            """跑一次命令行入口；argparse 的用法错误以 SystemExit(2) 抛出，这里换成返回码。返回 (返回码, 标准输出)。"""
            buf = io.StringIO()
            with contextlib.redirect_stderr(io.StringIO()), contextlib.redirect_stdout(buf):
                try:
                    rc = main(list(argv))
                except SystemExit as e:
                    rc = e.code
            return rc, buf.getvalue()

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
        target = root / "v0.23.0" / PKG / "compilation" / "acl_graph.py"
        st.check(name + "拷贝：B 有 A 的全部 .py，且不带 __pycache__", target.is_file() and not (root / "v0.23.0" / PKG / "__pycache__").exists())
        st.check(name + "补丁按文件名顺序打：010 成功、020 失败被记录，build 报告 ok=false，报告项里记了 tool",
                 r["patches"][0]["rc"] == 0 and r["patches"][1]["rc"] != 0 and r["ok"] is False and r["patch_tool"] == tool and all(p["tool"] == tool for p in r["patches"]), r["patches"])
        st.check(name + "打上的补丁生效：f() 返回 100", "return 100" in target.read_text(encoding="utf-8"))
        st.check(name + "A 没被动：f() 仍返回 1，__pycache__ 还在", orig == (sp / PKG / "compilation" / "acl_graph.py").read_text(encoding="utf-8") and (sp / PKG / "__pycache__" / "x.cpython-39.pyc").exists())
        if tool == "external":
            st.check(name + "changed 统计：修改 1 个；外部 patch 失败时留下 .rej（不留下 .orig）", r["changed"]["modified"] == ["compilation/acl_graph.py"]
                     and r["changed"]["added"] == ["compilation/acl_graph.py.rej"], r["changed"])
        else:
            st.check(name + "打不上的补丁不留下任何东西：没有 .rej / .orig，文件里只有 010 的改动", r["changed"]["modified"] == ["compilation/acl_graph.py"] and r["changed"]["added"] == []
                     and target.read_text(encoding="utf-8") == new, r["changed"])
        st.check(name + "两份 sha256 清单写出且 A≠B", (out / "manifest_A.txt").is_file() and (out / "manifest_B.txt").is_file()
                 and (out / "manifest_A.txt").read_text(encoding="utf-8") != (out / "manifest_B.txt").read_text(encoding="utf-8"))
        diff = (out / "overlay.diff").read_text(encoding="utf-8")
        st.check(name + "overlay.diff 里有 acl_graph.py 的 hunk 原文", "return 100" in diff and "return 1" in diff and "acl_graph.py" in diff)
        st.check(name + "打印的 PYTHONPATH 指向 <root>/<版本>", r["pythonpath"] == str(root / "v0.23.0"))
        # 2. 只留能打上的补丁重建：ok=true，verify 通过
        (patches / "v0.23.0" / "020-broken.patch").unlink()
        r = build("v0.23.0", sp, root, patches, out, force=True)
        st.check(name + "--force 重建：只有一个补丁时 build ok=true", r["ok"] is True and len(r["patches"]) == 1)
        v = verify("v0.23.0", sp, root, out)
        st.check(name + "verify：清单和 diff 都一致，退出码 0", v["ok"], v["problems"])
        # 3. B 被改动 / A 被改动 → verify 必须报出来
        saved = target.read_text(encoding="utf-8")
        target.write_text(saved.replace("return 100", "return 101"), encoding="utf-8")
        v = verify("v0.23.0", sp, root, out)
        st.check(name + "B 被手改后：verify 不通过，指出 B 清单不一致", not v["ok"] and any("B 和 build 时的清单不一致" in p for p in v["problems"]))
        target.write_text(saved, encoding="utf-8")
        (sp / PKG / "__init__.py").write_text("__version__ = '0.0-changed'\n", encoding="utf-8")
        v = verify("v0.23.0", sp, root, out)
        st.check(name + "A 被改动（容器里的安装文件变了）后：verify 不通过，指出 A 清单不一致", not v["ok"] and any(p.startswith("A 和 build") for p in v["problems"]))
        (sp / PKG / "__init__.py").write_text("__version__ = '0.0-fake'\n", encoding="utf-8")
        # 3b. 补丁集合（sets.txt）：只打集合里列出的补丁，B 目录带 -set-<集合名>
        (patches / "v0.23.0" / "sets.txt").write_text("# 注释\nonly010=010-test.patch\nblank=\n", encoding="utf-8")
        r = build("v0.23.0", sp, root, patches, d / "out-set", True, None, "only010")
        st.check(name + "补丁集合 only010：只打 010，B 目录是 v0.23.0-set-only010，报告里记了 patch_set",
                 r["ok"] and len(r["patches"]) == 1 and r["patches"][0]["file"] == "010-test.patch" and r["patch_set"] == "only010" and r["B"] == str(root / "v0.23.0-set-only010" / PKG))
        r = build("v0.23.0", sp, root, patches, d / "out-set", True, None, "blank")
        st.check(name + "补丁集合 blank（空集合）：一个补丁都不打，B == A", r["ok"] and not r["patches"] and not r["changed"]["modified"])
        v = verify("v0.23.0", sp, root, d / "out-set", None, "blank")
        st.check(name + "补丁集合 blank 的 verify：通过", v["ok"] and v["patch_set"] == "blank", v["problems"])
        try:
            build("v0.23.0", sp, root, patches, d / "out-set", True, None, "nope")
            rejected = False
        except OverlayError:
            rejected = True
        st.check(name + "未知的集合名：报错", rejected)
        # 4. 没有补丁目录：B == A 的对照组
        r = build("v9.9.9", sp, root, patches, d / "out9")
        st.check(name + "patches/<版本>/ 不存在：拷贝成功、无补丁、B 与 A 相同", r["ok"] and not r["patches"] and not r["changed"]["modified"] and r["changed"]["unchanged"] == 2)
        # 5. 错误路径
        try:
            build("v0.23.0", sp, root, patches, out)
            rejected = False
        except OverlayError:
            rejected = True
        st.check(name + "B 已存在且没加 --force：拒绝", rejected)
        try:
            build("v0.23.0", d / "nope", root, patches, out)
            rejected = False
        except OverlayError:
            rejected = True
        st.check(name + "site-packages 里没有 vllm_ascend：报错", rejected)
        # editable 安装（pip install -e）：site-packages 里没有 vllm_ascend/，只有 .pth 指向源码目录。不设 --site-packages 时要能自动找到
        src = d / "editable-src" / PKG
        shutil.copytree(sp / PKG, src)
        saved_tree = d / "saved-tree"
        shutil.move(str(sp / PKG), str(saved_tree))
        sp2 = d / "sp-editable"
        sp2.mkdir()
        (sp2 / "__editable__.vllm_ascend.pth").write_text("import os; os.environ['X'] = '1'\n" + str(src.parent) + "\n", encoding="utf-8")
        found = _editable_location(None, sp2)
        st.check(name + "editable 安装：.pth 指向源码目录，自动找到 A", found == src.parent)
        (sp2 / "__editable__.vllm_ascend.pth").unlink()
        st.check(name + "既没有 vllm_ascend/ 也没有 .pth：找不到（返回 None）", _editable_location(None, sp2) is None)
        shutil.move(str(saved_tree), str(sp / PKG))
        rc, _ = cli("build")
        rc2, _ = cli("nonsense")
        st.check(name + "缺 --version / 未知子命令：退出码 2", rc == EXIT_USAGE and rc2 == EXIT_USAGE)
        rc, _ = cli("verify", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(root), "--out", str(out))
        st.check(name + "命令行 verify：退出码 0", rc == EXIT_OK)
        rc, _ = cli("build", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(root), "--patches-dir", str(patches), "--out", str(out), "--force", "--patch-tool", tool)
        st.check(name + "命令行 build --patch-tool " + tool + "：退出码 0", rc == EXIT_OK)
        rc, _ = cli("build", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(root), "--patches-dir", str(patches), "--out", str(d / "out-set"), "--force", "--patch-set", "only010")
        st.check(name + "命令行 build --patch-set：退出码 0", rc == EXIT_OK)
        bad = d / "bad-patches" / "v0.23.0"
        bad.mkdir(parents=True)
        (bad / "010-broken.patch").write_text(
            "".join(difflib.unified_diff(["def nothing():\n", "    return 0\n"], ["def nothing():\n", "    return 9\n"],
                                          f"a/{PKG}/compilation/acl_graph.py", f"b/{PKG}/compilation/acl_graph.py")), encoding="utf-8")
        rc, _ = cli("build", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(root), "--patches-dir", str(bad.parent), "--out", str(out))
        st.check(name + "补丁打不上时命令行 build：退出码 1", rc == EXIT_FAIL)
        rc, _ = cli()
        st.check(name + "不带子命令：打印帮助，退出码 2", rc == EXIT_USAGE)


class _env:
    """临时设置环境变量（with 用），退出时恢复原值。"""

    def __init__(self, **kw):
        self.kw, self.saved = kw, {}

    def __enter__(self):
        for k, v in self.kw.items():
            self.saved[k] = os.environ.get(k)
            os.environ[k] = v
        return self

    def __exit__(self, *exc):
        for k, v in self.saved.items():
            if v is None:
                os.environ.pop(k, None)
            else:
                os.environ[k] = v


def _selftest_builtin(st, d):
    """内置应用器本身的自检：真实补丁逐字节对比、打不上时不写盘、无换行标记、新建 / 删除、工具选择。"""
    import contextlib
    import io
    has_patch = shutil.which("patch") is not None

    def ext(pf, tree):        return run(["patch", "-p1", "--forward", "--no-backup-if-mismatch", "-r", "-", "-i", str(pf)], cwd=tree)

    def py(pf, tree):
        return apply_unified_diff(Path(pf).read_text(encoding="utf-8"), tree, 1, Path(pf).name)

    def write(rel, text):
        p = d / rel
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_bytes(text.encode("utf-8"))
        return p

    def both(patch_rel, before_rel, what, want):
        """同一个小补丁分别用外部 patch 和内置应用器打到同一份文件的副本上，和期望字节比，也互相比。"""
        trees = {}
        for tool in (["external"] if has_patch else []) + ["python"]:
            tree = d / f"{what}-{tool}"
            write(f"{tree.name}/{before_rel[0]}", before_rel[1])
            if tool == "external":
                rc, text = ext(d / patch_rel, tree)
                if rc != 0:
                    return False, f"外部 patch rc={rc}：{text[-200:]}"
            else:
                try:
                    py(d / patch_rel, tree)
                except OverlayError as e:
                    return False, f"内置应用器报错：{e}"
            trees[tool] = _tree_bytes(tree)
        got = trees["python"][before_rel[0]]
        return got == want.encode("utf-8") and all(t == trees["python"] for t in trees.values()), {"期望": want, "内置": got.decode("utf-8"), "外部": {k: v[before_rel[0]].decode("utf-8") for k, v in trees.items() if k != "python"}}

    # 1. patches/v0.23.0/sets.txt 里的全部集合：内置应用器 vs `patch -p1 --forward`，按集合顺序打（211 以 210 打上后的文件为基准），每打一个补丁比一次字节
    pdir = ROOT / "patches" / "v0.23.0"
    src = ROOT / "dispatch_ab_mock" / "source_v0.23.0" / PKG
    sets = read_patch_sets(pdir / "sets.txt")
    if not src.is_dir() or not sets:
        st.skip("真实补丁逐字节比较", f"找不到 {src} 或 {pdir / 'sets.txt'}")
    else:
        for sname, files in sets.items():
            if not files:
                continue
            trees = {t: d / f"set-{sname}-{t}" for t in (["external"] if has_patch else []) + ["python"]}
            for t in trees.values():
                shutil.copytree(src, t / PKG, ignore=IGNORE)   # 补丁路径是 vllm_ascend/…，树的根是包的上一级
            ok, detail = True, ""
            for f in files:
                if has_patch:
                    rc, text = ext(pdir / f, trees["external"])
                    ok = ok and rc == 0
                    detail = detail or ("" if rc == 0 else f"外部 patch 打 {f} rc={rc}：{text[-200:]}")
                try:
                    changed, _ = py(pdir / f, trees["python"])
                except OverlayError as e:
                    ok, detail = False, f"内置应用器打 {f} 报错：{e}"
                    break
                if has_patch and ok and _tree_bytes(trees["external"]) != _tree_bytes(trees["python"]):
                    diff = sorted(k for k in set(_tree_bytes(trees["external"])) | set(_tree_bytes(trees["python"])) if _tree_bytes(trees["external"]).get(k) != _tree_bytes(trees["python"]).get(k))
                    ok, detail = False, f"打完 {f} 后两边不同的文件：{diff}"
                    break
            if ok:
                marks = (trees["python"] / PKG / "attention" / "attention_v1.py").read_text(encoding="utf-8")
                ok = all(f"[AB-{f[:3]}]" in marks for f in files)
                detail = "B 里缺某个补丁的 [AB-…] 标记"
            st.check(f"集合 {sname}（{len(files)} 个补丁，按 sets.txt 顺序）：内置应用器和 patch -p1 --forward 的结果逐字节相同" if has_patch else
                     f"集合 {sname}（{len(files)} 个补丁，按 sets.txt 顺序）：内置应用器能依次打上（本机没有 patch 命令，没有做逐字节比较）", ok, detail)
    # 2. 锚点对不上但在 ±N 行内有唯一匹配：文件开头多 3 行 → 偏移 +3 打上；结果 = 多出来的 3 行 + 正常结果
    if src.is_dir():
        base_tree, shifted = d / "anchor-base", d / "anchor-shifted"
        shutil.copytree(src, base_tree / PKG, ignore=IGNORE)
        py(pdir / sets["base"][0], base_tree)
        att = "attention/attention_v1.py"   # 相对 vllm_ascend/
        shutil.copytree(src, shifted / PKG, ignore=IGNORE)
        (shifted / PKG / att).write_bytes(b"# x\n# y\n# z\n" + (src / att).read_bytes())
        changed, notes = py(pdir / sets["base"][0], shifted)
        st.check("锚点对不上：文件开头多 3 行时，hunk 在附近找到唯一匹配、带偏移打上（偏移 +3），其余文件不动",
                 changed == [f"{PKG}/{att}"] and (shifted / PKG / att).read_bytes() == b"# x\n# y\n# z\n" + (base_tree / PKG / att).read_bytes() and "+3" in notes,
                 {"changed": changed, "notes": notes[-300:]})
        if has_patch:
            ext_tree = d / "anchor-ext"
            shutil.copytree(src, ext_tree / PKG, ignore=IGNORE)
            (ext_tree / PKG / att).write_bytes(b"# x\n# y\n# z\n" + (src / att).read_bytes())
            rc, text = ext(pdir / sets["base"][0], ext_tree)
            st.check("同样的偏移用外部 patch 打：结果与内置应用器逐字节相同", rc == 0 and _tree_bytes(ext_tree) == _tree_bytes(shifted), text[-200:])
    # 3. 故意打不上的补丁：报错信息带补丁名 / hunk 序号 / 期望行号；目标一个字节不动；一个补丁里后面的文件打不上时，前面的文件也不写
    tree = d / "broken"
    if src.is_dir():
        shutil.copytree(src, tree / PKG, ignore=IGNORE)
    else:
        write("broken/vllm_ascend/attention/attention_v1.py", "def a():\n    return 1\n")
    before = _tree_bytes(tree)
    bad = write("bad-context.patch", "--- a/vllm_ascend/attention/attention_v1.py\n+++ b/vllm_ascend/attention/attention_v1.py\n@@ -200,2 +200,2 @@\n context-not-here\n-def a():\n+def b():\n")
    try:
        py(bad, tree)
        err = ""
    except OverlayError as e:
        err = str(e)
    st.check("上下文不符的补丁：内置应用器报错，信息里有补丁名、hunk 序号、期望行号；目标文件一个字节没动",
             "bad-context.patch" in err and "第 1 个 hunk" in err and "第 200 行" in err and _tree_bytes(tree) == before, err)
    # 多文件用例：文件 1 改第一行（能对上），文件 2 不存在 → 报错，文件 1 也不写
    first = "vllm_ascend/attention/attention_v1.py"
    first_line = (tree / first).read_text(encoding="utf-8").split("\n", 1)[0] if (tree / first).is_file() else None
    if first_line is not None:
        multi = write("multi.patch", f"--- a/{first}\n+++ b/{first}\n@@ -1,1 +1,2 @@\n {first_line}\n+# added\n"
                                       f"--- a/vllm_ascend/attention/nope.py\n+++ b/vllm_ascend/attention/nope.py\n@@ -1,1 +1,1 @@\n-x\n+y\n")
        try:
            py(multi, tree)
            err = ""
        except OverlayError as e:
            err = str(e)
        st.check("一个补丁里两个文件、第二个打不上：报错，第一个文件也不写（先全部匹配后写盘）", "nope.py" in err and _tree_bytes(tree) == before, err)
    # 命令行：AB_PATCH_TOOL=python 时打不上 → 退出码 1
    sp = d / "sp"
    write("sp/vllm_ascend/__init__.py", "__version__ = '0'\n")
    write("sp/vllm_ascend/x.py", "a = 1\n")
    # apply_patch_bytes（手里是补丁字节时的入口）：能打上 → 0；打不上 → 1 且文件不动
    tree = d / "bytes"
    write("bytes/x.py", "a\n")
    rc, text = apply_patch_bytes(b"--- a/x.py\n+++ b/x.py\n@@ -1 +1 @@\n-a\n+b\n", tree, "ok.patch")
    rc2, text2 = apply_patch_bytes(b"--- a/x.py\n+++ b/x.py\n@@ -1 +1 @@\n-zzz\n+b\n", tree, "bad.patch")
    st.check("apply_patch_bytes：能打上返回 0 并改写文件；打不上返回 1、信息带补丁名、文件不动",
             rc == 0 and rc2 == 1 and "bad.patch" in text2 and "第 1 个 hunk" in text2 and (tree / "x.py").read_bytes() == b"b\n", (text, text2))
    bd = d / "bd"
    write("bd/v0.23.0/010-bad.patch", "--- a/vllm_ascend/x.py\n+++ b/vllm_ascend/x.py\n@@ -1,1 +1,1 @@\n-a = 2\n+a = 3\n")
    with _env(AB_PATCH_TOOL="python"):
        buf = io.StringIO()
        with contextlib.redirect_stderr(io.StringIO()), contextlib.redirect_stdout(buf):
            rc = main(["build", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(d / "root"), "--patches-dir", str(bd), "--out", str(d / "out")])
    st.check("命令行 build（AB_PATCH_TOOL=python）遇到打不上的补丁：退出码 1，B 里的文件和 A 相同，报告里记了 tool=python",
             rc == 1 and (d / "root" / "v0.23.0" / PKG / "x.py").read_bytes() == b"a = 1\n" and json.loads((d / "out" / "patch_overlay.json").read_text(encoding="utf-8"))["patch_tool"] == "python",
             buf.getvalue()[-300:])
    # 4. `\ No newline at end of file`：旧文件末尾没有换行 → 改最后一行（新文件也没有换行）/ 后面再加一行（有了）；旧文件有换行 → 新文件没有
    nl = "\\ No newline at end of file\n"
    write("nl-a.patch", f"--- a/f\n+++ b/f\n@@ -1,3 +1,3 @@\n a\n b\n-c\n{nl}+c2\n{nl}")
    write("nl-b.patch", f"--- a/f\n+++ b/f\n@@ -1,3 +1,4 @@\n a\n b\n-c\n{nl}+c\n+d\n")
    write("nl-c.patch", f"--- a/f\n+++ b/f\n@@ -1,3 +1,3 @@\n a\n b\n-c\n+c2\n{nl}")
    write("nl-bad.patch", f"--- a/f\n+++ b/f\n@@ -1,3 +1,3 @@\n a\n b\n-c\n{nl}+c2\n{nl}")
    ok, detail = both("nl-a.patch", ("f", "a\nb\nc"), "nl-a", "a\nb\nc2")
    st.check("无换行标记 ①：旧文件末尾无换行，改最后一行 → 新文件末尾仍无换行（与外部 patch 相同）", ok, detail)
    ok, detail = both("nl-b.patch", ("f", "a\nb\nc"), "nl-b", "a\nb\nc\nd\n")
    st.check("无换行标记 ②：旧文件末尾无换行，在后面再加一行 → 新文件末尾有换行", ok, detail)
    ok, detail = both("nl-c.patch", ("f", "a\nb\nc\n"), "nl-c", "a\nb\nc2")
    st.check("无换行标记 ③：旧文件末尾有换行，补丁说新文件没有 → 新文件末尾无换行", ok, detail)
    tree = d / "nl-bad-python"
    write("nl-bad-python/f", "a\nb\nc\n")
    st.check("无换行标记 ④：补丁说旧文件末尾无换行、实际有 → 内置应用器报错、文件不动",
             _raises(lambda: py(d / "nl-bad.patch", tree)) and (tree / "f").read_bytes() == b"a\nb\nc\n")
    if has_patch:
        tree = d / "nl-bad-external"
        write("nl-bad-external/f", "a\nb\nc\n")
        rc, _ = ext(d / "nl-bad.patch", tree)
        st.check("无换行标记 ④（外部 patch 对照）：同样打不上、文件不动", rc != 0 and (tree / "f").read_bytes() == b"a\nb\nc\n")
    # 5. 新建 / 删除文件；CRLF 文件保留换行符；多处匹配时不猜
    write("new.patch", "--- /dev/null\n+++ b/n.py\n@@ -0,0 +1,2 @@\n+x = 1\n+y = 2\n")
    tree = d / "new-python"
    write("new-python/keep", "k\n")
    changed, _ = py(d / "new.patch", tree)
    st.check("--- /dev/null：新建文件", changed == ["n.py"] and (tree / "n.py").read_bytes() == b"x = 1\ny = 2\n")
    write("del.patch", "--- a/n.py\n+++ /dev/null\n@@ -1,2 +0,0 @@\n-x = 1\n-y = 2\n")
    changed, _ = py(d / "del.patch", tree)
    st.check("+++ /dev/null：删除文件（内容要和补丁一致）", changed == ["n.py"] and not (tree / "n.py").exists())
    write("crlf.patch", "--- a/c.py\n+++ b/c.py\n@@ -1,3 +1,3 @@\n a\r\n-b\r\n+c2\r\n c\r\n")
    tree = d / "crlf"
    write("crlf/c.py", "a\r\nb\r\nc\r\n")
    py(d / "crlf.patch", tree)
    st.check("CRLF 文件：补丁里带 \\r 的行能对上，新增的行也用 CRLF", (tree / "c.py").read_bytes() == b"a\r\nc2\r\nc\r\n")
    write("crlf2.patch", "--- a/c.py\n+++ b/c.py\n@@ -1,3 +1,4 @@\n a\n b\n+d\n c\n")
    tree = d / "crlf2"
    write("crlf2/c.py", "a\r\nb\r\nc\r\n")
    py(d / "crlf2.patch", tree)
    st.check("CRLF 文件 + 不带 \\r 的补丁：能对上，新增的行用文件原来的 CRLF", (tree / "c.py").read_bytes() == b"a\r\nb\r\nd\r\nc\r\n")
    write("amb.patch", "--- a/amb\n+++ b/amb\n@@ -1,2 +1,2 @@\n a\n-b\n+c\n")
    tree = d / "amb"
    write("amb/amb", "x\nx\na\nb\nx\nx\na\nb\n")
    before = _tree_bytes(tree)
    try:
        py(d / "amb.patch", tree)
        err = ""
    except OverlayError as e:
        err = str(e)
    st.check("锚点处对不上、附近有两处相同的上下文：报错不猜（信息里说有几处），文件不动", "有 2 处都能对上" in err and _tree_bytes(tree) == before, err)
    st.check("二进制 / 非 UTF-8 补丁：报错", _raises(lambda: apply_unified_diff("GIT binary patch\nliteral 4\n", d)), )
    # 6. 工具选择：auto 看 patch 命令在不在；external 没有命令时 build 报错；AB_PATCH_TOOL 乱填报错
    st.check("resolve_patch_tool：auto 在有 / 没有 patch 命令时分别选 external / python；external、python 原样返回",
             resolve_patch_tool("auto", lambda _: "/bin/patch") == "external" and resolve_patch_tool("auto", lambda _: None) == "python"
             and resolve_patch_tool("external", lambda _: None) == "external" and resolve_patch_tool("python", lambda _: "/bin/patch") == "python")
    st.check("AB_PATCH_TOOL 乱填：报错", _raises(lambda: resolve_patch_tool("git")))
    with _env(AB_PATCH_TOOL="Python"):
        st.check("AB_PATCH_TOOL 不区分大小写", resolve_patch_tool() == "python")
    with _env(PATH=str(d / "no-such-dir")):
        rc, out = _cli("--print-patch-tool")
    st.check("--print-patch-tool：PATH 里没有 patch 命令时打印 python", rc == 0 and out.strip() == "python", out)
    rc, out = _cli("--print-patch-tool")
    st.check("--print-patch-tool：正常 PATH 下打印 external / python 之一", rc == 0 and out.strip() in ("external", "python"), out)
    with _env(PATH=str(d / "no-such-dir")):
        try:
            build("v0.23.0", sp, d / "root2", bd, d / "out2", patch_tool="external")
            err = "没有报错"
        except OverlayError as e:
            err = str(e)
    st.check("--patch-tool external 而机器上没有 patch：build 报错，提示改用内置应用器", "AB_PATCH_TOOL=python" in err, err)
    with _env(PATH=str(d / "no-such-dir"), AB_PATCH_TOOL="nonsense"):
        rc, _ = _cli("build", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(d / "root3"), "--patches-dir", str(bd), "--out", str(d / "out3"))
    st.check("AB_PATCH_TOOL 乱填时命令行 build：退出码 1", rc == 1)
    rc, _ = _cli("build", "--version", "v0.23.0", "--site-packages", str(sp), "--root", str(d / "root4"), "--patches-dir", str(bd), "--out", str(d / "out4"), "--patch-tool", "git")
    st.check("--patch-tool 不在 auto / external / python 里：退出码 2", rc == 2)


def _raises(fn):
    try:
        fn()
        return False
    except OverlayError:
        return True


def _cli(*argv):
    """跑一次命令行入口，返回 (返回码, 标准输出)；argparse 的用法错误（SystemExit(2)）换成返回码 2。"""
    import contextlib
    import io
    buf = io.StringIO()
    with contextlib.redirect_stderr(io.StringIO()), contextlib.redirect_stdout(buf):
        try:
            rc = main(list(argv))
        except SystemExit as e:
            rc = e.code
    return rc, buf.getvalue()


def selftest():
    import tempfile
    st = _Selftest()
    has_patch = shutil.which("patch") is not None
    if not has_patch:
        print("本机没有 patch 命令：假包流程只用内置应用器跑一遍，真实补丁不做逐字节比较")
    with tempfile.TemporaryDirectory() as d:
        for tool in (["external"] if has_patch else []) + ["python"]:
            _selftest_overlay(st, Path(d) / tool, tool)
    with tempfile.TemporaryDirectory() as d:
        _selftest_builtin(st, Path(d))
    print("patch_overlay.py 自检：" + ("通过" if st.ok else "不通过"))
    return 0 if st.ok else 1


if __name__ == "__main__":
    sys.exit(main())
