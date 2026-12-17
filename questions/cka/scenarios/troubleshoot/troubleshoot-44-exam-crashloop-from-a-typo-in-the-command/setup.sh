source /questions/_shared/exam.sh
fresh_ns tx-cron
fresh_dir /course/troubleshoot-44
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: ticker, namespace: tx-cron}
spec:
  selector:
    matchLabels: {app: ticker}
  template:
    metadata:
      labels: {app: ticker}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: app, image: "busybox:1.36", command: [slep, 1d]}
EOF
KUBEDRILL_SETUP
