"""Serve the local Ascend monitor, sampling the specified SSH host on demand."""
import argparse
from collections import deque
from datetime import datetime
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json
from pathlib import Path
import subprocess
from threading import Lock, Thread
import time
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parent


class Sampler:
    def __init__(self, args):
        self.args = args
        self.lock = Lock()
        self.ticks = {}
        self.tick_time = None
        self.latest = None
        self.history = deque()
        self.recent = {}
        self.error = None
        self.received = None
        self.active = time.monotonic()

    def sample(self):
        args = self.args
        ssh = ["ssh", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes",
               "-o", "ConnectTimeout=5", "-o", "ServerAliveInterval=5",
               "-o", "ServerAliveCountMax=1", "-p", str(args.port)]
        if args.control:
            ssh.extend(["-S", args.control])
        remote = "python3 -" if args.sample_cpu is None else f"python3 - --cpu {args.sample_cpu}"
        result = subprocess.run(ssh + ["--", args.host, remote],
                                input=(ROOT / "collector.py").read_bytes(),
                                capture_output=True, timeout=18)
        if result.returncode:
            raise RuntimeError(f"SSH 或采集器退出（{result.returncode}）")
        snapshot = json.loads(result.stdout)
        if not isinstance(snapshot, dict) or "cards" not in snapshot:
            raise ValueError("采集器返回了不可识别的数据")
        if snapshot.get("error"):
            raise RuntimeError(snapshot["error"])
        now = time.monotonic()
        ticks = {}
        hz = snapshot.get("clock_ticks_per_second")
        for row in snapshot.get("os_processes", []):
            pid = (row["pid"], row["start_ticks"])
            ticks[pid] = row["cpu_ticks"]
            row["cpu_pct"] = None
            if pid in self.ticks and hz and self.tick_time and now - self.tick_time < 3 * args.interval:
                change = ticks[pid] - self.ticks[pid]
                if change >= 0:
                    row["cpu_pct"] = round(100 * change / hz / (now - self.tick_time), 1)
        self.tick_time, self.ticks = now, ticks
        stamp = time.time()
        with self.lock:
            self.latest = snapshot
            self.received = stamp
            self.error = None
            starts = {p["pid"]: p["start_ticks"] for p in snapshot.get("os_processes", [])}
            self.recent = {k: v for k, v in self.recent.items() if stamp - v["last"] <= 600}
            for row in self.recent.values():
                row["current"] = False
            for p in snapshot["processes"]:
                identity = (p["card_id"], p["chip"], p["pid"], starts.get(p["container_pid"]))
                entry = self.recent.setdefault(identity, dict(pid=p["pid"], card=p["card_id"], chip=p["chip"],
                                                              first=stamp, peak_mib=None))
                entry.update(last=stamp, current=True, name=p["name"], task=p.get("task") or entry.get("task"))
                if p["memory_mib"] is not None:
                    entry["peak_mib"] = max(entry["peak_mib"] or 0, p["memory_mib"])
            self.history.append((stamp, snapshot["cards"]))
            while self.history and stamp - self.history[0][0] > 600:
                self.history.popleft()

    def run(self):
        while self.args.until is None or time.time() < self.args.until - 18:
            started = time.monotonic()
            if started - self.active < 40:
                try:
                    self.sample()
                except (OSError, ValueError, RuntimeError, subprocess.TimeoutExpired) as error:
                    with self.lock:
                        self.error = str(error)
            time.sleep(max(0.25, self.args.interval - (time.monotonic() - started)))
        with self.lock:
            self.error = "本轮监控时限已到，采样已结束"

    def read(self):
        with self.lock:
            self.active = time.monotonic()
            return {"snapshot": self.latest, "received": self.received, "error": self.error,
                    "interval": self.args.interval, "history": list(self.history),
                    "recent": [dict(p) for p in self.recent.values()],
                    "ended": self.args.until is not None and time.time() >= self.args.until - 18}


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.headers.get("Host", "").split(":")[0] not in ("127.0.0.1", "localhost"):
            self.send_error(403)
            return
        path = urlsplit(self.path).path
        if path in ("/api/status", "/api/fleet"):
            if path == "/api/status":
                payload = self.server.targets[0][2].read()
            else:
                payload = {"servers": [
                    {"id": identifier, "label": label, "status": sampler.read()}
                    for identifier, label, sampler in self.server.targets
                ]}
            body = json.dumps(payload, ensure_ascii=False).encode()
            kind = "application/json"
        elif path in ("/", "/monitor.css", "/monitor.js"):
            name = "index.html" if path == "/" else path[1:]
            body = (ROOT / name).read_bytes()
            kind = {"/": "text/html", "/monitor.css": "text/css", "/monitor.js": "text/javascript"}[path]
        else:
            self.send_error(404)
            return
        self.send_response(200)
        self.send_header("Content-Type", kind + "; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Content-Security-Policy", "default-src 'self'; style-src 'self' 'unsafe-inline'; frame-ancestors 'none'")
        self.end_headers()
        try:
            self.wfile.write(body)
        except (BrokenPipeError, ConnectionResetError):
            pass

    def log_message(self, *args):
        pass


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sample-cpu", type=int, help="management CPU on the remote host")
    targets = parser.add_mutually_exclusive_group(required=True)
    targets.add_argument("--host", help="SSH alias or user@host")
    targets.add_argument("--server", nargs=3, action="append", metavar=("ID", "HOST", "SOCKET"),
                         help="repeat for each host; use - as the socket for key-based SSH")
    parser.add_argument("--port", type=int, default=22)
    parser.add_argument("--control", help="existing OpenSSH multiplex socket")
    parser.add_argument("--listen", type=int, default=18765)
    parser.add_argument("--interval", type=int, default=3, choices=range(2, 61))
    parser.add_argument("--until", type=lambda s: datetime.fromisoformat(s).timestamp(),
                        help="stop sampling at ISO 8601 time with UTC offset")
    args = parser.parse_args()
    hosts = args.server or [("a", args.host, args.control)]
    if len({identifier for identifier, _, _ in hosts}) != len(hosts):
        parser.error("each server ID must be unique")
    if args.server and args.control:
        parser.error("specify the socket separately for each --server")
    server = ThreadingHTTPServer(("127.0.0.1", args.listen), Handler)
    server.targets = []
    for identifier, host, socket in hosts:
        settings = argparse.Namespace(**vars(args))
        settings.host = host
        settings.control = None if socket == "-" else socket
        sampler = Sampler(settings)
        label = f"服务器 {identifier.upper()} · {host.rsplit('@', 1)[-1]}"
        server.targets.append((identifier, label, sampler))
        Thread(target=sampler.run, daemon=True).start()
    print(f"http://127.0.0.1:{server.server_port}/", flush=True)
    server.serve_forever()
