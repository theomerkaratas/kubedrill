source /questions/_shared/exam.sh
fresh_ns monitoring-38
fresh_dir /course/monitoring/38
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: twin, namespace: monitoring-38}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - {name: app, image: "busybox:1.36", command: [sh, -c, "echo serving requests; sleep infinity"]}
    - {name: audit, image: "busybox:1.36", command: [sh, -c, "echo audit trail opened; sleep infinity"]}
YAML
kubectl -n monitoring-38 wait --for=condition=Ready pod/twin --timeout=180s
