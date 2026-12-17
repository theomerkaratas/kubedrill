source /questions/_shared/exam.sh
fresh_ns tx-search
fresh_dir /course/troubleshoot-37
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: search, namespace: tx-search}
spec:
  selector:
    matchLabels: {app: search}
  template:
    metadata:
      labels: {app: search}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", readinessProbe: {httpGet: {path: /, port: 8181}, periodSeconds: 2}}
EOF
KUBEDRILL_SETUP
