source /questions/_shared/learn.sh
fresh_ns drmog16
fresh_dir /course/drmog16
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: importer, namespace: drmog16}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, "echo imported-412-rows; sleep 1d"]
EOF
kubectl -n drmog16 wait --for=condition=Ready pod --all --timeout=180s
sleep 2
