source /questions/_shared/learn.sh
fresh_ns api15
fresh_dir /course/api15
kubectl -n api15 create serviceaccount curl
kubectl -n api15 create role curl --verb=get,list,create,update,patch,delete --resource=pods,configmaps,deployments.apps
kubectl -n api15 create rolebinding curl --role=curl --serviceaccount=api15:curl
kubectl -n api15 create token curl --duration=24h | put /course/api15/token
put /course/api15/deploy.json <<'FILE'
{"apiVersion":"apps/v1","kind":"Deployment","metadata":{"name":"from-curl"},"spec":{"replicas":0,"selector":{"matchLabels":{"app":"from-curl"}},"template":{"metadata":{"labels":{"app":"from-curl"}},"spec":{"containers":[{"name":"web","image":"nginx:1.27-alpine"}]}}}}
FILE
