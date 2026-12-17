source /questions/_shared/exam.sh
fresh_ns hx-root
fresh_dir /course/security-30
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: calc, namespace: hx-root}
spec:
  terminationGracePeriodSeconds: 0
  securityContext: {runAsNonRoot: true}
  containers:
    - {name: c, image: "busybox:1.36", command: [sleep, 1d]}
EOF
KUBEDRILL_SETUP
