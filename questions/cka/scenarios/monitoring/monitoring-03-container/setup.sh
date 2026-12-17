source /questions/_shared/learn.sh
fresh_ns mo03
fresh_dir /course/mo03
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: shop, namespace: mo03}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - {name: web, image: "busybox:1.36", command: [sh, -c, "echo serving requests; sleep 1d"]}
    - {name: licensing, image: "busybox:1.36", command: [sh, -c, "echo license KD-7741-XZ activated; sleep 1d"]}
EOF
kubectl -n mo03 wait --for=condition=Ready pod --all --timeout=180s
sleep 3
