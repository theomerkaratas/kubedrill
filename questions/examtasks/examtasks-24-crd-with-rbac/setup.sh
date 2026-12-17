source /questions/_shared/exam.sh
kubectl delete crd reports.ops.kubedrill.io --ignore-not-found --timeout=60s
fresh_ns team-lyra
