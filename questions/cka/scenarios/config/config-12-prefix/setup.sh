source /questions/_shared/learn.sh
fresh_ns cf12
fresh_dir /course/cf12
kubectl -n cf12 create configmap database --from-literal=HOST=db.internal --from-literal=PORT=5432
