source /questions/_shared/exam.sh
fresh_ns volume-39
kubectl apply -f - <<YAML
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: data, namespace: volume-39}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 30Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: reader, namespace: volume-39}
spec:
  terminationGracePeriodSeconds: 1
  containers: [{name: web, image: "nginx:1.27-alpine", volumeMounts: [{name: d, mountPath: /data}]}]
  volumes: [{name: d, persistentVolumeClaim: {claimName: dta}}]
YAML
