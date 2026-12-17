source /questions/_shared/learn.sh
fresh_ns draug14
fresh_dir /course/draug14
kubectl -n draug14 create deployment search --image=nginx:1.27-alpine
