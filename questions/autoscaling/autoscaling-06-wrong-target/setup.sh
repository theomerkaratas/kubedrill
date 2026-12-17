source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns au06
fresh_dir /course/au06
kubectl -n au06 create deployment web --image=nginx:1.27-alpine
kubectl -n au06 set resources deploy web --requests=cpu=50m
kubectl apply -f - <<'EOF'
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata: {name: web, namespace: au06}
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: webb}
  minReplicas: 2
  maxReplicas: 8
  metrics:
    - type: Resource
      resource:
        name: cpu
        target: {type: Utilization, averageUtilization: 60}
EOF
