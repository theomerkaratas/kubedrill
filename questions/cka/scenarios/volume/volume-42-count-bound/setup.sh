source /questions/_shared/exam.sh
fresh_ns volume-42
fresh_dir /course/volume/42
kubectl apply -f - <<YAML
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: good, namespace: volume-42}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 20Mi}}
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: stuck, namespace: volume-42}
spec:
  storageClassName: does-not-exist
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 20Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: user, namespace: volume-42}
spec:
  containers: [{name: c, image: "nginx:1.27-alpine", volumeMounts: [{name: d, mountPath: /d}]}]
  volumes: [{name: d, persistentVolumeClaim: {claimName: good}}]
YAML
kubectl -n volume-42 wait --for=condition=Ready pod/user --timeout=180s
