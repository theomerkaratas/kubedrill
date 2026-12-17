source /questions/_shared/learn.sh
fresh_ns draug12
fresh_dir /course/draug12
kubectl -n draug12 create deployment api --image=nginx:1.27-alpine
