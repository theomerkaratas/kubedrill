source /questions/_shared/exam.sh
fresh_ns workloads-36
kubectl -n workloads-36 create deployment web --image=nginx:1.27-alpine --replicas=2
