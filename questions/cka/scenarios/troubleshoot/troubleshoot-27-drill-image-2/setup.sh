source /questions/_shared/learn.sh
fresh_ns drtrt27
fresh_dir /course/drtrt27
kubectl -n drtrt27 create deployment web --image=ngnix:1.27-alpine
