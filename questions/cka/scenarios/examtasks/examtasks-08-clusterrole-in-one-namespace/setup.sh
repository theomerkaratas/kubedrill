source /questions/_shared/constraint.sh
kubectl delete clusterrolebinding auditor-t08 --ignore-not-found
fresh_ns compliance
kubectl -n compliance create serviceaccount auditor
kubectl delete clusterrole log-inspector --ignore-not-found
kubectl create clusterrole log-inspector --verb=get,list --resource=pods,pods/log
freeze t08 clusterrole/log-inspector default '{.metadata.uid} {.rules}'
