source /questions/_shared/learn.sh
fresh_ns drcrd16
fresh_dir /course/drcrd16
kubectl delete crd backups.drcrd16.drill.io --ignore-not-found
