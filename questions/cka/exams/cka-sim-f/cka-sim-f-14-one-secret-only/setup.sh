source /questions/_shared/exam.sh
fresh_ns f-secure
kubectl -n f-secure create secret generic api-token --from-literal=token=abc
kubectl -n f-secure create secret generic db-root --from-literal=password=xyz
