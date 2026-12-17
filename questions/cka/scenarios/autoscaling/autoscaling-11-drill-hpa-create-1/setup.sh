source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug11
fresh_dir /course/draug11
kubectl -n draug11 create deployment web --image=nginx:1.27-alpine
kubectl -n draug11 set resources deploy web --requests=cpu=50m
