source /questions/_shared/learn.sh
fresh_ns se09
fresh_dir /course/se09
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: se09}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sleep, 1d]
  securityContext: {runAsNonRoot: true}
EOF
