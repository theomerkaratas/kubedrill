source /questions/_shared/exam.sh
fresh_ns api-44
kubectl -n api-44 create deployment api --image=nginx:1.27-alpine
