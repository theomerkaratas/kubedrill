source /questions/_shared/exam.sh
kubectl delete namespace f-batch --ignore-not-found --timeout=180s
kubectl delete priorityclass f-batch-low --ignore-not-found
fresh_ns f-batch
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: report-runner, namespace: f-batch}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: runner
      image: busybox:1.36
      command: [sleep, infinity]
YAML
