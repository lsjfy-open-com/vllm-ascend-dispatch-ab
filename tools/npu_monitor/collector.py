"""One read-only Atlas snapshot, suitable for execution as 'ssh HOST python3 -'."""
import argparse
import datetime as dt
import http.client
import json
import math
import os
from pathlib import Path
import re
import socket
import stat
import subprocess
import time

ID = r"[0-9a-f]{64}"
RUNTIME_ID = re.compile(r"(?:^|/)(docker|cri-containerd|crio|libpod)[-/](" + ID + r")(?:\.scope)?(?:/|$)")
DOCKER_CONFIG = re.compile(r"(?:^|/)containers/(" + ID + r")/(hostname|hosts|resolv\.conf)$")
CONFIG_PATHS = {"/etc/hostname", "/etc/hosts", "/etc/resolv.conf"}


def number(value):
    if not re.fullmatch(r"\d+(?:\.\d+)?", value):
        return None
    return float(value) if "." in value else int(value)


def parse_smi(output):
    cards, processes = [], []
    card = None
    proc_section = False
    has_hbm = False
    for line in output.splitlines():
        if not line.lstrip().startswith("|"):
            continue
        fields = [x.strip() for x in line.strip().strip("|").split("|")]
        if "Process id" in fields:
            proc_section = True
            continue
        if any("AICore(%)" in x for x in fields):
            has_hbm = any("HBM-Usage" in x for x in fields)
        if proc_section:
            loc = re.fullmatch(r"(\d+)\s+(\d+)", fields[0])
            if loc and len(fields) in (4, 5) and fields[1].isdigit():
                processes.append(dict(card_id=int(loc[1]), chip=int(loc[2]), pid=int(fields[1]),
                                      container_pid=number(fields[4]) if len(fields) == 5 else None,
                                      name=fields[2] or None, memory_mib=number(fields[3]),
                                      container_id=None, container_name=None))
            continue
        if len(fields) != 3:
            continue
        device = re.fullmatch(r"(\d+)\s+(\S+)", fields[0])
        if device:
            readings = fields[2].split()
            card = dict(id=int(device[1]), model=device[2], health=fields[1] or None,
                        power_w=number(readings[0]) if readings else None,
                        temperature_c=number(readings[1]) if len(readings) >= 2 else None)
        elif card is not None and fields[0].isdigit() and re.match(r"^[\da-fA-F]+:", fields[1]):
            readings = fields[2].split()
            # Ascend has separate Memory-Usage and HBM-Usage columns.
            match = re.search(r"(\d+)\s*/\s*(\d+)\s*$", fields[2]) if has_hbm else None
            cards.append(dict(card, chip=int(fields[0]), util_pct=number(readings[0]) if readings else None,
                              hbm_used_mib=int(match[1]) if match else None,
                              hbm_total_mib=int(match[2]) if match else None))
    if not cards:
        raise ValueError("未识别到 NPU 设备行")
    if not proc_section:
        raise ValueError("未识别到 NPU 进程表")
    return cards, processes


class LocalDocker(http.client.HTTPConnection):
    def connect(self):
        self.sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        self.sock.settimeout(self.timeout)
        self.sock.connect("/var/run/docker.sock")


def running_containers():
    """Read only the local Unix socket, irrespective of Docker context/DOCKER_HOST."""
    db = {}
    try:
        if not stat.S_ISSOCK(os.stat("/var/run/docker.sock").st_mode):
            return db, False
        conn = LocalDocker("localhost", timeout=1.5)
        try:
            conn.request("GET", "/containers/json?all=0")
            response = conn.getresponse()
            if response.status != 200:
                return db, False
            items = json.loads(response.read(4 * 1024 * 1024))
            if not isinstance(items, list):
                return db, False
            for item in items:
                cid = item["Id"]
                if not re.fullmatch(ID, cid):
                    continue
                names = item.get("Names") or []
                db[cid] = dict(id=cid, name=names[0].lstrip("/") if names else None,
                               runtime="docker", state=item.get("State"))
        finally:
            conn.close()
    except (OSError, ValueError, KeyError, TypeError, http.client.HTTPException):
        return {}, False
    return db, True


