source /questions/_shared/learn.sh
fresh_ns draug19
fresh_dir /course/draug19
kubectl -n draug19 create deployment pay --image=nginx:1.27-alpine
kubectl -n draug19 autoscale deployment pay --min=1 --max=3
