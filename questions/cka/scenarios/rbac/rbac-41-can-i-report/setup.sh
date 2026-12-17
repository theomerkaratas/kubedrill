source /questions/_shared/exam.sh
fresh_ns rbac-41
fresh_dir /course/rbac/41
kubectl -n rbac-41 create sa mystery
kubectl -n rbac-41 create role odd --verb=deletecollection --resource=endpoints
kubectl -n rbac-41 create rolebinding odd --role=odd --serviceaccount=rbac-41:mystery
