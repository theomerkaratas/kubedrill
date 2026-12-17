source /questions/_shared/learn.sh
fresh_ns drmog18
fresh_dir /course/drmog18
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: indexer, namespace: drmog18}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, "echo index-rebuilt; sleep 1d"]
EOF
kubectl -n drmog18 wait --for=condition=Ready pod --all --timeout=180s
sleep 2
