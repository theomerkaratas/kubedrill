source /questions/_shared/exam.sh
fresh_ns sx-gpu
fresh_dir /course/scheduling-26
node_sh <<'KUBEDRILL_SETUP'
kubectl taint node cka-worker kubedrill.io/dedicated=render:NoSchedule --overwrite
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: render, namespace: sx-gpu}
spec:
  selector:
    matchLabels: {app: render}
  template:
    metadata:
      labels: {app: render}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
KUBEDRILL_SETUP
