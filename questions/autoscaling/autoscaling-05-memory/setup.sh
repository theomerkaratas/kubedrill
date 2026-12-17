source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns au05
fresh_dir /course/au05
kubectl -n au05 create deployment web --image=nginx:1.27-alpine
kubectl -n au05 set resources deploy web --requests=cpu=50m,memory=32Mi
