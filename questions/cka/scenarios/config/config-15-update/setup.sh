source /questions/_shared/learn.sh
fresh_ns cf15
fresh_dir /course/cf15
kubectl -n cf15 create configmap flags --from-literal=dark_mode=false --from-literal=beta=false
