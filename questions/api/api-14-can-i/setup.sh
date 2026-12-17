source /questions/_shared/learn.sh
fresh_ns api14
fresh_dir /course/api14
kubectl -n api14 create serviceaccount curl
kubectl -n api14 create role curl --verb=get,list,create,update,patch,delete --resource=pods,configmaps,deployments.apps
kubectl -n api14 create rolebinding curl --role=curl --serviceaccount=api14:curl
kubectl -n api14 create token curl --duration=24h | put /course/api14/token
