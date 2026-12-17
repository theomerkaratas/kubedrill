source /questions/_shared/learn.sh
fresh_ns drcrd18
fresh_dir /course/drcrd18
kubectl delete crd reports.drcrd18.drill.io --ignore-not-found
