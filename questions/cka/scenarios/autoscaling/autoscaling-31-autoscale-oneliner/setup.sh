source /questions/_shared/exam.sh
fresh_ns autoscaling-31
kubectl -n autoscaling-31 create deployment web --image=nginx:1.27-alpine
kubectl -n autoscaling-31 set resources deploy web --requests=cpu=20m
