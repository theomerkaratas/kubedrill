source /questions/_shared/exam.sh
fresh_ns rbac-39
kubectl delete clusterrole,clusterrolebinding rbac-39-nodes --ignore-not-found
