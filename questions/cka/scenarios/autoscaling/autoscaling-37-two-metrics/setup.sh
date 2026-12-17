source /questions/_shared/exam.sh
fresh_ns autoscaling-37
kubectl -n autoscaling-37 create deployment mix --image=nginx:1.27-alpine
