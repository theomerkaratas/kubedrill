source /questions/_shared/learn.sh
fresh_ns pd06
fresh_dir /course/pd06
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: pd06}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: web, image: "nginx:1.27-alpine"}
    - {name: probe, image: "busybox:1.36", command: [sleep, 1d]}
EOF
kubectl -n pd06 wait --for=condition=Ready pod --all --timeout=180s
sleep 2
