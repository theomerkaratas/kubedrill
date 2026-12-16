source /questions/_shared/learn.sh
fresh_ns wl02
fresh_dir /course/wl02
kubectl -n wl02 create deployment web --image=nginx:1.27-alpine
kubectl -n wl02 rollout status deploy/web --timeout=180s
