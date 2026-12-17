source /questions/_shared/exam.sh
fresh_ns rbac-40
kubectl -n rbac-40 create role developer --verb=get,list --resource=pods,configmaps,secrets
kubectl -n rbac-40 create rolebinding developer --role=developer --user=dev-ali
