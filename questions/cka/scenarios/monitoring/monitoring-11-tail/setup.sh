source /questions/_shared/learn.sh
fresh_ns mo11
fresh_dir /course/mo11
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: app, namespace: mo11}
spec:
  terminationGracePeriodSeconds: 0
  containers: [{name: app, image: "busybox:1.36", command: [sh, -c, 'for i in \$(seq 500); do echo line \$i; done; sleep 1d']}]
EOF
kubectl -n mo11 wait --for=condition=Ready pod --all --timeout=180s
sleep 3
