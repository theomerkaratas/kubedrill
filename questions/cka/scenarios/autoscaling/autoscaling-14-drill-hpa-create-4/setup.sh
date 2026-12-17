source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug14
fresh_dir /course/draug14
kubectl -n draug14 create deployment search --image=nginx:1.27-alpine
kubectl -n draug14 set resources deploy search --requests=cpu=50m
