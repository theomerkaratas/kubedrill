source /questions/_shared/learn.sh
fresh_ns cf07
fresh_dir /course/cf07
kubectl -n cf07 create secret generic db --from-literal=password=s3cr3t
