source /questions/_shared/exam.sh
fresh_ns mx-top
fresh_dir /course/monitoring-33
source /questions/_shared/metrics.sh
ensure_metrics_server
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: api
  namespace: mx-top
  labels: {app: api}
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
  name: cache
  namespace: mx-top
  labels: {app: cache}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'x=$(head -c 40000000 /dev/zero | tr "\\0" a); sleep 1d']
EOF
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: cron
  namespace: mx-top
  labels: {app: cron}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, 'sleep 1d']
EOF
kubectl -n mx-top wait --for=condition=Ready pod --all --timeout=180s
KUBEDRILL_SETUP
