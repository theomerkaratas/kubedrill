source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug18
fresh_dir /course/draug18
kubectl -n draug18 create deployment feed --image=nginx:1.27-alpine
kubectl -n draug18 set resources deploy feed --requests=cpu=50m
kubectl -n draug18 autoscale deployment feed --min=1 --max=3
