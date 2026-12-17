source /questions/_shared/learn.sh
fresh_ns drtrt30
fresh_dir /course/drtrt30
kubectl -n drtrt30 create deployment web --image=nginxx:1.27-alpine
