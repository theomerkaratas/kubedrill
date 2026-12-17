source /questions/_shared/learn.sh
fresh_ns draug11
fresh_dir /course/draug11
kubectl -n draug11 create deployment web --image=nginx:1.27-alpine
