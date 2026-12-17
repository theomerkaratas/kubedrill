source /questions/_shared/learn.sh
fresh_ns cf10
fresh_dir /course/cf10
kubectl -n cf10 create configmap settings --from-literal=COLOR=blue --from-literal=MODE=dark
