source /questions/_shared/learn.sh
fresh_ns draug18
fresh_dir /course/draug18
kubectl -n draug18 create deployment feed --image=nginx:1.27-alpine
kubectl -n draug18 autoscale deployment feed --min=1 --max=3
