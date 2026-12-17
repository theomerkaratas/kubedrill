source /questions/_shared/exam.sh
fresh_ns wx-agents
fresh_dir /course/workloads-33
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: DaemonSet
metadata: {name: collector, namespace: wx-agents}
spec:
  selector:
    matchLabels: {app: collector}
  template:
    metadata:
      labels: {app: collector}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: main, image: "busybox:1.36", command: [sleep, 1d]}
EOF
kubectl -n wx-agents rollout status ds collector --timeout=180s
KUBEDRILL_SETUP
