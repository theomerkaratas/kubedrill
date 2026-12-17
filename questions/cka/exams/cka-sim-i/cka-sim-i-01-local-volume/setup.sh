source /questions/_shared/exam.sh
kubectl delete namespace i-citrus --ignore-not-found --timeout=180s
kubectl delete pv i-citrus-pv --ignore-not-found --timeout=60s
kubectl delete storageclass i-citrus-local --ignore-not-found
fresh_ns i-citrus
on "$CONTROLPLANE" 'mkdir -p /var/tmp/citrus-data'
