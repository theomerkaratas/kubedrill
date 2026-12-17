source /questions/_shared/exam.sh
fresh_ns workloads-37
kubectl -n workloads-37 create deployment api --image=nginx:1.27-alpine
