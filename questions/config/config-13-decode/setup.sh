source /questions/_shared/learn.sh
fresh_ns cf13
fresh_dir /course/cf13
kubectl -n cf13 create secret generic vault --from-literal=pin=8412
