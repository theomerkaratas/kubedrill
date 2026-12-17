source /questions/_shared/exam.sh
fresh_ns tx-report
fresh_dir /course/troubleshoot-38
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: report, namespace: tx-report}
spec:
  selector:
    matchLabels: {app: report}
  template:
    metadata:
      labels: {app: report}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: app, image: "busybox:1.36", command: [sh, -c, "dd if=/dev/zero of=/dev/null bs=60M count=1 && touch /tmp/ok; sleep 1d"], readinessProbe: {exec: {command: [test, -f, /tmp/ok]}, periodSeconds: 2}, resources: {requests: {memory: 16Mi}, limits: {memory: 24Mi}}}
EOF
KUBEDRILL_SETUP
