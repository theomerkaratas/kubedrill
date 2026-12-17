source /questions/_shared/learn.sh
fresh_ns draug13
fresh_dir /course/draug13
kubectl -n draug13 create deployment cart --image=nginx:1.27-alpine
