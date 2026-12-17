source /questions/_shared/exam.sh
kubectl delete namespace d-data --ignore-not-found --timeout=180s
kubectl delete pv d-orders-pv d-reports-pv --ignore-not-found --timeout=60s
fresh_ns d-data
for name in orders reports; do
  kubectl apply -f - <<YAML
apiVersion: v1
kind: PersistentVolume
metadata: {name: d-$name-pv}
spec:
  capacity: {storage: 256Mi}
  accessModes: [ReadWriteOnce]
  persistentVolumeReclaimPolicy: Retain
  storageClassName: d-manual
  hostPath: {path: /var/tmp/kubedrill-d-$name}
YAML
done
