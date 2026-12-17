source /questions/_shared/exam.sh
fresh_ns autoscaling-39
kubectl -n autoscaling-39 create deployment queue --image=nginx:1.27-alpine
kubectl -n autoscaling-39 autoscale deploy queue --min=1 --max=6 --cpu-percent=50
