source /questions/_shared/learn.sh
fresh_ns draug20
fresh_dir /course/draug20
kubectl -n draug20 create deployment docs --image=nginx:1.27-alpine
kubectl -n draug20 autoscale deployment docs --min=1 --max=3
