"""Summarise cProfile output written by card_host_or_device.py (HOSTCARD_CPROFILE).

Usage: python analyze_cprofile_prefill.py <extend-N.prof> [<extend-N.prof> ...]
Prints, per profile: total time, then the functions with the largest own time ("tottime": time in the function itself,
including native code it called that is not Python), then the largest cumulative times. Use it to see which Python code
the host was in; remember that cProfile makes Python-heavy code slower than it really is.
"""
import pstats
import sys

for path in sys.argv[1:]:
    st = pstats.Stats(path)
    total = st.total_tt
    print(f"\n===== {path}: total {total * 1000:.0f} ms, {st.total_calls} calls")
    rows = sorted(st.stats.items(), key=lambda kv: -kv[1][2])[:28]
    print("-- largest own time (file:line function  own_ms  own_%  calls  us/call)")
    for (fn, line, name), (cc, nc, tt, ct, callers) in rows:
        short = f"{fn.split('/python/')[-1].split('/site-packages/')[-1]}:{line}"
        print(f"{tt * 1000:8.1f}  {tt / total * 100:5.1f}%  {nc:6d}  {tt / nc * 1e6:7.1f}  {short} {name}")
    rows = sorted(st.stats.items(), key=lambda kv: -kv[1][3])[:22]
    print("-- largest cumulative time (own+children) (file:line function  cum_ms  cum_%  calls)")
    for (fn, line, name), (cc, nc, tt, ct, callers) in rows:
        short = f"{fn.split('/python/')[-1].split('/site-packages/')[-1]}:{line}"
        print(f"{ct * 1000:8.1f}  {ct / total * 100:5.1f}%  {nc:6d}  {short} {name}")
