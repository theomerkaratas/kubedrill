source /questions/_shared/learn.sh
fresh_ns api05
fresh_dir /course/api05
kubectl -n api05 create serviceaccount curl
kubectl -n api05 create role curl --verb=get,list,create,update,patch,delete --resource=pods,pods/log,configmaps,deployments.apps,deployments.apps/scale
kubectl -n api05 create rolebinding curl --role=curl --serviceaccount=api05:curl
kubectl -n api05 create token curl --duration=24h | put /course/api05/token
