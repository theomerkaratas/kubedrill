source /questions/_shared/volumes.sh
fresh_ns vol-store
kubectl delete pv web-pv --ignore-not-found --timeout=60s
