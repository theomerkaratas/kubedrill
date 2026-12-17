source /questions/_shared/exam.sh
kubectl delete namespace f-media --ignore-not-found --timeout=180s
kubectl delete pv f-media-pv --ignore-not-found --timeout=60s
fresh_ns f-media
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolume
metadata: {name: f-media-pv}
spec:
  capacity: {storage: 300Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: f-manual
  hostPath: {path: /var/tmp/kubedrill-f-media}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: media-pvc, namespace: f-media}
spec:
  storageClassName: f-manual
  accessModes: [ReadWriteMany]
  resources: {requests: {storage: 500Mi}}
YAML
