source /questions/_shared/exam.sh
fresh_ns autoscaling-36
kubectl -n autoscaling-36 create deployment jobs --image=nginx:1.27-alpine
kubectl -n autoscaling-36 autoscale deploy jobs --min=1 --max=9 --cpu-percent=50
