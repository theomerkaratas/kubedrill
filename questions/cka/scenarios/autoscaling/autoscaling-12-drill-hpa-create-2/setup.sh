source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug12
fresh_dir /course/draug12
kubectl -n draug12 create deployment api --image=nginx:1.27-alpine
kubectl -n draug12 set resources deploy api --requests=cpu=50m
