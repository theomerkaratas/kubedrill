source /questions/_shared/learn.sh
fresh_ns wl08
fresh_dir /course/wl08
kubectl -n wl08 create deployment web --image=nginx:1.27-alpine
kubectl -n wl08 rollout status deploy/web --timeout=180s
