source /questions/_shared/learn.sh
fresh_ns mo07
fresh_dir /course/mo07
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: batch-3, namespace: mo07}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, 'sleep 1d']}
EOF
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: batch-5, namespace: mo07}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, 'sleep 1d']}
EOF
kubectl -n mo07 wait --for=condition=Ready pod --all --timeout=180s
sleep 3
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: batch-7, namespace: mo07}
spec:
  terminationGracePeriodSeconds: 0
  nodeSelector: {kubedrill.io/does-not-exist: "true"}
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, 'sleep 1d']}
EOF
