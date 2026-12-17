source /questions/_shared/learn.sh
fresh_ns cf03
fresh_dir /course/cf03
kubectl -n cf03 create configmap settings --from-literal=COLOR=blue --from-literal=MODE=dark
