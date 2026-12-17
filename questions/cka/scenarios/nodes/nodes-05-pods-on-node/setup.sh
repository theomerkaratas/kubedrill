source /questions/_shared/learn.sh
fresh_ns nd05
fresh_dir /course/nd05
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: billing, namespace: nd05}
spec:
  nodeName: cka-worker
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
---
apiVersion: v1
kind: Pod
metadata: {name: invoices, namespace: nd05}
spec:
  nodeName: cka-control-plane
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
