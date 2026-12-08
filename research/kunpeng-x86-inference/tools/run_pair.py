"""Run one command on two hosts concurrently, then collect both evidence directories."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import re
import shlex
import shutil
import subprocess
import sys
import uuid

from run_trial import PROFILE_MODES, persist, safe_name, utc


def run_side(role, args, cmd, pairdir, batch):
    host = getattr(args, role)
    project = getattr(args, role + "_dir")
    setup = getattr(args, role + "_setup")
    python = getattr(args, role + "_python")
    targets = ["env", "BENCH_PAIR_TOKEN=" + batch["pair_token"],
               "BENCH_LOOPBACK_TEST=" + str(int(args.loopback_test)),
               python, "tools/run_trial.py", "--root", "results", "--trial", args.trial,
               "--lane", args.lane, "--cache", args.cache, "--profile", args.profile, "--timeout", str(args.timeout)]
    if args.cache_key:
        targets += ["--cache-key", args.cache_key]
    if not args.loopback_test:
        targets += ["--require-arch", "aarch64" if role == "arm" else "x86_64"]
    targets += ["--", *cmd]
    source = Path(project) / "results" / args.trial
    stage = pairdir / (role + ".partial")
    dest = pairdir / role
    if args.collect_only and dest.exists():
        prior = json.loads((dest / "manifest.json").read_text())
        if prior.get("pair_token") == batch["pair_token"] and prior.get("status") in ("ok", "failed"):
            return {"trial_status": prior["status"], "exit_code": prior["exit_code"]}
        raise ValueError(f"{dest} already exists, inspect its manifest")
    # Paths for SSH/scp are validated up front. Quote all application arguments,
    # including spaces and literal shell metacharacters, for the remote shell.
    preamble = "cd " + shlex.quote(project) + " && "
    if setup:
        preamble += ". " + shlex.quote(setup) + " && "
    script = preamble + "exec " + shlex.join(targets)
    ssh_flags = ["-o", "BatchMode=yes", "-o", "ConnectTimeout=12", "-o", "ServerAliveInterval=15",
                 "-o", "ServerAliveCountMax=3"]
    launch_argv = ["bash", "-c", script] if host == "local" else [
        "ssh", *ssh_flags, host, shlex.join(["bash", "-c", script])]
    if not args.collect_only:
        with (pairdir / (role + "-launcher.log")).open("wb") as log:
            result = subprocess.run(launch_argv, stdout=log, stderr=subprocess.STDOUT)
        launch_rc = result.returncode
    else:
        launch_rc = None
    # Confirm a completed, correctly identified producer before copying a tree.
    if host == "local":
        preview = json.loads((source / "manifest.json").read_text())
    else:
        preview = json.loads(subprocess.check_output(["ssh", *ssh_flags, host,
            shlex.join(["cat", str(source / "manifest.json")])], text=True, timeout=30))
    if preview.get("pair_token") != batch["pair_token"] or preview.get("status") not in ("ok", "failed"):
        raise ValueError(f"{role}: mismatched or incomplete producer manifest. Inspect the host before recovery.")
    if stage.exists():
        # Preserve an earlier interrupted download.
        stage.rename(pairdir / (role + ".partial-" + uuid.uuid4().hex[:8]))
    if host == "local":
        shutil.copytree(source, stage)
    else:
        with (pairdir / (role + "-transfer.log")).open("ab") as log:
            subprocess.run(["scp", *ssh_flags, "-r", host + ":" + str(source), str(stage)],
                           check=True, stdout=log, stderr=subprocess.STDOUT)
    record = json.loads((stage / "manifest.json").read_text())
    if record.get("pair_token") != batch["pair_token"]:
        raise ValueError(f"{role}: result belongs to a different pair. Choose a fresh trial ID.")
    if record.get("status") not in ("ok", "failed"):
        raise ValueError(f"{role}: trial is still running or interrupted before final manifest write")
    stage.rename(dest)
    return {"launch_exit_code": launch_rc, "trial_status": record["status"], "exit_code": record["exit_code"]}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for role in ("arm", "x86"):
        parser.add_argument("--" + role, required=True, help="SSH config alias or local")
        parser.add_argument("--" + role + "-dir", required=True, help="absolute directory on target containing tools/")
        parser.add_argument("--" + role + "-setup", help="optional trusted environment setup script on target")
        parser.add_argument("--" + role + "-python", default="python3", help="runner interpreter after sourcing setup")
    parser.add_argument("--output", type=Path, default=Path("collected"))
    parser.add_argument("--trial", type=safe_name, required=True)
    parser.add_argument("--lane", choices=["cpu", "npu"], required=True)
    parser.add_argument("--cache", choices=["off", "cold", "warm"], required=True)
    parser.add_argument("--cache-key", type=safe_name)
    parser.add_argument("--profile", choices=PROFILE_MODES, default="none")
    parser.add_argument("--timeout", type=float, default=3600)
    parser.add_argument("--loopback-test", action="store_true", help="two local directories only; bypass hardware architecture gates")
    parser.add_argument("--collect-only", action="store_true", help="recover evidence from an existing pair without rerunning it")
    parser.add_argument("command", nargs=argparse.REMAINDER)
    args = parser.parse_args()
    cmd = args.command[1:] if args.command[:1] == ["--"] else args.command
    if not args.collect_only and not cmd:
        parser.error("pass -- followed by command arguments")
    if args.loopback_test and not (args.arm == args.x86 == "local" and
                                   Path(args.arm_dir).resolve() != Path(args.x86_dir).resolve() and args.lane == "cpu"):
        parser.error("loopback test requires two distinct local project paths and CPU lane")
    for role in ("arm", "x86"):
        host = getattr(args, role)
        path = getattr(args, role + "_dir")
        if not re.fullmatch(r"[A-Za-z0-9_][A-Za-z0-9_.@-]*", host):
            parser.error("use a simple SSH alias (configure custom port in ~/.ssh/config)")
        if not os.path.isabs(path) or (host != "local" and not re.fullmatch(r"/[a-zA-Z0-9_./-]+", path)):
            parser.error("remote project paths must be absolute and contain only plain path characters")
        setup = getattr(args, role + "_setup")
        if setup and not os.path.isabs(setup):
            parser.error("target setup file paths must be absolute")
    pairdir = args.output.resolve() / args.trial
    path = pairdir / "pair.json"
    if args.collect_only:
        batch = json.loads(path.read_text())
        if (batch["arm"], batch["x86"], batch["arm_dir"], batch["x86_dir"]) != (
                args.arm, args.x86, args.arm_dir, args.x86_dir):
            parser.error("recovery endpoints must match the existing pair")
    else:
        pairdir.mkdir(parents=True, exist_ok=False)
        batch = {"trial": args.trial, "pair_token": uuid.uuid4().hex, "arm": args.arm, "x86": args.x86,
                 "arm_dir": args.arm_dir, "x86_dir": args.x86_dir, "command": cmd,
                 "created_utc": utc(), "loopback_test": args.loopback_test,
                 "lane": args.lane, "cache": args.cache, "cache_key": args.cache_key, "profile": args.profile}
        persist(path, batch)
    # Concurrent host launches. Wall clocks need not match to compare same-host elapsed times.
    with ThreadPoolExecutor(max_workers=2) as pool:
        futures = {role: pool.submit(run_side, role, args, cmd, pairdir, batch) for role in ("arm", "x86")}
        for role, future in futures.items():
            try:
                batch[role + "_result"] = future.result()
            except Exception as exc:
                batch[role + "_result"] = {"error": str(exc)}
            persist(path, batch)
    print(path)
    return 0 if all(batch[role + "_result"].get("exit_code") == 0 and
                    batch[role + "_result"].get("launch_exit_code") in (0, None) for role in futures) else 1


if __name__ == "__main__":
    sys.exit(main())
