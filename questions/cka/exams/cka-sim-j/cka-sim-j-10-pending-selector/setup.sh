source /questions/_shared/exam.sh
fresh_ns j-report
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Pod
metadata: {name: report-runner, namespace: j-report}
spec:
  terminationGracePeriodSeconds: 1
  nodeSelector: {disk-class: ultrafast}
  containers:
    - name: runner
      image: busybox:1.36
      command: [sleep, infinity]
YAML
