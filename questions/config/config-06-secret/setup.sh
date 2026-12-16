source /questions/_shared/learn.sh
fresh_ns cf06
fresh_dir /course/cf06
kubectl -n cf06 create secret generic legacy --from-literal=token=blue-giraffe-42
