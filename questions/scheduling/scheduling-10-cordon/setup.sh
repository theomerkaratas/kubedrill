source /questions/_shared/learn.sh
fresh_ns sc10
fresh_dir /course/sc10
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: sc10}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sleep, 1d]}
EOF
kubectl -n sc10 wait --for=condition=Ready pod/app --timeout=180s
