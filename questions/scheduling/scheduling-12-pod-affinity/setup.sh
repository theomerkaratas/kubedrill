source /questions/_shared/learn.sh
fresh_ns sc12
fresh_dir /course/sc12
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: cache, namespace: sc12, labels: {app: cache}}
spec:
  terminationGracePeriodSeconds: 0
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
kubectl -n sc12 wait --for=condition=Ready pod --all --timeout=180s
