source /questions/_shared/exam.sh
fresh_ns tx-docs
fresh_dir /course/troubleshoot-42
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: docs, namespace: tx-docs}
spec:
  selector:
    matchLabels: {app: docs}
  template:
    metadata:
      labels: {app: docs}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
kubectl -n tx-docs create service clusterip docs --tcp=80:9090
KUBEDRILL_SETUP
