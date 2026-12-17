source /questions/_shared/learn.sh
fresh_ns sc06
fresh_dir /course/sc06
kubectl -n sc06 create deployment web --image=nginx:1.27-alpine
kubectl -n sc06 rollout status deploy/web --timeout=180s
