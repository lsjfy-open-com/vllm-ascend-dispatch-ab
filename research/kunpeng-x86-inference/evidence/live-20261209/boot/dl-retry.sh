#!/bin/bash
# Retry wrapper around modelscope download: resume until every file is complete.
# Usage: bash dl-retry.sh LOCAL_DIR MODEL_ID [MAX_ATTEMPTS]
set -u
DEST=$1
MODEL_ID=$2
MAX=${3:-40}
mkdir -p "$DEST"
for i in $(seq 1 "$MAX"); do
    modelscope download --model "$MODEL_ID" --local_dir "$DEST" --max-workers 8 && status=ok || status=fail
    incomplete=$(find "$DEST" -name "*.incomplete" -o -name "*.tmp" 2>/dev/null | wc -l)
    echo "$(date +%H:%M:%S) attempt $i $status incomplete=$incomplete"
    if [[ $status == ok && $incomplete == 0 ]]; then
        echo "$(date +%H:%M:%S) ALL_COMPLETE"
        exit 0
    fi
    sleep 20
done
echo "$(date +%H:%M:%S) GAVE_UP"
exit 1
