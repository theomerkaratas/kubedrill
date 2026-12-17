source /questions/_shared/exam.sh
fresh_ns autoscaling-32
kubectl -n autoscaling-32 create deployment shop --image=nginx:1.27-alpine
kubectl -n autoscaling-32 autoscale deploy shop --min=3 --max=8 --cpu-percent=70
