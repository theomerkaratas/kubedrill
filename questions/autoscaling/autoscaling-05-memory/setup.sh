source /questions/_shared/learn.sh
fresh_ns au05
fresh_dir /course/au05
kubectl -n au05 create deployment web --image=nginx:1.27-alpine
kubectl -n au05 set resources deploy web --requests=cpu=50m