def origin(proc):
    """Use the task's runtime cgroup, or its own Docker-managed /etc mounts."""
    try:
        groups = (proc / "cgroup").read_text()
    except OSError:
        groups = ""
    for row in groups.splitlines():
        path = row.split(":", 2)[-1]
        match = RUNTIME_ID.search(path)
        if match:
            return match[2], {"cri-containerd": "containerd", "libpod": "podman"}.get(match[1], match[1])
    try:
        mounts = (proc / "mountinfo").read_text()
    except OSError:
        return None, None
    ids = {}
    for row in mounts.splitlines():
        parts = row.split()
        if len(parts) < 6 or parts[4] not in CONFIG_PATHS:
            continue
        match = DOCKER_CONFIG.search(parts[3])
        if match and parts[4] == "/etc/" + match[2] and "/docker/" in parts[3]:
            ids.setdefault(match[1], set()).add(parts[4])
    if len(ids) == 1:
        cid, paths = next(iter(ids.items()))
        if len(paths) >= 2:
            return cid, "docker"
    return None, None


def same_lifetime(proc, before):
    try:
        ticks = int((proc / "stat").read_text().rsplit(")", 1)[1].split()[19])
        return ticks / os.sysconf("SC_CLK_TCK") <= before
    except (OSError, IndexError, ValueError):
        return False


def task_label(proc, name):
    """Emit a known role only. Arguments and complete paths stay on the monitored host."""
    try:
        log = os.readlink(proc / "fd/1")
    except OSError:
        log = ""
    service = re.fullmatch(r"/root/out/serve_([A-Za-z0-9_-]{1,24})\.out", log)
    if service:
        return f"Qwen3-0.6B 系统基准 · {service[1]}"
    try:
        cwd = os.readlink(proc / "cwd")
    except OSError:
        cwd = ""
    if cwd.startswith("/tmp/kp920-round3-"):
        sample = re.search(r"/([a-zA-Z0-9_-]+)/log(?:\.txt)?$", log)
        label = sample[1] if sample else None
        if label and re.fullmatch(r"c[01]-[0-9]+|pilot", label):
            return f"Qwen3.5-4B 图编译恢复 · {label}"
        if label and label.startswith(("home", "locality")):
            return f"Qwen3.5-4B 编译 NUMA 对照 · {label}"
        if label and label.startswith(("fake-", "heap", "profile", "function-profile")):
            return f"Qwen3.5-4B 编译恢复分析 · {label}"
        if label and label.startswith(("dispatch", "native", "mapped-")):
            return f"Qwen3.5-4B 图下发对照 · {label}"
        if log.endswith("/ref-main.log") or log.endswith("/ref-v023.log"):
            return "CPU 图下发基准（模拟 NPU）"
        if name in ("driver", "numa_copy"):
            return "ACL 小块拷贝基准" if name == "driver" else "ACL NUMA 内存拷贝基准"
        if name.startswith("python"):
            try:
                args = (proc / "cmdline").read_bytes().split(b"\0")
            except OSError:
                args = []
            scripts = {arg.rsplit(b"/", 1)[-1] for arg in args}
            for entry, desc in [(b"compile_matrix.py","编译对照编排"), (b"artifact_matrix.py","编译产物 NUMA 对照编排"),
                                (b"observe.py","实验占用采样"),(b"dispatch_trial.py","图下发实验"),
                                (b"heap_matrix.py","编译恢复内存对照编排"), (b"fake_matrix.py","编译恢复对照编排"),
                                (b"native_trial.py","图下发原生接口对照"), (b"run_023_ab.py","CPU 图下发基准（模拟 NPU）")]:
                if entry in scripts:
                    return desc
        if name in ("bash","timeout","sleep"):
            return "实验调度 / 等待"
    if name.startswith("VLLMEngineCor"):
        return "vLLM 推理引擎"
    if name == "npu-smi":
        return "设备状态查询"
    return None


