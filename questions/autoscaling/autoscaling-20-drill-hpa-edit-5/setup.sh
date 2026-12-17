source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug20
fresh_dir /course/draug20
kubectl -n draug20 create deployment docs --image=nginx:1.27-alpine
kubectl -n draug20 set resources deploy docs --requests=cpu=50m
kubectl -n draug20 autoscale deployment docs --min=1 --max=3
