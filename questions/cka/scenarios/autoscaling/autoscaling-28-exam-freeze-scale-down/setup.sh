source /questions/_shared/exam.sh
fresh_ns ux-promo
fresh_dir /course/autoscaling-28
source /questions/_shared/metrics.sh
ensure_metrics_server
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: landing, namespace: ux-promo}
spec:
  selector:
    matchLabels: {app: landing}
  template:
    metadata:
      labels: {app: landing}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", resources: {requests: {cpu: 50m, memory: 32Mi}}}
EOF
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: landing, namespace: ux-promo}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: landing}
  maxReplicas: 8
  metrics:
    - {type: Resource, resource: {name: cpu, target: {type: Utilization, averageUtilization: 70}}}
EOF
KUBEDRILL_SETUP
