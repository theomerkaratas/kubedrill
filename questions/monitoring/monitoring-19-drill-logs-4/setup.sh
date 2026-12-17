source /questions/_shared/learn.sh
fresh_ns drmog19
fresh_dir /course/drmog19
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: reporter, namespace: drmog19}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, "echo report-sent; sleep 1d"]
EOF
kubectl -n drmog19 wait --for=condition=Ready pod --all --timeout=180s
sleep 2
