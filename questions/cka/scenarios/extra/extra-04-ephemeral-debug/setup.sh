source /questions/_shared/constraint.sh
fresh_dir /course/extra-04
fresh_ns extra-debug
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: ledger, namespace: extra-debug}
spec:
  terminationGracePeriodSeconds: 0
  containers:
    - name: main
      image: registry.k8s.io/pause:3.10
      env: [{name: MODE, value: "orchid-42"}]
      securityContext: {runAsUser: 0}
YAML
kubectl -n extra-debug wait --for=condition=Ready pod/ledger --timeout=120s
freeze e04 pod/ledger extra-debug '{.metadata.uid} {.status.containerStatuses[0].restartCount}'
