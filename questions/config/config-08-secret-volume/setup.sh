source /questions/_shared/learn.sh
fresh_ns cf08
fresh_dir /course/cf08
kubectl -n cf08 create secret generic db --from-literal=password=s3cr3t
