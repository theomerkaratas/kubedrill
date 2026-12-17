source /questions/_shared/learn.sh
fresh_ns rb06
fresh_dir /course/rb06
kubectl -n rb06 create serviceaccount bot
kubectl -n rb06 create role lister --verb=list --resource=pods
kubectl -n rb06 create rolebinding lister --role=lister --serviceaccount=rb06:bot
