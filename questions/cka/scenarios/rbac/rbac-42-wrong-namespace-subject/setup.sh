source /questions/_shared/exam.sh
fresh_ns rbac-42
kubectl -n rbac-42 create sa ci
kubectl -n rbac-42 create role ci-role --verb=list --resource=pods
kubectl -n rbac-42 create rolebinding ci --role=ci-role --serviceaccount=default:ci
