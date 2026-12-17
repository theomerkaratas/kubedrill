source /questions/_shared/learn.sh
fresh_ns api06
fresh_dir /course/api06
kubectl -n api06 create serviceaccount curl
kubectl -n api06 create role curl --verb=get,list,create,update,patch,delete --resource=pods,pods/log,configmaps,deployments.apps,deployments.apps/scale
kubectl -n api06 create rolebinding curl --role=curl --serviceaccount=api06:curl
kubectl -n api06 create token curl --duration=24h | put /course/api06/token
kubectl -n api06 create configmap theme --from-literal=color=red --from-literal=font=mono
