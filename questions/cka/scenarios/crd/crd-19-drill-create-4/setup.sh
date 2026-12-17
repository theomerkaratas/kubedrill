source /questions/_shared/learn.sh
fresh_ns drcrd19
fresh_dir /course/drcrd19
kubectl delete crd queues.drcrd19.drill.io --ignore-not-found
