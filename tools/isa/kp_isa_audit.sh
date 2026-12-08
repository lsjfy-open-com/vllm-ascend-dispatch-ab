#!/usr/bin/env bash
# Kunpeng 920 / ARM ISA audit for vllm-ascend hosts.
#
# Read-only. Writes only under OUT (default /data/kp_isa_exp/audit/<timestamp>).
# It does not start/stop vLLM, does not touch BIOS/kernel, and does not need root.
#
# Usage:
#   bash kp_isa_audit.sh [OUT_DIR]
#
# Knobs:
#   PYTHON=python3       interpreter to inspect
#   FULL=1               also objdump libraries larger than MAX_MB (slow)
#   MAX_MB=600           size cap for a single library
#   MAX_LIBS=10          cap on scanned libraries
#   SCAN_TIMEOUT=900     seconds per library
#
# Output:
#   summary.txt          human-readable report
#   libs.csv             machine-readable instruction counts
#   verdict.txt          one-line conclusions and next steps
#   openssl-sha256.txt   raw openssl speed output
#   lib-candidates.txt   candidate paths before expansion
#   libs.txt             expanded candidate libraries
#   libs.scan.txt        libraries actually selected for scanning
set -u

OUT=${1:-/data/kp_isa_exp/audit/$(date +%Y%m%d_%H%M%S)}
PY=${PYTHON:-python3}
FULL=${FULL:-0}
MAX_MB=${MAX_MB:-600}
MAX_LIBS=${MAX_LIBS:-10}
SCAN_TIMEOUT=${SCAN_TIMEOUT:-900}

mkdir -p "$OUT" || { echo "cannot create $OUT" >&2; exit 1; }
CSV="$OUT/libs.csv"
SUM="$OUT/summary.txt"
VERDICT="$OUT/verdict.txt"
printf 'lib,path,size_mb,lse_insn,llsc_insn,crypto_insn,outline_calls,note\n' > "$CSV"
: > "$SUM"
: > "$VERDICT"

say() { echo "$@" | tee -a "$SUM"; }
sec() { echo "" | tee -a "$SUM"; echo "## $*" | tee -a "$SUM"; }
have() { command -v "$1" >/dev/null 2>&1; }

sec "0. run"
{
  echo "out=$OUT"
  echo "python=$PY"
  echo "full=$FULL max_mb=$MAX_MB max_libs=$MAX_LIBS scan_timeout=$SCAN_TIMEOUT"
  echo "pid=$$"
} | tee -a "$SUM"

sec "1. host"
{
  date -Is
  uname -a
  echo "nproc=$(nproc 2>/dev/null || getconf _NPROCESSORS_ONLN 2>/dev/null)"
  echo "page_size=$(getconf PAGE_SIZE 2>/dev/null)"
  echo "uptime=$(uptime 2>/dev/null)"
  echo "loadavg=$(cat /proc/loadavg 2>/dev/null)"
  free -m 2>/dev/null | head -3
  df -h /data /tmp . 2>/dev/null | head -6
} | tee -a "$SUM"

