source /questions/_shared/learn.sh
fresh_ns wl04
fresh_dir /course/wl04
kubectl -n wl04 create deployment web --image=nginx:1.27-alpine
kubectl -n wl04 rollout status deploy/web --timeout=180s
