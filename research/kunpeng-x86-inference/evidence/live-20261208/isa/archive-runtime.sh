#!/bin/bash
# Preserve the tested installation, including .pth fallback and build metadata.
set -eu
cd /data/kp1207/isa1208
test -s end-extended-npu.txt
tar -I 'gzip -1' -cf arm-interpreters.tar.gz py-base py-pgo py-tuned
sha256sum arm-interpreters.tar.gz > arm-interpreters.sha256
