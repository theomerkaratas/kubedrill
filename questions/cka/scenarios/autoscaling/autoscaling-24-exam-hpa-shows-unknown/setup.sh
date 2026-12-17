source /questions/_shared/exam.sh
fresh_ns ux-api
fresh_dir /course/autoscaling-24
source /questions/_shared/metrics.sh
ensure_metrics_server
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: quotes, namespace: ux-api}
spec:
  selector:
    matchLabels: {app: quotes}
  template:
    metadata:
      labels: {app: quotes}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
EOF
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: quotes, namespace: ux-api}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: quotes}
  maxReplicas: 5
  metrics:
    - {type: Resource, resource: {name: cpu, target: {type: Utilization, averageUtilization: 70}}}
EOF
KUBEDRILL_SETUP
