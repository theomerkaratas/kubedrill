source /questions/_shared/exam.sh
fresh_ns mx-fleet
fresh_dir /course/monitoring-32
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: beacon, namespace: mx-fleet}
spec:
  replicas: 3
  selector:
    matchLabels: {app: beacon}
  template:
    metadata:
      labels: {app: beacon}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: app, image: "busybox:1.36", command: [sh, -c, "echo ping; sleep 1d"]}
EOF
kubectl -n mx-fleet rollout status deploy beacon --timeout=180s
KUBEDRILL_SETUP
