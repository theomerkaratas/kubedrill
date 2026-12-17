source /questions/_shared/exam.sh
fresh_ns scheduling-41
kubectl -n scheduling-41 create deployment api --image=nginx:1.27-alpine --replicas=3
