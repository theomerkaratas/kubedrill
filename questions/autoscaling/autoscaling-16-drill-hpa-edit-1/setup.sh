source /questions/_shared/learn.sh
fresh_ns draug16
fresh_dir /course/draug16
kubectl -n draug16 create deployment shop --image=nginx:1.27-alpine
kubectl -n draug16 autoscale deployment shop --min=1 --max=3
