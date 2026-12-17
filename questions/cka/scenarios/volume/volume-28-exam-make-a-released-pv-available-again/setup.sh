source /questions/_shared/exam.sh
fresh_dir /course/volume-28
node_sh <<'KUBEDRILL_SETUP'
kubectl delete pvc -n default vx-old --ignore-not-found
kubectl delete pv vx-reuse --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolume
metadata: {name: vx-reuse}
spec:
  capacity: {storage: 123Mi}
  accessModes: [ReadWriteOnce]
  persistentVolumeReclaimPolicy: Retain
  storageClassName: vx-manual
  hostPath: {path: /srv/vx-reuse}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: vx-old, namespace: default}
spec:
  storageClassName: vx-manual
  volumeName: vx-reuse
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 123Mi}}
EOF
kubectl -n default wait --for=jsonpath='{.status.phase}'=Bound pvc/vx-old --timeout=60s
kubectl -n default delete pvc vx-old
kubectl wait --for=jsonpath='{.status.phase}'=Released pv/vx-reuse --timeout=60s
KUBEDRILL_SETUP
