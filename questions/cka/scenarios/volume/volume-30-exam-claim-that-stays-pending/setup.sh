source /questions/_shared/exam.sh
fresh_dir /course/volume-30
node_sh <<'KUBEDRILL_SETUP'
kubectl -n default delete pvc vx-wiki --ignore-not-found
kubectl delete pv vx-wiki-pv --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolume
metadata: {name: vx-wiki-pv}
spec:
  capacity: {storage: 300Mi}
  accessModes: [ReadWriteOnce]
  storageClassName: vx-wiki-class
  hostPath: {path: /srv/vx-wiki}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: vx-wiki, namespace: default}
spec:
  storageClassName: vx-wiki-class
  accessModes: [ReadWriteMany]
  resources: {requests: {storage: 300Mi}}
EOF
KUBEDRILL_SETUP
