source /questions/_shared/constraint.sh
fresh_ns archive
kubectl delete pv archive-pv --ignore-not-found --timeout=60s
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: PersistentVolume
metadata:
  name: archive-pv
spec:
  storageClassName: cold
  capacity: {storage: 2Gi}
  accessModes: [ReadWriteOnce]
  hostPath: {path: /tmp/kubedrill-archive}
YAML
freeze t19 pv/archive-pv default '{.metadata.uid} {.spec.capacity} {.spec.accessModes} {.spec.storageClassName} {.spec.hostPath}'
