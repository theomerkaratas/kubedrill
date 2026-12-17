source /questions/_shared/exam.sh
fresh_ns ux-mail
fresh_dir /course/autoscaling-29
source /questions/_shared/metrics.sh
ensure_metrics_server
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: mailer, namespace: ux-mail}
spec:
  selector:
    matchLabels: {app: mailer}
  template:
    metadata:
      labels: {app: mailer}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine", resources: {requests: {cpu: 50m, memory: 32Mi}}}
EOF
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: mailer, namespace: ux-mail}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: mailler}
  maxReplicas: 5
  metrics:
    - {type: Resource, resource: {name: cpu, target: {type: Utilization, averageUtilization: 70}}}
EOF
KUBEDRILL_SETUP
