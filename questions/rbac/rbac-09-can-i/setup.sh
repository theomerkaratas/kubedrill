source /questions/_shared/learn.sh
fresh_ns rb09
fresh_dir /course/rb09
kubectl -n rb09 create serviceaccount bot
kubectl -n rb09 create role legacy-a --verb=get,list --resource=pods,configmaps,secrets
kubectl -n rb09 create role legacy-b --verb=get,delete --resource=services
kubectl -n rb09 create rolebinding legacy-a --role=legacy-a --serviceaccount=rb09:bot
kubectl -n rb09 create rolebinding legacy-b --role=legacy-b --serviceaccount=rb09:bot
