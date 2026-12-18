source /questions/_shared/exam.sh
fresh_ns ckad-logs
fresh_dir /course/ckad/logs
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: runner
  namespace: ckad-logs
spec:
  containers:
    - name: main
      image: busybox:1.36
      command: ["sh", "-c", "echo main-started; echo 'ERROR disk full'; sleep 3600"]
    - name: helper
      image: busybox:1.36
      command: ["sh", "-c", "echo helper-ready; sleep 3600"]
---
apiVersion: v1
kind: Pod
metadata:
  name: crasher
  namespace: ckad-logs
spec:
  containers:
    - name: crasher
      image: busybox:1.36
      command: ["sh", "-c", "echo 'fatal: config file missing'; sleep 5; exit 1"]
YAML
for i in $(seq 90); do
  n=$(kubectl -n ckad-logs get pod crasher -o jsonpath='{.status.containerStatuses[0].restartCount}' 2>/dev/null)
  [ "${n:-0}" -ge 1 ] && break
  sleep 2
done
