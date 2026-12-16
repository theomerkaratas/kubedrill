source /questions/_shared/learn.sh
fresh_ns mo05
fresh_dir /course/mo05
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: migrate, namespace: mo05}
spec:
  terminationGracePeriodSeconds: 0
  restartPolicy: Never
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, 'exit 42']}
EOF
kubectl -n mo05 wait --for=jsonpath='{.status.phase}'=Failed pod/migrate --timeout=180s
