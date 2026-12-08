#!/bin/bash
# What makes a single NPU op call expensive on the host: task-queue / eventfd use, eventfd_write cost.
# Usage (login shell): bash probe_env.sh FIRST_CPU
cpu=$1
echo "-- env"; env | grep -iE "TASK_QUEUE|ACL_ENABLE|TORCH_NPU|ASCEND_GLOBAL|ASCEND_RT|PLOG|SLOG" | cut -c1-120
lib=$(find /usr/local/python3.12.16 /usr/local/Ascend -name "libtorch_npu.so" 2>/dev/null | head -1)
echo "-- lib $lib"
strings "$lib" | grep -E "TASK_QUEUE|TASK_QUEUE_ENABLE|eventfd" | sort -u | head -10
echo "-- eventfd_write cost (microseconds per call, no waiter)"
taskset -c "$cpu" /data/kp1207/isa1208/py-pgo/bin/python3.12 - <<'PY'
import os, time
fd = os.eventfd(0)
buf = b"\x01\x00\x00\x00\x00\x00\x00\x00"
for _ in range(20000):
    os.write(fd, buf)
t0 = time.perf_counter_ns()
for _ in range(50000):
    os.write(fd, buf)
print("eventfd_write_us %.2f" % ((time.perf_counter_ns() - t0) / 50000 / 1e3))
os.close(fd)
t0 = time.perf_counter_ns()
for _ in range(50000):
    os.getpid()
print("getpid_syscall_us %.2f" % ((time.perf_counter_ns() - t0) / 50000 / 1e3))
PY
echo "-- py-spy attach test"
/data/kp1207/isa1208/py-pgo/bin/python3.12 -c "import time; time.sleep(30)" &
sleep 1
/data/kp1207/isa1208/py-pgo/bin/py-spy dump --pid $! 2>&1 | tail -3 | cut -c1-160
kill $! 2>/dev/null
