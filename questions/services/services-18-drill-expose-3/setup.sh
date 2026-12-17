source /questions/_shared/learn.sh
fresh_ns drses18
fresh_dir /course/drses18
kubectl -n drses18 create deployment cart --image=nginx:1.27-alpine
