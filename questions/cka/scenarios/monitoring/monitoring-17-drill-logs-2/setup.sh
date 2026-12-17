source /questions/_shared/learn.sh
fresh_ns drmog17
fresh_dir /course/drmog17
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: mailer, namespace: drmog17}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, "echo queue-is-empty; sleep 1d"]
EOF
kubectl -n drmog17 wait --for=condition=Ready pod --all --timeout=180s
sleep 2
