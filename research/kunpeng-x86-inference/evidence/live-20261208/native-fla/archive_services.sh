set -eu
cd /data/kp1207/native-fla01/services
tar cf - [1-4]-*/wave*/requests.jsonl [1-4]-*/wave*/service-metrics.json [1-4]-*/worker-libs
