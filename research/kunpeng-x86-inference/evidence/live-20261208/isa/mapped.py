"""Audit the loaded ELFs after imports. Count direct outline call sites, not symbol mentions."""
import ctypes
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import torch_npu
import _hashlib

c=ctypes.CDLL(None)
c.getauxval.argtypes=[ctypes.c_ulong]
c.getauxval.restype=ctypes.c_ulong
hw=c.getauxval(16)
names=("libpython3.12.so","libtorch_npu.so","libascendcl.so","libhccl.so","libascend_hal.so","libcrypto.so")
paths=sorted({Path(line.split()[-1]).resolve() for line in Path("/proc/self/maps").read_text().splitlines()
              if "/" in line and any(n in line.split()[-1].split("/")[-1] for n in names)})
awk=r'''/^[[:space:]]*[[:xdigit:]]+:/ {
    m=$2
    if (m ~ /^(cas|swp|ld(add|clr|eor|set|smax|smin|umax|umin)|st(add|clr|eor|set|smax|smin|umax|umin))/) lse++
    if (m ~ /^(ld(a)?x(r|p)|st(l)?x(r|p))/) llsc++
    if (m ~ /^(b|bl)$/ && $0 ~ /<__aarch64_(ldadd|ldclr|ldeor|ldset|swp|cas)[^+>]*>/) call++
    if (m ~ /^sha256/) sha++
} END {print lse+0,llsc+0,call+0,sha+0}'''
out={"hwcap":hex(hw),"atomics":bool(hw&(1<<8)),"sha2":bool(hw&(1<<6)),"libs":[]}
for p in paths:
    with subprocess.Popen(["objdump","-d","--no-show-raw-insn",p],stdout=subprocess.PIPE) as proc:
        stats=subprocess.check_output(["awk",awk],stdin=proc.stdout,text=True)
        proc.stdout.close()
        if proc.wait()!=0: raise RuntimeError(str(p))
    out["libs"].append(dict(path=str(p),**dict(zip(("lse","llsc","outline_branches","sha256"),map(int,stats.split())))))
Path("mapped.json").write_text(json.dumps(out,indent=2))
