"""Capture one foreground workload and its environment in a fresh evidence directory."""
import argparse
import datetime as dt
import fcntl
import hashlib
import importlib.metadata
import json
import os
import platform
import re
import shlex
import shutil
import signal
import socket
import subprocess
import sys
import time
from pathlib import Path


NPU_PROFILES = ("msprof", "torch-npu")
PROFILE_MODES = ("none", "perf-cpu", *NPU_PROFILES)


def safe_name(value):
    if not re.fullmatch(r"[a-zA-Z0-9][a-zA-Z0-9_.-]{0,119}", value):
        raise argparse.ArgumentTypeError("use up to 120 letters, numbers, dots, dashes or underscores")
    return value


def utc():
    return dt.datetime.now(dt.timezone.utc).isoformat()


def persist(path, record):
    temporary = path.with_suffix(".tmp")
    temporary.write_text(json.dumps(record, indent=2, ensure_ascii=False) + "\n")
    temporary.replace(path)


def capture(argv):
    try:
        result = subprocess.run(argv, capture_output=True, text=True, errors="replace", timeout=8)
        return {"argv": argv, "code": result.returncode, "stdout": result.stdout, "stderr": result.stderr}
    except (OSError, subprocess.TimeoutExpired) as exc:
        return {"argv": argv, "error": str(exc)}


def cgroup_stats():
    root = Path("/sys/fs/cgroup")
    registry = Path("/proc/self/cgroup")
    if not registry.is_file():
        return {}
    for entry in registry.read_text().splitlines():
        if entry.startswith("0::"):
            candidate = root / entry[3:].lstrip("/")
            if (candidate / "cpu.stat").is_file():
                root = candidate
            break
    return {str(root / item): (root / item).read_text().strip() for item in
            ("cpu.max", "cpu.stat", "cpuset.cpus.effective", "cpuset.mems.effective")
            if (root / item).is_file()}


def snapshot(lane, profile, command):

    cmds = [["uname", "-a"], ["lscpu"], ["numactl", "--hardware"], ["numactl", "--show"],
            ["git", "rev-parse", "HEAD"]]
    if lane == "npu":
        cmds += [["npu-smi", "info"], ["npu-smi", "info", "-t", "topo"]]
    if profile == "msprof":
        cmds.append(["msprof", "--help"])
    if profile == "perf-cpu":
        cmds.append(["perf", "--version"])
    packages = {}
    for name in ["torch", "torch-npu", "vllm", "vllm-ascend", "sglang", "numpy"]:
        try:
            packages[name] = importlib.metadata.version(name)
        except importlib.metadata.PackageNotFoundError:
            packages[name] = None
    files = {}
    for name in ["/etc/os-release", "/proc/self/cgroup", "/sys/fs/cgroup/cpu.max",
                 "/sys/fs/cgroup/cpuset.cpus.effective", "/sys/fs/cgroup/cpuset.mems.effective",
                 "/usr/local/Ascend/driver/version.info", "/usr/local/Ascend/ascend-toolkit/latest/version.cfg"]:
        p = Path(name)
        if p.is_file():
            files[name] = p.read_text(errors="replace")
    names = ("OMP_NUM_THREADS", "OPENBLAS_NUM_THREADS", "ASCEND_RT_VISIBLE_DEVICES",
             "ASCEND_VISIBLE_DEVICES", "ASCEND_HOME_PATH", "VLLM_USE_V1", "TASK_QUEUE_ENABLE",
             "HCCL_BUFFSIZE", "PYTHONHASHSEED", "PYTHONPATH", "LD_LIBRARY_PATH")
    midrs = {}
    for midr in Path("/sys/devices/system/cpu").glob("cpu[0-9]*/regs/identification/midr_el1"):
        try:
            midrs.setdefault(midr.read_text().strip(), []).append(midr.parents[2].name)
        except OSError:
            continue
    scripts = list(Path(__file__).resolve().parent.glob("*.py"))
    for arg in command:
        if arg.endswith((".py", ".sh")) and Path(arg).is_file():
            scripts.append(Path(arg))
    hashes = {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in scripts}
    return {"recorded_utc": utc(), "python": sys.executable, "version": sys.version,
            "script_sha256": hashes, "midr_by_cpu": midrs, "cgroup": cgroup_stats(),
            "allowed_cpus": sorted(os.sched_getaffinity(0)) if hasattr(os, "sched_getaffinity") else None,
            "packages_in_runner_python": packages, "known_env": {k: os.environ[k] for k in names if k in os.environ},
            "files": files, "commands": [capture(cmd) for cmd in cmds]}


