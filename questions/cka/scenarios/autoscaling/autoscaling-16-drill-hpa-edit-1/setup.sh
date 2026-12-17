source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns draug16
fresh_dir /course/draug16
kubectl -n draug16 create deployment shop --image=nginx:1.27-alpine
kubectl -n draug16 set resources deploy shop --requests=cpu=50m
kubectl -n draug16 autoscale deployment shop --min=1 --max=3
