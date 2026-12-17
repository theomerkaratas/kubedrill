source /questions/_shared/exam.sh
fresh_ns services-43
kubectl -n services-43 create deployment status --image=nginx:1.27-alpine
