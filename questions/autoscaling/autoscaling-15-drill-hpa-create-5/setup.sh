source /questions/_shared/learn.sh
fresh_ns draug15
fresh_dir /course/draug15
kubectl -n draug15 create deployment auth --image=nginx:1.27-alpine
