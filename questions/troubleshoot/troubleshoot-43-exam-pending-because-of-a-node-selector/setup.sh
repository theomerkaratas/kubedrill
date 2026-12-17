source /questions/_shared/exam.sh
fresh_ns tx-ml
fresh_dir /course/troubleshoot-43
node_sh <<'KUBEDRILL_SETUP'
kubectl label node cka-worker kubedrill.io/accelerator- 2>/dev/null || true
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: trainer, namespace: tx-ml}
spec:
  selector:
    matchLabels: {app: trainer}
  template:
    metadata:
      labels: {app: trainer}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
      nodeSelector: {kubedrill.io/accelerator: a100}
EOF
KUBEDRILL_SETUP
