source /questions/_shared/learn.sh
fresh_ns drcrd17
fresh_dir /course/drcrd17
kubectl delete crd websites.drcrd17.drill.io --ignore-not-found
