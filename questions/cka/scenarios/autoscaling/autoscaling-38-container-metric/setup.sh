source /questions/_shared/exam.sh
fresh_ns autoscaling-38
kubectl -n autoscaling-38 create deployment front --image=nginx:1.27-alpine
