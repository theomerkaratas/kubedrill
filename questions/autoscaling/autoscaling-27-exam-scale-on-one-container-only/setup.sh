source /questions/_shared/exam.sh
fresh_ns ux-mesh
fresh_dir /course/autoscaling-27
source /questions/_shared/metrics.sh
ensure_metrics_server
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: catalog, namespace: ux-mesh}
spec:
  selector:
    matchLabels: {app: catalog}
  template:
    metadata:
      labels: {app: catalog}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", resources: {requests: {cpu: 50m, memory: 32Mi}}}
EOF
KUBEDRILL_SETUP
