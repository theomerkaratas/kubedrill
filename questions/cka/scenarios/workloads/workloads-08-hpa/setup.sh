source /questions/_shared/learn.sh
source /questions/_shared/metrics.sh
ensure_metrics_server
fresh_ns wl08
fresh_dir /course/wl08
kubectl -n wl08 create deployment web --image=nginx:1.27-alpine
kubectl -n wl08 rollout status deploy/web --timeout=180s
