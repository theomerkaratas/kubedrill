source /questions/_shared/learn.sh
fresh_ns api10
fresh_dir /course/api10
kubectl -n api10 create serviceaccount curl
kubectl -n api10 create role curl --verb=get,list,create,update,patch,delete --resource=pods,pods/log,configmaps,deployments.apps,deployments.apps/scale
kubectl -n api10 create rolebinding curl --role=curl --serviceaccount=api10:curl
kubectl -n api10 create token curl --duration=24h | put /course/api10/token
