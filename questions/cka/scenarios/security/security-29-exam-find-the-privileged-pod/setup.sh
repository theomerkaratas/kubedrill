source /questions/_shared/exam.sh
fresh_ns hx-priv
fresh_dir /course/security-29
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: sync, namespace: hx-priv}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d], securityContext: {privileged: true}}
EOF
kubectl -n hx-priv run web --image=nginx:1.27-alpine
kubectl -n hx-priv run cache --image=nginx:1.27-alpine
KUBEDRILL_SETUP
