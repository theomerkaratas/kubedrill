source /questions/_shared/exam.sh
fresh_ns sx-batch
fresh_dir /course/scheduling-32
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: nightly, namespace: sx-batch}
spec:
  selector:
    matchLabels: {app: nightly}
  template:
    metadata:
      labels: {app: nightly}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
KUBEDRILL_SETUP
