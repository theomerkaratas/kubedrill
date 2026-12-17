source /questions/_shared/learn.sh
fresh_ns drtrt29
fresh_dir /course/drtrt29
kubectl -n drtrt29 create deployment web --image=nginx:alpine-1.27
