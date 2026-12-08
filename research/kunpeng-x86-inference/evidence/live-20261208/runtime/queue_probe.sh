set -eu
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 ASCEND_LAUNCH_BLOCKING=0
py=/data/kp1207/isa1208/py-pgo
export LD_LIBRARY_PATH="$py/lib:${LD_LIBRARY_PATH:-}"
for trial in 1-1 1-0 2-0 2-1 3-1 3-0; do
  export TASK_QUEUE_ENABLE=${trial#*-}
  /data/kp1207/lock_cpu_budget "$1" 8 "$py/bin/python3.12" queue_probe.py > "$trial.out" 2>"$trial.log"
done
