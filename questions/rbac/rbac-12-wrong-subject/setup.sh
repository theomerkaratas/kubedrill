source /questions/_shared/learn.sh
fresh_ns rb12
fresh_dir /course/rb12
kubectl -n rb12 create serviceaccount deployer
kubectl -n rb12 create role pods --verb=get,list --resource=pods
kubectl -n rb12 create rolebinding deployer --role=pods --serviceaccount=rb12:deployr
