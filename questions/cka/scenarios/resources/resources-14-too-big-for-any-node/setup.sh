source /questions/_shared/exam.sh
fresh_ns resources-14
kubectl -n resources-14 create deployment render --image=nginx:1.27-alpine
kubectl -n resources-14 set resources deployment render --requests=cpu=400
