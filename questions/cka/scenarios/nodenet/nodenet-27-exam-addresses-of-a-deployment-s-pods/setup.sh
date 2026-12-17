source /questions/_shared/exam.sh
fresh_ns yx-ips
fresh_dir /course/nodenet-27
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: relay, namespace: yx-ips}
spec:
  replicas: 2
  selector:
    matchLabels: {app: relay}
  template:
    metadata:
      labels: {app: relay}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
kubectl -n yx-ips rollout status deploy relay --timeout=180s
KUBEDRILL_SETUP
