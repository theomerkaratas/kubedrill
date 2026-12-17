source /questions/_shared/exam.sh
fresh_ns config-41
kubectl -n config-41 create configmap release-info --from-literal=version=9.1
