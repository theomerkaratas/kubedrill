source /questions/_shared/learn.sh
fresh_ns drses19
fresh_dir /course/drses19
kubectl -n drses19 create deployment search --image=nginx:1.27-alpine
