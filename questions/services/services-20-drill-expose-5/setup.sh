source /questions/_shared/learn.sh
fresh_ns drses20
fresh_dir /course/drses20
kubectl -n drses20 create deployment auth --image=nginx:1.27-alpine
