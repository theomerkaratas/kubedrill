source /questions/_shared/learn.sh
fresh_ns sc05
fresh_dir /course/sc05
kubectl delete priorityclass kubedrill-critical --ignore-not-found
kubectl -n sc05 create deployment web --image=nginx:1.27-alpine
kubectl -n sc05 rollout status deploy/web --timeout=180s
