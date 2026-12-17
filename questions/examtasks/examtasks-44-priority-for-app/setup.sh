source /questions/_shared/exam.sh
fresh_ns examtasks-44
kubectl delete priorityclass examtasks-44-high --ignore-not-found
kubectl -n examtasks-44 create deployment payments --image=nginx:1.27-alpine
