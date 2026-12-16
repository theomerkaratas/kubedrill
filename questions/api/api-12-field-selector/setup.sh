source /questions/_shared/learn.sh
fresh_ns api12
fresh_dir /course/api12
kubectl -n api12 create serviceaccount curl
kubectl -n api12 create role curl --verb=get,list,create,update,patch,delete --resource=pods,configmaps,deployments.apps
kubectl -n api12 create rolebinding curl --role=curl --serviceaccount=api12:curl
kubectl -n api12 create token curl --duration=24h | put /course/api12/token
kubectl -n api12 create configmap alpha-cfg
kubectl -n api12 create configmap beta-cfg
