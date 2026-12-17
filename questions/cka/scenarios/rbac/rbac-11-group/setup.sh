source /questions/_shared/learn.sh
fresh_ns rb11
fresh_dir /course/rb11
kubectl -n rb11 create role viewer --verb=get,list --resource=pods
