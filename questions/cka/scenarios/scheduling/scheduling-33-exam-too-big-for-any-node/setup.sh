source /questions/_shared/exam.sh
fresh_ns sx-ai
fresh_dir /course/scheduling-33
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: embed, namespace: sx-ai}
spec:
  selector:
    matchLabels: {app: embed}
  template:
    metadata:
      labels: {app: embed}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", resources: {requests: {cpu: "200"}}}
EOF
KUBEDRILL_SETUP
