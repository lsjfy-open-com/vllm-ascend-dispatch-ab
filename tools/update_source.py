#!/usr/bin/env python3
"""跟进 vllm-ascend main：把 source/ 下的 5 个文件整体换成指定 commit 的字节，并重写 SOURCES.json。

需要联网（GitHub contents API），只在外网机器上用；内网不需要跑它。

    python3 tools/update_source.py                 # main 最新
    python3 tools/update_source.py 28e99314da8b    # 指定 commit
    python3 tools/update_source.py --check         # 只比对不改

做完后必须重跑：cd dispatch_ab_mock && python3 run_ab.py --quick   （三项正确性核对都要通过）
"""
import argparse
import base64
import hashlib
import json
import subprocess
import sys
import urllib.error
import urllib.request
from datetime import date, datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "dispatch_ab_mock" / "source"
MANIFEST = SOURCE / "SOURCES.json"
API = "https://api.github.com/repos/vllm-project/vllm-ascend"


def api(url):
    for attempt in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "dispatch-ab"}), timeout=40) as r:
                return json.load(r)
        except urllib.error.URLError as e:  # github.com 时好时坏，重试
            if attempt == 3:
                raise
            print(f"  重试 {url}: {e}", file=sys.stderr)


def git_blob_sha(raw):
    return hashlib.sha1(b"blob %d\0" % len(raw) + raw).hexdigest()


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("ref", nargs="?", default="main")
    ap.add_argument("--check", action="store_true", help="只比对本地与远端，不写文件")
    args = ap.parse_args()

    old = json.loads(MANIFEST.read_text(encoding="utf-8"))
    head = api(f"{API}/commits/{args.ref}")
    commit = head["sha"]
    print(f"远端 {args.ref} = {commit[:12]}  {head['commit']['committer']['date']}")
    changed = []
    entries = []
    for e in old["files"]:
        d = api(f"{API}/contents/{e['upstream']}?ref={commit}")
        if "content" not in d:
            sys.exit(f"!! {e['upstream']} 在 {commit[:12]} 不存在了（可能被改名/删除）：{d.get('message')}")
        raw = base64.b64decode(d["content"])
        local = SOURCE / e["local"]
        same = local.exists() and local.read_bytes() == raw
        print(f"{'相同' if same else '更新'}  {e['upstream']}  blob={d['sha'][:10]}  {len(raw)} B")
        if not same:
            changed.append(e["local"])
            if not args.check:
                local.write_bytes(raw)
        entries.append({**e, "git_blob_sha": d["sha"], "sha256": hashlib.sha256(raw).hexdigest()})
    if args.check:
        print("有变化：" + (", ".join(changed) if changed else "无"))
        return 0
    old.update({"head_commit": commit, "head_commit_date": head["commit"]["committer"]["date"],
                "fetched": datetime.now(timezone.utc).astimezone().date().isoformat(),
                "head_subject": head["commit"]["message"].splitlines()[0], "files": entries})
    MANIFEST.write_text(json.dumps(old, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"SOURCES.json 已更新 → {commit[:12]}；改动文件：{changed or '无'}")
    for p in SOURCE.rglob("*.py"):
        subprocess.run([sys.executable, "-m", "py_compile", str(p)], check=True)
        p.with_suffix(".pyc").unlink(missing_ok=True)
        p.parent.joinpath("__pycache__").rmdir() if p.parent.joinpath("__pycache__").exists() and not list(p.parent.joinpath("__pycache__").iterdir()) else None
    print("语法检查通过。现在请运行：cd dispatch_ab_mock && python3 run_ab.py --quick")
    return 0


if __name__ == "__main__":
    sys.exit(main())
