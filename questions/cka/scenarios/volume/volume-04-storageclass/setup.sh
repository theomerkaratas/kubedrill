source /questions/_shared/volumes.sh
fresh_ns vol-reports
kubectl delete storageclass local-retain --ignore-not-found
