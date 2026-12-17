source /questions/_shared/exam.sh
fresh_ns config-44
kubectl -n config-44 create configmap target --from-literal=host=billing.internal
