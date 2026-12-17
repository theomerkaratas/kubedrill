source /questions/_shared/learn.sh
fresh_ns wl03
fresh_dir /course/wl03
kubectl -n wl03 create deployment web --image=nginx:1.27-alpine
kubectl -n wl03 rollout status deploy/web --timeout=180s
kubectl -n wl03 set image deploy/web nginx=nginx:1.99-does-not-exist
