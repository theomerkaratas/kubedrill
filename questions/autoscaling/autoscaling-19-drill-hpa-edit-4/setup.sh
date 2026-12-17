source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug19
fresh_dir /course/draug19
kubectl -n draug19 create deployment pay --image=nginx:1.27-alpine
kubectl -n draug19 set resources deploy pay --requests=cpu=50m
kubectl -n draug19 autoscale deployment pay --min=1 --max=3