def visible_processes():
    """Read a single stat record per visible PID. No argv, environment or files."""
    page_kib = os.sysconf("SC_PAGE_SIZE") / 1024
    rows = []
    with os.scandir("/proc") as entries:
        for entry in entries:
            if not entry.name.isdigit():
                continue
            try:
                record = (Path(entry.path) / "stat").read_text(errors="replace")
                head, tail = record.rsplit(")", 1)
                fields = tail.split()
                # tail[0] is stat field 3, the process state.
                rss_pages = int(fields[21])
                proc_name = head.split("(", 1)[1][:64]
                rows.append(dict(pid=int(entry.name), ppid=int(fields[1]),
                                 name=proc_name, task=task_label(Path(entry.path), proc_name), state=fields[0],
                                 rss_mib=round(rss_pages * page_kib / 1024, 2) if rss_pages >= 0 else None,
                                 cpu_ticks=int(fields[11]) + int(fields[12]), start_ticks=int(fields[19])))
            except (OSError, IndexError, ValueError):
                continue
    return rows


def snapshot():
    start = time.clock_gettime(time.CLOCK_BOOTTIME)
    stamp = dt.datetime.now(dt.timezone.utc).isoformat(timespec="milliseconds")
    host = socket.gethostname()
    sample = dict(timestamp=stamp, host=host, architecture=os.uname().machine,
                  cards=[], processes=[], containers=[], visibility={}, error=None,
                  os_processes=visible_processes(), clock_ticks_per_second=os.sysconf("SC_CLK_TCK"))
    try:
        raw = subprocess.run(["npu-smi", "info"], capture_output=True, text=True, errors="replace",
                             timeout=7, check=True, env=dict(os.environ, LC_ALL="C"))
        cards, processes = parse_smi(raw.stdout)
    except (OSError, ValueError, subprocess.SubprocessError) as exc:
        sample["error"] = f"npu-smi 采样失败（{type(exc).__name__}）"
        return sample
    containers, inventory = running_containers()
    own_id, own_runtime = origin(Path("/proc/self"))
    contained = bool(own_id or Path("/.dockerenv").exists() or Path("/run/.containerenv").exists())

    def remember(cid, runtime):
        if cid and cid not in containers:
            containers[cid] = dict(id=cid, name=None, runtime=runtime, state="running")

    remember(own_id, own_runtime)
    known = {}
    for row in processes:
        pid = row["container_pid"] if contained else row["pid"]
        if not pid:
            continue
        if contained and pid != row["pid"]:
            try:
                status = (Path("/proc") / str(pid) / "status").read_text()
                namespaced = re.search(r"^NSpid:\s*([\d \t]+)$", status, re.M)
                ids = [int(n) for n in namespaced[1].split()] if namespaced else []
            except OSError:
                ids = []
            if not ids or ids[0] != row["pid"] or ids[-1] != pid:
                continue
        if pid not in known:
            proc = Path("/proc") / str(pid)
            found = (None, None)
            if same_lifetime(proc, start):
                found = origin(proc)
                if not same_lifetime(proc, start):
                    found = (None, None)
            known[pid] = found
        cid, runtime = known[pid]
        if cid or not contained:
            row["task"] = task_label(Path("/proc") / str(pid), row["name"] or "")
        if cid:
            remember(cid, runtime)
            row.update(container_id=cid, container_name=containers[cid]["name"])
    note = ("本地 Docker 运行时列出的运行中容器，另含可由进程确认的容器。"
            if inventory else "运行时清单不可见，仅列出由本机进程 cgroup 或 Docker 配置挂载证实的容器。")
    sample.update(cards=cards, processes=processes, containers=list(containers.values()),
                  visibility=dict(scope="container" if contained else "system",
                                  container_inventory="docker" if inventory else "partial",
                                  note=note))
    return sample


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cpu", type=int, help="pin collector and npu-smi to a management CPU")
    parser.add_argument("--stream", action="store_true", help="emit newline-delimited snapshots")
    parser.add_argument("--interval", default=3.0, type=float)
    args = parser.parse_args()
    if not math.isfinite(args.interval) or args.interval < 0.5:
        parser.error("interval must be finite and at least 0.5 seconds")
    if args.cpu is not None:
        if args.cpu not in os.sched_getaffinity(0):
            parser.error("management CPU is unavailable")
        os.sched_setaffinity(0, {args.cpu})
    while True:
        started = time.monotonic()
        print(json.dumps(snapshot(), ensure_ascii=False, separators=(",", ":")), flush=True)
        if not args.stream:
            break
        time.sleep(max(0, args.interval - (time.monotonic() - started)))


if __name__ == "__main__":
    try:
        main()
    except (BrokenPipeError, KeyboardInterrupt):
        pass
