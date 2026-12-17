source /questions/_shared/learn.sh
fresh_ns drmog20
fresh_dir /course/drmog20
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: cleaner, namespace: drmog20}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, "echo removed-17-files; sleep 1d"]
EOF
kubectl -n drmog20 wait --for=condition=Ready pod --all --timeout=180s
sleep 2
