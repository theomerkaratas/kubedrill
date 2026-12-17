source /questions/_shared/exam.sh
kubectl delete pv volume-37-pv --ignore-not-found --timeout=60s
fresh_ns volume-37
kubectl apply -f - <<YAML
apiVersion: v1
kind: PersistentVolume
metadata: {name: volume-37-pv}
spec:
  capacity: {storage: 40Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: volume-37
  persistentVolumeReclaimPolicy: Delete
  hostPath: {path: /tmp/volume-37}
YAML
