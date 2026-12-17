source /questions/_shared/learn.sh
fresh_ns cf05
fresh_dir /course/cf05
kubectl -n cf05 create configmap settings --from-literal=COLOR=blue --from-literal=MODE=dark
