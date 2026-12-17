source /questions/_shared/exam.sh
fresh_ns autoscaling-40
kubectl -n autoscaling-40 create deployment app --image=nginx:1.27-alpine
kubectl -n autoscaling-40 autoscale deploy app --name=app-old --min=1 --max=4 --cpu-percent=90
kubectl -n autoscaling-40 autoscale deploy app --name=app-new --min=2 --max=12 --cpu-percent=60
