source /questions/_shared/learn.sh
fresh_ns draug17
fresh_dir /course/draug17
kubectl -n draug17 create deployment mail --image=nginx:1.27-alpine
kubectl -n draug17 autoscale deployment mail --min=1 --max=3
