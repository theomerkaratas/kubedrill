source /questions/_shared/learn.sh
fresh_ns sc15
fresh_dir /course/sc15
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: mystery, namespace: sc15, labels: {}}
spec:
  terminationGracePeriodSeconds: 0
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
kubectl -n sc15 wait --for=condition=Ready pod --all --timeout=180s
