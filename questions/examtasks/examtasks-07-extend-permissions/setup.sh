source /questions/_shared/constraint.sh
fresh_ns ci
kubectl -n ci create serviceaccount deployer
kubectl -n ci create role pod-reader --verb=get,list,watch --resource=pods
kubectl -n ci create rolebinding pod-reader --role=pod-reader --serviceaccount=ci:deployer
freeze t07r role/pod-reader ci '{.metadata.uid} {.rules}'
freeze t07b rolebinding/pod-reader ci '{.metadata.uid} {.subjects} {.roleRef}'
