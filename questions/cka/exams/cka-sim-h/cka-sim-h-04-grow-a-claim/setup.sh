source /questions/_shared/exam.sh
kubectl delete namespace h-mango --ignore-not-found --timeout=180s
kubectl delete pv h-mango-pv --ignore-not-found --timeout=60s
kubectl delete storageclass h-mango-sc --ignore-not-found
fresh_ns h-mango
kubectl apply -f - <<'YAML'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata: {name: h-mango-sc}
provisioner: kubernetes.io/no-provisioner
allowVolumeExpansion: true
---
apiVersion: v1
kind: PersistentVolume
metadata: {name: h-mango-pv}
spec:
  capacity: {storage: 200Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: h-mango-sc
  hostPath: {path: /var/tmp/kubedrill-h-mango}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: mango-claim, namespace: h-mango}
spec:
  storageClassName: h-mango-sc
  volumeName: h-mango-pv
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 60Mi}}
YAML
kubectl -n h-mango wait --for=jsonpath='{.status.phase}'=Bound pvc/mango-claim --timeout=120s
