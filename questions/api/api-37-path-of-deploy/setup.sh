source /questions/_shared/exam.sh
fresh_ns api-37
fresh_dir /course/api/37
kubectl -n api-37 create deployment web --image=nginx:1.27-alpine
