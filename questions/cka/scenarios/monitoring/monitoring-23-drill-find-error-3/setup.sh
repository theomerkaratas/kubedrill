source /questions/_shared/learn.sh
fresh_ns drmog23
fresh_dir /course/drmog23
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: alpha, namespace: drmog23}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, "echo ERROR-no-route; sleep 1d"]
EOF
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: bravo, namespace: drmog23}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, "echo all-good; sleep 1d"]
EOF
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: charlie, namespace: drmog23}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: app
      image: busybox:1.36
      command: [sh, -c, "echo all-good; sleep 1d"]
EOF
kubectl -n drmog23 wait --for=condition=Ready pod --all --timeout=180s
sleep 2
