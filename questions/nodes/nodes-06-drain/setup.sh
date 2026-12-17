source /questions/_shared/learn.sh
fresh_ns nd06
fresh_dir /course/nd06
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: Pod
metadata: {name: lonely, namespace: nd06}
spec:
  nodeName: cka-worker
  terminationGracePeriodSeconds: 0
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
kubectl -n nd06 wait --for=condition=Ready pod --all --timeout=180s
