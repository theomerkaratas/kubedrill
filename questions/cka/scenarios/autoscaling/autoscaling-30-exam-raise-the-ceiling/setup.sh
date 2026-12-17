source /questions/_shared/exam.sh
fresh_ns ux-bf
fresh_dir /course/autoscaling-30
source /questions/_shared/metrics.sh
ensure_metrics_server
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: basket, namespace: ux-bf}
spec:
  selector:
    matchLabels: {app: basket}
  template:
    metadata:
      labels: {app: basket}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", resources: {requests: {cpu: 50m, memory: 32Mi}}}
EOF
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: basket, namespace: ux-bf}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: basket}
  maxReplicas: 6
  metrics:
    - {type: Resource, resource: {name: cpu, target: {type: Utilization, averageUtilization: 70}}}
EOF
KUBEDRILL_SETUP
