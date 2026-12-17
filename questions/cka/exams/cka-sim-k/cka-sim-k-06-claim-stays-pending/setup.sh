source /questions/_shared/exam.sh
kubectl delete namespace k-amber --ignore-not-found --timeout=180s
kubectl delete pv k-amber-pv --ignore-not-found --timeout=60s
fresh_ns k-amber
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolume
metadata: {name: k-amber-pv}
spec:
  capacity: {storage: 100Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: k-amber
  hostPath: {path: /var/tmp/kubedrill-k-amber}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: amber-claim, namespace: k-amber}
spec:
  storageClassName: k-amber
  accessModes: [ReadWriteMany]
  resources: {requests: {storage: 160Mi}}
YAML
