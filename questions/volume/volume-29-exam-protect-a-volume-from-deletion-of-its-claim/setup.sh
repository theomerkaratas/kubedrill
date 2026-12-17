source /questions/_shared/exam.sh
fresh_ns vx-orders
fresh_dir /course/volume-29
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: orders-data, namespace: vx-orders}
spec:
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 100Mi}}
---
apiVersion: v1
kind: Pod
metadata: {name: orders, namespace: vx-orders}
spec:
  terminationGracePeriodSeconds: 0
  volumes: [{name: d, persistentVolumeClaim: {claimName: orders-data}}]
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d], volumeMounts: [{name: d, mountPath: /data}]}
EOF
kubectl -n vx-orders wait --for=condition=Ready pod/orders --timeout=180s
KUBEDRILL_SETUP
