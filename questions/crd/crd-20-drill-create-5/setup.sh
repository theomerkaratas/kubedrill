source /questions/_shared/learn.sh
fresh_ns drcrd20
fresh_dir /course/drcrd20
kubectl delete crd tickets.drcrd20.drill.io --ignore-not-found
