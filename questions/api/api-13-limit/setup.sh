source /questions/_shared/learn.sh
fresh_ns api13
fresh_dir /course/api13
kubectl -n api13 create serviceaccount curl
kubectl -n api13 create role curl --verb=get,list,create,update,patch,delete --resource=pods,configmaps,deployments.apps
kubectl -n api13 create rolebinding curl --role=curl --serviceaccount=api13:curl
kubectl -n api13 create token curl --duration=24h | put /course/api13/token
for n in one two three four five; do kubectl -n api13 create configmap $n; done
