source /questions/_shared/exam.sh
fresh_ns mx-flaky
fresh_dir /course/monitoring-29
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: resize
  namespace: mx-flaky
  labels: {app: resize}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'sleep 1d']
EOF
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: thumbs
  namespace: mx-flaky
  labels: {app: thumbs}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'exit 1']
EOF
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: upload
  namespace: mx-flaky
  labels: {app: upload}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'sleep 1d']
EOF
for i in $(seq 40); do [ "$(kubectl -n mx-flaky get pod thumbs -o jsonpath='{.status.containerStatuses[0].restartCount}' 2>/dev/null)" -ge 1 ] 2>/dev/null && break; sleep 3; done
KUBEDRILL_SETUP
