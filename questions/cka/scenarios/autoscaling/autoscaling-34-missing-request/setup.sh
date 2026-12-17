source /questions/_shared/exam.sh
fresh_ns autoscaling-34
kubectl -n autoscaling-34 create deployment calc --image=nginx:1.27-alpine
kubectl -n autoscaling-34 autoscale deploy calc --min=1 --max=4 --cpu-percent=50
