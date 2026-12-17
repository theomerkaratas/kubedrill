source /questions/_shared/learn.sh
fresh_ns mo15
fresh_dir /course/mo15
kubectl apply -f - <<EOF
apiVersion: v1
kind: Pod
metadata: {name: stuck, namespace: mo15}
spec:
  nodeSelector: {kubedrill.io/does-not-exist: "true"}
  containers: [{name: app, image: "busybox:1.36", command: [sleep, 1d]}]
EOF
for i in $(seq 30); do [ -n "$(kubectl -n mo15 get events --field-selector type=Warning -o name)" ] && break; sleep 2; done
