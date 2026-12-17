source /questions/_shared/constraint.sh
fresh_dir /course/hard/16
fresh_ns hard-recover
kubectl delete pv invoices-pv --ignore-not-found --timeout=60s
for node in "$CONTROLPLANE" "$WORKER"; do on "$node" 'mkdir -p /var/kubedrill-invoices && echo "id,total" > /var/kubedrill-invoices/2026-11.csv'; done
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolume
metadata:
  name: invoices-pv
spec:
  storageClassName: retained
  persistentVolumeReclaimPolicy: Retain
  capacity: {storage: 128Mi}
  accessModes: [ReadWriteOnce]
  hostPath: {path: /var/kubedrill-invoices}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: invoices, namespace: hard-recover}
spec:
  storageClassName: retained
  volumeName: invoices-pv
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 128Mi}}
YAML
kubectl -n hard-recover wait --for=jsonpath='{.status.phase}'=Bound pvc/invoices --timeout=60s
kubectl -n hard-recover delete pvc invoices --timeout=60s
kubectl wait --for=jsonpath='{.status.phase}'=Released pv/invoices-pv --timeout=60s
freeze h16 pv/invoices-pv default '{.metadata.uid} {.spec.hostPath}'
