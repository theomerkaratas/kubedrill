source /questions/_shared/volumes.sh
fresh_ns vol-archive
kubectl apply -f - <<EOF
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: invoices
  namespace: vol-archive
spec:
  accessModes: [ReadWriteOnce]
  resources:
    requests:
      storage: 100Mi
---
apiVersion: v1
kind: Pod
metadata:
  name: exporter
  namespace: vol-archive
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: ["sh", "-c", "echo 2026 > /data/invoices.txt; sleep 1d"]
      volumeMounts:
        - name: data
          mountPath: /data
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: invoices
EOF
kubectl -n vol-archive wait --for=condition=Ready pod/exporter --timeout=180s
