source /questions/_shared/exam.sh
fresh_ns troubleshoot-47
kubectl -n troubleshoot-47 create deployment api --image=nginx:1.27-alpine --replicas=0
kubectl -n troubleshoot-47 expose deployment api --port=80