sec "2. cpu identity (sysfs; prefer MIDR over /proc/cpuinfo)"
for f in /sys/devices/system/cpu/cpu0/regs/identification/*; do
  [ -f "$f" ] && echo "$(basename "$f")=$(cat "$f")"
done | tee -a "$SUM"
if have lscpu; then
  lscpu 2>/dev/null | grep -E 'Architecture|Model name|CPU\(s\)|Thread|Core|Socket|NUMA|MHz|BogoMIPS' | tee -a "$SUM"
fi

sec "3. hwcap"
LD_SHOW_AUXV=1 /bin/true 2>/dev/null | grep -E 'AT_HWCAP|AT_PLATFORM' | tee -a "$SUM"

sec "4. cgroup quota / THP / numa"
{
  cat /sys/fs/cgroup/cpu.max 2>/dev/null | sed 's/^/cpu.max=/'
  cat /sys/fs/cgroup/cpu/cpu.cfs_quota_us 2>/dev/null | sed 's/^/cfs_quota_us=/'
  cat /sys/fs/cgroup/cpu.stat 2>/dev/null | sed 's/^/cpu.stat=/'
  cat /sys/kernel/mm/transparent_hugepage/enabled 2>/dev/null | sed 's/^/thp=/' \
    || cat /sys/kernel/mm/redhat_transparent_hugepage/enabled 2>/dev/null | sed 's/^/thp=/'
  cat /sys/kernel/mm/transparent_hugepage/defrag 2>/dev/null | sed 's/^/thp_defrag=/'
  echo "numa_balancing=$(cat /proc/sys/kernel/numa_balancing 2>/dev/null)"
  echo "swappiness=$(cat /proc/sys/vm/swappiness 2>/dev/null)"
  echo "perf=$(have perf && echo present || echo absent)"
} | tee -a "$SUM"

sec "5. python build config"
$PY - <<'PY' 2>/dev/null | tee -a "$SUM"
import sys, sysconfig, platform
print("version:", sys.version.replace("\n", " "))
print("executable:", sys.executable)
print("compiler:", platform.python_compiler())
for key in ("CONFIG_ARGS", "CFLAGS", "PY_CFLAGS", "LDFLAGS", "LDLIBRARY",
            "LIBDIR", "MULTIARCH", "CC", "OPT"):
    print(f"{key}: {sysconfig.get_config_var(key)}")
try:
    import _hashlib, ssl
    print("_hashlib:", _hashlib.__file__)
    print("_hashlib.openssl:", ssl.OPENSSL_VERSION)
except Exception as exc:
    print("_hashlib: unavailable:", exc)
print("hashlib.sha256:", __import__("hashlib").sha256)
PY

sec "5b. python executable atomics"
count_insns() {
  objdump -d --no-show-raw-insn "$1" 2>/dev/null | awk '
    /^[[:space:]]*[0-9a-f]+:/ {
      m = $2
      if (m ~ /^(ldadd|ldclr|ldeor|ldset|swp|cas)/) lse++
      else if (m ~ /^(ldxr|ldaxr|ldxp|ldaxp|stxr|stlxr|stxp|stlxp)/) llsc++
      else if (m ~ /^(sha1|sha256|sha512|aes|pmull|eor3|rax1|xar)/) crypto++
    }
    /__aarch64_(ldadd|ldclr|ldeor|ldset|swp|cas)/ { outline++ }
    END { printf "%d %d %d %d\n", lse, llsc, crypto, outline }'
}
PYBIN=$(readlink -f "$(command -v "$PY" 2>/dev/null)" 2>/dev/null || true)
echo "python_bin=$PYBIN" | tee -a "$SUM"
if [ -n "$PYBIN" ] && [ -f "$PYBIN" ] && have objdump; then
  counts=$(count_insns "$PYBIN")
  echo "python_atomics=${counts:-0 0 0 0}" | tee -a "$SUM"
else
  echo "python_atomics=unavailable" | tee -a "$SUM"
fi

sec "6. sha256 throughput through hashlib (3 rounds, MiB)"
$PY - <<'PY' 2>/dev/null | tee -a "$SUM"
import hashlib, statistics, time
data = b"\0" * (1 << 20)
rates = []
for _ in range(3):
    start = time.perf_counter()
    h = hashlib.sha256()
    for _ in range(64):
        h.update(data)
    rates.append(64 / (time.perf_counter() - start))
print(f"sha256_MiBps median={statistics.median(rates):.1f} min={min(rates):.1f} max={max(rates):.1f}")
PY

sec "7. openssl"
if have openssl; then
  openssl version -a 2>/dev/null | head -3 | tee -a "$SUM"
  openssl speed -seconds 2 -evp sha256 > "$OUT/openssl-sha256.txt" 2>&1
  if grep -qi 'sha256' "$OUT/openssl-sha256.txt"; then
    tail -2 "$OUT/openssl-sha256.txt" | tee -a "$SUM"
  else
    echo "openssl_speed=unsupported (see openssl-sha256.txt)" | tee -a "$SUM"
  fi
else
  echo "openssl=absent" | tee -a "$SUM"
fi

sec "8. glibc / hwcaps / libgcc outline atomics"
{
  ldd --version 2>/dev/null | head -1
  ls -d /usr/lib64/glibc-hwcaps/* 2>/dev/null
  libgcc=$(gcc -print-file-name=libgcc_s.so.1 2>/dev/null || true)
  echo "libgcc=$libgcc"
  if [ -n "$libgcc" ] && [ -f "$libgcc" ] && have objdump; then
    echo "libgcc_outline_ldadd=$(objdump -T "$libgcc" 2>/dev/null | grep -c '__aarch64_ldadd')"
  fi
} | tee -a "$SUM"

sec "9. toolchain"
{
  echo "gcc=$(gcc --version 2>/dev/null | head -1)"
  echo "g++=$(g++ --version 2>/dev/null | head -1)"
  echo "make=$(make --version 2>/dev/null | head -1)"
  echo "cmake=$(cmake --version 2>/dev/null | head -1)"
  echo "objdump=$(objdump --version 2>/dev/null | head -1)"
  echo "readelf=$(readelf --version 2>/dev/null | head -1)"
  echo "git=$(git --version 2>/dev/null)"
} | tee -a "$SUM"
if have gcc; then
  tmpc="$OUT/_mtune.c"
  echo 'int main(void){return 0;}' > "$tmpc"
  if gcc -mtune=tsv110 -c "$tmpc" -o "$OUT/_mtune.o" 2>"$OUT/_mtune.err"; then
    echo "mtune_tsv110=ok" | tee -a "$SUM"
  else
    echo "mtune_tsv110=failed" | tee -a "$SUM"
    head -2 "$OUT/_mtune.err" | tee -a "$SUM"
  fi
  if gcc -march=armv8.2-a+lse -c "$tmpc" -o "$OUT/_lse.o" 2>"$OUT/_lse.err"; then
    echo "march_v82a_lse=ok" | tee -a "$SUM"
    cat > "$OUT/_lse_run.c" <<'C'
#include <stdio.h>
int main(void) {
    int x = 0;
    __atomic_add_fetch(&x, 1, __ATOMIC_SEQ_CST);
    printf("%d\n", x);
    return x == 1 ? 0 : 1;
}
C
    if gcc -march=armv8.2-a+lse "$OUT/_lse_run.c" -o "$OUT/_lse_run" 2>>"$OUT/_lse.err" \
       && "$OUT/_lse_run" >/dev/null 2>&1; then
      echo "lse_runtime=ok" | tee -a "$SUM"
    else
      echo "lse_runtime=failed" | tee -a "$SUM"
    fi
  else
    echo "march_v82a_lse=failed" | tee -a "$SUM"
    head -2 "$OUT/_lse.err" | tee -a "$SUM"
  fi
  if gcc -mno-outline-atomics -c "$tmpc" -o "$OUT/_nooutline.o" 2>"$OUT/_nooutline.err"; then
    echo "mno_outline_atomics=ok" | tee -a "$SUM"
  else
    echo "mno_outline_atomics=failed" | tee -a "$SUM"
    head -2 "$OUT/_nooutline.err" | tee -a "$SUM"
  fi
  gcc -mcpu=tsv110 -Q --help=target 2>/dev/null | grep -E '^  -m(arch|cpu|tune)=' | tee -a "$SUM"
  rm -f "$tmpc" "$OUT/_mtune.o" "$OUT/_lse.o" "$OUT/_nooutline.o"
fi

sec "10. npu"
{
  if have npu-smi; then npu-smi info 2>/dev/null | head -40; else echo "npu-smi=absent"; fi
  ls -l /dev/davinci* 2>/dev/null | head
} | tee -a "$SUM"

sec "11. runtime processes / port"
{
  pgrep -af 'vllm|EngineCor' 2>/dev/null | head -20 || true
  if have ss; then ss -ltnp 2>/dev/null | grep -E ':8123|:8000' || true; fi
} | tee -a "$SUM"

sec "12. library scan"
{
  $PY - <<'PY' 2>/dev/null
import os
for mod in ("torch", "torch_npu", "vllm_ascend", "vllm"):
    try:
        m = __import__(mod)
        d = os.path.dirname(m.__file__)
        print(d)
        print(os.path.join(d, "lib"))
    except Exception:
        pass
PY
  echo "${ASCEND_HOME_PATH:-/usr/local/Ascend/ascend-toolkit/latest}/lib64"
  echo "${ASCEND_HOME_PATH:-/usr/local/Ascend/ascend-toolkit/latest}/runtime/lib64"
  echo "/usr/local/Ascend/driver/lib64"
  $PY - <<'PY' 2>/dev/null
import os, sysconfig
libdir = sysconfig.get_config_var("LIBDIR")
ldlib = sysconfig.get_config_var("LDLIBRARY")
if libdir and ldlib:
    print(os.path.join(libdir, ldlib))
PY
  ldconfig -p 2>/dev/null | awk '/=>/ {print $NF}' | grep -E \
    'libtorch_npu|libascendcl|libhccl|libascend_hal|libcrypto\.so|libc\.so\.6|libpython3|libgcc_s' || true
  gcc -print-file-name=libgcc_s.so.1 2>/dev/null
  gcc -print-file-name=libc.so.6 2>/dev/null
} | while read -r d; do [ -e "$d" ] && echo "$d"; done | sort -u > "$OUT/lib-candidates.txt"

: > "$OUT/libs.txt"
while read -r p; do
  if [ -d "$p" ]; then
    find "$p" -maxdepth 1 -name '*.so*' \( -type f -o -type l \) 2>/dev/null >> "$OUT/libs.txt"
  else
    echo "$p" >> "$OUT/libs.txt"
  fi
done < "$OUT/lib-candidates.txt"

while read -r p; do
  [ -e "$p" ] && readlink -f "$p"
done < "$OUT/libs.txt" | sort -u > "$OUT/libs.txt.tmp"
mv "$OUT/libs.txt.tmp" "$OUT/libs.txt"

# Prefer the libraries that matter for this question, then fill from the rest.
{
  grep -E 'libtorch_npu|libascendcl|libhccl|libascend_hal|libcrypto\.so|libgcc_s|libpython3' "$OUT/libs.txt" 2>/dev/null
  grep -vE 'libtorch_npu|libascendcl|libhccl|libascend_hal|libcrypto\.so|libgcc_s|libpython3' "$OUT/libs.txt" 2>/dev/null \
    | grep -E 'libtorch_cpu|libc\.so\.6'
} | awk '!seen[$0]++' | head -"$MAX_LIBS" > "$OUT/libs.scan.txt"

if [ ! -s "$OUT/libs.scan.txt" ]; then
  head -"$MAX_LIBS" "$OUT/libs.txt" > "$OUT/libs.scan.txt"
fi

scan_one() {
  lib=$1
  [ -f "$lib" ] || return 0
  local mb lse llsc crypto outline runner
  mb=$(( $(stat -Lc %s "$lib" 2>/dev/null || echo 0) / 1048576 ))
  if [ "$mb" -gt "$MAX_MB" ] && [ "$FULL" != "1" ]; then
    echo "skip,$lib,$mb,-,-,-,-,large(>${MAX_MB}MB); FULL=1 to scan" >> "$CSV"
    return 0
  fi
  if ! have objdump; then
    echo "skip,$lib,$mb,-,-,-,-,objdump=absent" >> "$CSV"
    return 0
  fi
  if have timeout; then runner=(timeout "$SCAN_TIMEOUT"); else runner=(); fi
  local counts
  counts=$("${runner[@]}" objdump -d --no-show-raw-insn "$lib" 2>/dev/null | awk '
    /^[[:space:]]*[0-9a-f]+:/ {
      m = $2
      if (m ~ /^(ldadd|ldclr|ldeor|ldset|swp|cas)/) lse++
      else if (m ~ /^(ldxr|ldaxr|ldxp|ldaxp|stxr|stlxr|stxp|stlxp)/) llsc++
      else if (m ~ /^(sha1|sha256|sha512|aes|pmull|eor3|rax1|xar)/) crypto++
    }
    /__aarch64_(ldadd|ldclr|ldeor|ldset|swp|cas)/ { outline++ }
    END { printf "%d %d %d %d\n", lse, llsc, crypto, outline }')
  if [ -z "$counts" ]; then counts="0 0 0 0"; fi
  read -r lse llsc crypto outline <<< "$counts"
  echo "ok,$lib,$mb,${lse:-0},${llsc:-0},${crypto:-0},${outline:-0}," >> "$CSV"
}

while read -r lib; do
  [ -n "$lib" ] && scan_one "$lib"
done < "$OUT/libs.scan.txt"

say ""
say "## libraries"
head -60 "$CSV" | column -s, -t 2>/dev/null | tee -a "$SUM" || cat "$CSV" | tee -a "$SUM"

sec "13. conclusions"
$PY - "$CSV" "$VERDICT" "$SUM" <<'PY' 2>/dev/null | tee -a "$SUM"
import csv, sys, re
csv_path, verdict_path, summary_path = sys.argv[1:4]
rows = [r for r in csv.DictReader(open(csv_path)) if r["lib"] == "ok"]

# Python facts are already in summary.txt; read them back without importing the
# server interpreter here.
summary = open(summary_path).read()
config_args = next((l for l in summary.splitlines() if l.startswith("CONFIG_ARGS:")), "")
sha_line = next((l for l in summary.splitlines() if l.startswith("sha256_MiBps")), "")
pgo = "--enable-optimizations" in config_args
shared = "--enable-shared" in config_args
try:
    sha_mib = float(re.search(r"median=([0-9.]+)", sha_line).group(1))
except Exception:
    sha_mib = None

lines = []
lines.append(f"python_pgo={'yes' if pgo else 'no'} ({config_args.strip()})")
lines.append(f"python_shared={'yes' if shared else 'no'}")
py_atomics = next((l.split("=", 1)[1] for l in summary.splitlines()
                   if l.startswith("python_atomics=") and l.split("=", 1)[1] != "unavailable"), "")
if py_atomics:
    try:
        plse, pllsc, _, poutline = (int(x) for x in py_atomics.split())
        if poutline:
            lines.append(f"python_outline_atomics=yes (outline={poutline}); consider -mno-outline-atomics or +lse variant")
        elif plse:
            lines.append(f"python_lse=yes (lse={plse})")
        elif pllsc:
            lines.append(f"python_llsc=yes (llsc={pllsc})")
        else:
            lines.append("python_atomics=none seen")
    except ValueError:
        lines.append(f"python_atomics={py_atomics}")
if sha_mib is not None:
    # Heuristic: single-core ARMv8 SHA256 hardware is typically >500 MiB/s;
    # a pure software path on this class of core is typically well under it.
    lines.append(f"sha256_hw={'likely' if sha_mib > 500 else 'unlikely'} (median {sha_mib:.1f} MiB/s)")

for r in rows:
    name = r["path"].rsplit("/", 1)[-1]
    lse = int(r["lse_insn"]); llsc = int(r["llsc_insn"])
    outline = int(r["outline_calls"]); crypto = int(r["crypto_insn"])
    if outline or lse:
        state = "LSE/outline present"
    elif llsc:
        state = "LL/SC only"
    else:
        state = "no atomic instructions seen"
    lines.append(f"{name}: {state}; lse={lse} llsc={llsc} outline={outline} crypto={crypto}")

for r in csv.DictReader(open(csv_path)):
    if r["lib"] == "skip":
        lines.append(f"skipped {r['path'].rsplit('/',1)[-1]}: {r['note']}")

text = "\n".join(lines) + "\n"
open(verdict_path, "w").write(text)
print(text, end="")
PY

say ""
say "wrote: $OUT"
