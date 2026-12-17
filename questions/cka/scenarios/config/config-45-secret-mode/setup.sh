source /questions/_shared/exam.sh
fresh_ns config-45
kubectl -n config-45 create secret generic ssh --from-literal=id=key-material
