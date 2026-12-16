source /questions/_shared/learn.sh
fresh_ns api07
fresh_dir /course/api07
kubectl -n api07 create serviceaccount curl
kubectl -n api07 create role curl --verb=get,list,create,update,patch,delete --resource=pods,pods/log,configmaps,deployments.apps,deployments.apps/scale
kubectl -n api07 create rolebinding curl --role=curl --serviceaccount=api07:curl
kubectl -n api07 create token curl --duration=24h | put /course/api07/token
kubectl -n api07 create deployment web --image=nginx:1.27-alpine
