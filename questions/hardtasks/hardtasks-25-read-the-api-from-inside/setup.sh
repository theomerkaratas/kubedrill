source /questions/_shared/constraint.sh
fresh_dir /course/hard/25
fresh_ns hard-api
kubectl -n hard-api create serviceaccount inventory
kubectl -n hard-api create configmap warehouse-north --from-literal=slots=412
