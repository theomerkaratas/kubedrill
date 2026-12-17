source /questions/_shared/exam.sh
fresh_ns autoscaling-33
kubectl -n autoscaling-33 create deployment api --image=nginx:1.27-alpine
