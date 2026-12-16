source /questions/_shared/volumes.sh
fresh_ns vol-billing
kubectl delete pv billing-pv --ignore-not-found --timeout=60s
host_pv billing-pv billing 1Gi
kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: billing-pvc
  namespace: vol-billing
spec:
  accessModes: [ReadWriteMany]
  storageClassName: billing
  resources:
    requests:
      storage: 2Gi
---
apiVersion: v1
kind: Pod
metadata:
  name: billing
  namespace: vol-billing
spec:
  containers:
    - name: app
      image: busybox:1.36
      command: ["sleep", "1d"]
      volumeMounts:
        - name: data
          mountPath: /data
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: billing-pvc
EOF
