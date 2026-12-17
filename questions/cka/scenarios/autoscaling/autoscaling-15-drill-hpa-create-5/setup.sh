source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug15
fresh_dir /course/draug15
kubectl -n draug15 create deployment auth --image=nginx:1.27-alpine
kubectl -n draug15 set resources deploy auth --requests=cpu=50m
