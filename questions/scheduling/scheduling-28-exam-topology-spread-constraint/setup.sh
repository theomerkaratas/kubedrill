source /questions/_shared/exam.sh
fresh_ns sx-web
fresh_dir /course/scheduling-28
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: edge, namespace: sx-web}
spec:
  selector:
    matchLabels: {app: edge}
  template:
    metadata:
      labels: {app: edge}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
KUBEDRILL_SETUP
