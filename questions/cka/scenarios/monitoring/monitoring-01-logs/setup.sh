source /questions/_shared/learn.sh
fresh_ns mo01
fresh_dir /course/mo01
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: payments, namespace: mo01}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, 'echo INFO starting; echo INFO loading config; echo ERROR card gateway refused connection; echo INFO retrying; sleep 1d']}
EOF
kubectl -n mo01 wait --for=condition=Ready pod --all --timeout=180s
sleep 3
