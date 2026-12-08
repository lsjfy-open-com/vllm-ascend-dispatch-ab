import time, sys
pc = time.perf_counter_ns
tt = time.thread_time_ns
def bench(f, n=20000, reps=5):
    best = float("inf")
    for _ in range(reps):
        t0 = pc()
        for _ in range(n):
            f()
        best = min(best, (pc() - t0) / n)
    return best
buf = []
def mark():
    a = pc(); c = tt(); buf.append((a, "n", pc() - a, tt() - c, 0))
print("perf_counter_ns_us", round(bench(pc) / 1000, 3))
print("thread_time_ns_us", round(bench(tt) / 1000, 3))
print("one_mark_us", round(bench(mark) / 1000, 3))
print("empty_loop_us", round(bench(lambda: None) / 1000, 3))