def configure_cache(args, env, root):
    if args.cache == "off":
        return None, None
    base = root / "caches"
    base.mkdir(exist_ok=True)
    cache = base / args.cache_key
    lock = (base / (args.cache_key + ".lock")).open("a")
    try:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        if args.cache == "cold":
            cache.mkdir()  # fail closed on reuse, even after a partial previous run
        elif not (cache / ".seeded.json").is_file():
            raise ValueError("warm run requires a successful cold run with the same cache key")
        paths = {"VLLM_CACHE_ROOT": "vllm", "XDG_CACHE_HOME": "xdg", "TRITON_CACHE_DIR": "triton",
                 "TORCHINDUCTOR_CACHE_DIR": "inductor", "ASCEND_CACHE_PATH": "ascend"}
        for var, child in paths.items():
            env[var] = str(cache / child)
        env["BENCH_CACHE_DIR"] = str(cache)
        return cache, lock
    except BaseException:
        lock.close()
        raise


def trace_inventory(trace, profile):
    exports = []
    databases = []
    raw = []
    for path in trace.rglob("*"):
        if not path.is_file() or not path.stat().st_size:
            continue
        if path.name == "trace_view.json" or (path.name.startswith("msprof_") and path.suffix == ".json"):
            exports.append(str(path.relative_to(trace)))
        db_name = re.fullmatch(r"(?:msprof_[0-9_-]+|ascend_pytorch_profiler_[0-9]+)\.db", path.name)
        analysis_db = path.name == "analysis.db" and path.parent.name == "ASCEND_PROFILER_OUTPUT"
        if db_name or analysis_db:
            with path.open("rb") as fp:
                if fp.read(16) == b"SQLite format 3\0":
                    databases.append(str(path.relative_to(trace)))
        if any(p.startswith("PROF_") for p in path.parts) and any(
                p.startswith("device_") or p == "host" for p in path.parts):
            raw.append(str(path.relative_to(trace)))
    return {"profile": profile, "exported_timelines": sorted(exports), "exported_databases": sorted(databases), "raw_files": len(raw),
            "raw_examples": sorted(raw)[:8], "requires_rank_and_window_review": profile != "none"}


