source /questions/_shared/exam.sh
fresh_ns etcd-39
fresh_dir /course/etcd/39
kubectl -n etcd-39 create configmap needle --from-literal=a=b
