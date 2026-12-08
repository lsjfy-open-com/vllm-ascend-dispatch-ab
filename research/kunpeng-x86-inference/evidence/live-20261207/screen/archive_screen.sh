#!/bin/bash
set -eu
cd /data/kp1207
npu-smi info > screen/final-npu.txt
grep -q 'No running processes' screen/final-npu.txt
# Compile caches can be rebuilt. Retain measurement data, patches and launchers.
extras=()
for f in make_binding.py run_bind_fix.sh bind_trial.py run_bind.sh binding.sh run_frozen-resume.sh run_joint-resume.sh; do
    if [ -f "$f" ]; then extras+=("$f"); fi
done
tar czf screen-closure.tar.gz --exclude=cache screen core_pairs.py core_sweep.py run_cores.sh make_positions.py position_waves.py run_positions.sh step_record.py step_prompt.py fixed_cohorts.py frozen_cohorts.py run_cohorts.sh run_frozen.sh make_packed.py check_packed.py run_packed.sh run_scale.sh fair_trial.py fair_entry.sh run_fair.sh fair-server.sh lock_cpu_budget.c joint_waves.py tune_joint.py run_joint.sh hardware.txt model-check.log packages.json "${extras[@]}"
sha256sum screen-closure.tar.gz > screen-closure.sha256