def execute(argv, env, out, manifest, timeout):
    with (out / "stdout.log").open("wb") as stdout, (out / "stderr.log").open("wb") as stderr:
        proc = subprocess.Popen(argv, env=env, stdin=subprocess.DEVNULL, stdout=stdout, stderr=stderr,
                                start_new_session=True)
        manifest["child_pgid"] = proc.pid
        persist(out / "manifest.json", manifest)
        try:
            return proc.wait(timeout=timeout)
        except BaseException:
            try:
                os.killpg(proc.pid, signal.SIGTERM)
                proc.wait(timeout=10)
            except (subprocess.TimeoutExpired, ProcessLookupError):
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                proc.wait()
            raise


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path("results"))
    parser.add_argument("--trial", type=safe_name, required=True)
    parser.add_argument("--lane", choices=["cpu", "npu"], required=True)
    parser.add_argument("--cache", choices=["off", "cold", "warm"], required=True)
    parser.add_argument("--cache-key", type=safe_name)
    parser.add_argument("--require-arch", choices=["aarch64", "x86_64"])
    parser.add_argument("--timeout", type=float, default=3600, help="max foreground workload wall seconds")
    parser.add_argument("--profile", choices=PROFILE_MODES, default="none")
    parser.add_argument("command", nargs=argparse.REMAINDER)
    args = parser.parse_args()
    cmd = args.command[1:] if args.command[:1] == ["--"] else args.command
    if not args.timeout > 0:
        parser.error("--timeout must be positive")
    if not cmd or (args.cache != "off" and not args.cache_key) or (args.profile in NPU_PROFILES and args.lane != "npu"):
        parser.error("a command is required, managed caches require --cache-key, and device profilers require --lane npu")
    root = args.root.resolve()
    root.mkdir(parents=True, exist_ok=True)
    out = root / args.trial
    try:
        out.mkdir()
    except FileExistsError:
        parser.exit(2, f"trial directory already exists: {out}\n")
    trace = out / "trace"
    trace.mkdir()
    arch = {"arm64": "aarch64", "AMD64": "x86_64"}.get(platform.machine(), platform.machine())
    manifest = dict(trial=args.trial, lane=args.lane, cache=args.cache, cache_key=args.cache_key,
                    profile=args.profile, arch=arch, hostname=socket.gethostname(), cwd=os.getcwd(),
                    argv=cmd, pair_token=os.environ.get("BENCH_PAIR_TOKEN"), loopback_test=os.environ.get("BENCH_LOOPBACK_TEST") == "1", runner_pid=os.getpid(), started_utc=utc(), status="running")
    path = out / "manifest.json"
    persist(path, manifest)
    lock = None
    begin = time.monotonic()
    code = 1
    try:
        if args.require_arch and args.require_arch != arch:
            raise ValueError(f"required architecture {args.require_arch}, found {arch}")
        persist(out / "environment.json", snapshot(args.lane, args.profile, cmd))
        env = os.environ.copy()
        env.update(BENCH_TRIAL_DIR=str(out), BENCH_TRACE_DIR=str(trace),
                   BENCH_LANE=args.lane, BENCH_PROFILE=args.profile, BENCH_CACHE_DIR="")
        cache, lock = configure_cache(args, env, root)
        manifest["cache_env"] = {k: env.get(k) for k in ["BENCH_CACHE_DIR", "VLLM_CACHE_ROOT", "XDG_CACHE_HOME",
                                                         "TRITON_CACHE_DIR", "TORCHINDUCTOR_CACHE_DIR", "ASCEND_CACHE_PATH"]}
        if args.profile == "msprof":
            binary = shutil.which("msprof")
            if not binary:
                raise ValueError("msprof is missing from PATH")
            status_file = out / "profiled-app.exit"
            wrapper = out / "profiled-app.sh"
            wrapper.write_text("#!/bin/sh\n" + shlex.join(cmd) + "\nrc=$?\nprintf '%s\\n' \"$rc\" > "
                               + shlex.quote(str(status_file)) + "\nexit \"$rc\"\n")
            cmd = [binary, "--application=" + shlex.join(["/bin/sh", str(wrapper)]), "--output=" + str(trace)]
        elif args.profile == "perf-cpu":
            binary = shutil.which("perf")
            if not binary:
                raise ValueError("perf is missing from PATH")
            cmd = [binary, "record", "-e", "cpu-clock", "-F", "99", "-g", "-o",
                   str(trace / "perf.data"), "--", *cmd]
        manifest["effective_argv"] = cmd
        start = time.monotonic()
        app_rc = execute(cmd, env, out, manifest, args.timeout)
        manifest["workload_wall_s"] = time.monotonic() - start
        manifest["launcher_exit_code"] = app_rc
        code = app_rc if app_rc >= 0 else 128 - app_rc
        if args.profile == "msprof" and app_rc == 0:
            if not status_file.is_file():
                raise ValueError("msprof exited without a completed application status")
            code = int(status_file.read_text().strip())
            manifest["profiled_app_exit_code"] = code
        audit = trace_inventory(trace, args.profile)
        if args.profile == "perf-cpu":
            data = trace / "perf.data"
            audit["perf_data_bytes"] = data.stat().st_size if data.is_file() else 0
            audit["perf_data_file"] = "trace/perf.data"
        persist(out / "trace-inventory.json", audit)
        if code == 0 and args.profile == "perf-cpu" and not audit["perf_data_bytes"]:
            raise ValueError("perf did not produce a nonempty trace/perf.data")
        if code == 0 and args.profile in NPU_PROFILES and (not (audit["exported_timelines"] or audit["exported_databases"]) or not audit["raw_files"]):
            raise ValueError("profiler produced no raw and exported timeline pair; preserve partial data for offline review")
        if code == 0 and cache and args.cache == "cold":
            if not any(p.is_file() for p in cache.rglob("*")):
                raise ValueError("managed cache is empty after cold run; inspect adapter and cache paths")
            persist(cache / ".seeded.json", {"cold_trial": args.trial, "finished_utc": utc()})
    except (ValueError, OSError) as exc:
        manifest["error"] = str(exc)
        print(exc, file=sys.stderr)
        code = 1
    except subprocess.TimeoutExpired:
        manifest["error"] = "foreground workload exceeded timeout"
        code = 124
    except KeyboardInterrupt:
        manifest["error"] = "interrupted"
        code = 130
    finally:
        manifest["cgroup_after"] = cgroup_stats()
        manifest.update(status="ok" if code == 0 else "failed", exit_code=code, elapsed_s=time.monotonic() - begin,
                        finished_utc=utc())
        persist(path, manifest)
        if lock:
            lock.close()
    return code


if __name__ == "__main__":
    def interrupt(signum, frame):
        raise KeyboardInterrupt
    for sig in (signal.SIGTERM, signal.SIGHUP):
        signal.signal(sig, interrupt)
    sys.exit(main())
