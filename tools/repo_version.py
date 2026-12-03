#!/usr/bin/env python3
"""读取仓库根目录的 VERSION 文件（键=值，每行一条）。纯标准库。

内网没有网络，实验人员每次下载新版 zip 解压到一个新目录；各脚本用这里的 release / date 标记
"这份结果来自哪一版"，文字汇报里的 ver| 行也来自这里。
"""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
VERSION_FILE = ROOT / "VERSION"


def get():
    """返回字典，例如 {"release": "r3", "date": "2026-12-03", "note": "..."}。文件缺失时返回空字典。"""
    info = {}
    try:
        for line in VERSION_FILE.read_text(encoding="utf-8").splitlines():
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                info[k.strip()] = v.strip()
    except OSError:
        pass
    return info


def line():
    """一行给人和 agent 看的版本说明。"""
    info = get()
    if not info.get("release"):
        return "仓库版本：未知（没有 VERSION 文件）"
    return "仓库版本：{release}（{date}）".format(release=info["release"], date=info.get("date", "日期未知"))


if __name__ == "__main__":
    if "--selftest" in sys.argv:
        info = get()
        assert info.get("release") and info.get("date"), info
        assert line().startswith("仓库版本：" + info["release"]), line()
        print("repo_version.py 自检：通过（" + line() + "）")
    else:
        print(line())
