source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug17
fresh_dir /course/draug17
kubectl -n draug17 create deployment mail --image=nginx:1.27-alpine
kubectl -n draug17 set resources deploy mail --requests=cpu=50m
kubectl -n draug17 autoscale deployment mail --min=1 --max=3
