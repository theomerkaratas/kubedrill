source /questions/_shared/exam.sh
fresh_ns tx-erp
fresh_dir /course/troubleshoot-41
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: erp, namespace: tx-erp}
spec:
  selector:
    matchLabels: {app: erp}
  template:
    metadata:
      labels: {app: erp}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: erp, image: "busybox:1.36", command: [sh, -c, "sleep 40; touch /tmp/up; sleep 1d"], readinessProbe: {exec: {command: [test, -f, /tmp/up]}, periodSeconds: 3}, livenessProbe: {exec: {command: [test, -f, /tmp/up]}, periodSeconds: 3, failureThreshold: 3}}
EOF
KUBEDRILL_SETUP
