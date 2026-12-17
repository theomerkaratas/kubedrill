source /questions/_shared/constraint.sh
fresh_dir /course/hard/21
fresh_ns hard-runtime
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: ledger-api, namespace: hard-runtime}
spec:
  nodeName: cka-control-plane
  terminationGracePeriodSeconds: 0
  containers:
    - name: main
      image: busybox:1.36
      command: ["sh", "-c", "echo ledger ready on shard 7; exec sleep 1d"]
YAML
kubectl -n hard-runtime wait --for=condition=Ready pod/ledger-api --timeout=180s
