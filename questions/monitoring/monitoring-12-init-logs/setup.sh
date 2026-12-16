source /questions/_shared/learn.sh
fresh_ns mo12
fresh_dir /course/mo12
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: mo12}
spec:
  terminationGracePeriodSeconds: 0
  initContainers: [{name: prepare, image: "busybox:1.36", command: [echo, "migration 20931 applied"]}]
  containers: [{name: app, image: "busybox:1.36", command: [sh, -c, 'echo app started; sleep 1d']}]
EOF
kubectl -n mo12 wait --for=condition=Ready pod --all --timeout=180s
sleep 3
