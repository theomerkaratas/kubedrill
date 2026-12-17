source /questions/_shared/exam.sh
fresh_ns examtasks-40
kubectl -n examtasks-40 create deployment api --image=nginx:1.27-alpine
