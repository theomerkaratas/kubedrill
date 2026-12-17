source /questions/_shared/learn.sh
fresh_ns cf04
fresh_dir /course/cf04
kubectl -n cf04 create configmap settings --from-literal=COLOR=blue --from-literal=MODE=dark
