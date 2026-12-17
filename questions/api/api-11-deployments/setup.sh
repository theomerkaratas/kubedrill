source /questions/_shared/learn.sh
fresh_ns api11
fresh_dir /course/api11
kubectl -n api11 create serviceaccount curl
kubectl -n api11 create role curl --verb=get,list,create,update,patch,delete --resource=pods,configmaps,deployments.apps
kubectl -n api11 create rolebinding curl --role=curl --serviceaccount=api11:curl
kubectl -n api11 create token curl --duration=24h | put /course/api11/token
kubectl -n api11 create deployment billing --image=nginx:1.27-alpine --replicas=0
