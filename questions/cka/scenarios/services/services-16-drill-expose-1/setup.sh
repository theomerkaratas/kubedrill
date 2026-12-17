source /questions/_shared/learn.sh
fresh_ns drses16
fresh_dir /course/drses16
kubectl -n drses16 create deployment web --image=nginx:1.27-alpine
