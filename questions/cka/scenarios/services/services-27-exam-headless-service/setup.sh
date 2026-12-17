source /questions/_shared/exam.sh
fresh_ns dx-peers
fresh_dir /course/services-27
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: peer, namespace: dx-peers}
spec:
  selector:
    matchLabels: {app: peer}
  template:
    metadata:
      labels: {app: peer}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
KUBEDRILL_SETUP
