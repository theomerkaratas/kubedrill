source /questions/_shared/learn.sh
fresh_ns drses17
fresh_dir /course/drses17
kubectl -n drses17 create deployment api --image=nginx:1.27-alpine
