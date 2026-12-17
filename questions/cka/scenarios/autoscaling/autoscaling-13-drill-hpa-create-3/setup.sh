source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug13
fresh_dir /course/draug13
kubectl -n draug13 create deployment cart --image=nginx:1.27-alpine
kubectl -n draug13 set resources deploy cart --requests=cpu=50m
