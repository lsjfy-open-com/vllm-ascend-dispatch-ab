"""Restore this dashboard's SSH control connections while its local PID is alive."""
import argparse
import errno
import getpass
import os
from pathlib import Path
import pty
import resource
import select
import signal
import socket
import subprocess
import stat
import time


def alive(pid):
    try:
        os.kill(pid, 0)
        return True
    except ProcessLookupError:
        return False


def connected(host, port, path):
    if not path.is_socket():
        return False
    original = path.stat()
    probe = subprocess.run(["ssh", "-S", str(path), "-O", "check", "-p", str(port), "--", host],
                           capture_output=True, timeout=3)
    if probe.returncode == 0:
        return True
    # A killed master can leave its socket inode behind. Only remove a refused
    # socket if it's still the same inode in the user's private directory.
    with socket.socket(socket.AF_UNIX) as client:
        client.settimeout(1)
        if client.connect_ex(str(path)) == errno.ECONNREFUSED and path.exists():
            if os.path.samestat(original, path.stat()):
                path.unlink()
    return path.exists()


def reconnect(host, port, path, password):
    args = ["ssh", "-fMN", "-S", str(path), "-o", "StrictHostKeyChecking=yes",
            "-o", "PreferredAuthentications=password", "-o", "NumberOfPasswordPrompts=1",
            "-o", "ConnectTimeout=8", "-o", "ServerAliveInterval=20",
            "-o", "ServerAliveCountMax=3", "-p", str(port), "--", host]
    pid, fd = pty.fork()
    if pid == 0:
        os.execvp(args[0], args)
    deadline = time.monotonic() + 18
    output = b""
    sent = False
    try:
        while time.monotonic() < deadline:
            child, rc = os.waitpid(pid, os.WNOHANG)
            if child:
                if rc == 0 and path.is_socket():
                    return "connected"
                return "rejected" if b"permission denied" in output.lower() else "retry"
            if not select.select([fd], [], [], 0.3)[0]:
                continue
            try:
                chunk = os.read(fd, 2048)
            except OSError as exc:
                if exc.errno != errno.EIO:
                    raise
                chunk = b""
            if not chunk:
                time.sleep(0.05)
                continue
            output = (output + chunk)[-4096:]
            if not sent and output.rstrip().lower().endswith(b"password:"):
                os.write(fd, password + b"\n")
                sent = True
            if b"permission denied" in output.lower() or b"host key verification failed" in output.lower():
                # Stop retrying a changed identity, failed credential or untrusted host.
                os.waitpid(pid, 0)
                return "rejected"
        os.kill(pid, signal.SIGKILL)
        os.waitpid(pid, 0)
        return "retry"
    finally:
        os.close(fd)


def watch(args, secret):
    delay = {}
    next_check = {}
    targets = {host: Path(path) for host, path in args.target}
    while targets and alive(args.service_pid):
        for host, path in list(targets.items()):
            now = time.monotonic()
            if now < next_check.get(host, 0):
                continue
            try:
                if connected(host, args.port, path):
                    delay.pop(host, None)
                    next_check[host] = now + 5
                    continue
                result = reconnect(host, args.port, path, secret)
            except (OSError, subprocess.TimeoutExpired):
                result = "retry"
            if result == "rejected":
                path.with_name(path.name + ".reconnect-status").write_text("需要核对 SSH 实例账号、密码或主机指纹。\n")
                del targets[host]
            elif result == "retry":
                delay[host] = min(300, 2 * delay.get(host, 5))
                next_check[host] = now + delay[host]
        time.sleep(3)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--target", nargs=2, metavar=("HOST", "SOCKET"), action="append", required=True)
    ap.add_argument("--port", type=int, default=22)
    ap.add_argument("--service-pid", type=int, required=True)
    ap.add_argument("--detach", action="store_true")
    args = ap.parse_args()
    if not alive(args.service_pid):
        ap.error("dashboard PID is no longer running")
    for _, path in args.target:
        directory = Path(path).parent.stat()
        if directory.st_uid != os.getuid() or stat.S_IMODE(directory.st_mode) & 0o077:
            ap.error("each control socket needs a private directory owned by this user")
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    secret = getpass.getpass("SSH password (memory only): ").encode()
    if not secret:
        ap.error("empty password")
    if args.detach:
        pid = os.fork()
        if pid:
            print(f"Reconnect watcher PID {pid}", flush=True)
            return
        os.setsid()
        with open(os.devnull, "r+b", buffering=0) as null:
            for fd in (0, 1, 2):
                os.dup2(null.fileno(), fd)
    watch(args, secret)


if __name__ == "__main__":
    main()
