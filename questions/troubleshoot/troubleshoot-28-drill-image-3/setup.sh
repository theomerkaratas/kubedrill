source /questions/_shared/learn.sh
fresh_ns drtrt28
fresh_dir /course/drtrt28
kubectl -n drtrt28 create deployment web --image=nginx:1.72-alpine-x
