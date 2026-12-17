source /questions/_shared/exam.sh
fresh_ns services-36
kubectl -n services-36 create deployment web --image=nginx:1.27-alpine
