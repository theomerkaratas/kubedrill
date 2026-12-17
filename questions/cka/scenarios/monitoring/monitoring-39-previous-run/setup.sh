source /questions/_shared/exam.sh
fresh_ns monitoring-39
fresh_dir /course/monitoring/39
kubectl apply -f - <<YAML
apiVersion: v1
kind: Pod
metadata: {name: flaky, namespace: monitoring-39}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: c
      image: busybox:1.36
      command: [sh, -c, 'if [ -f /s/ran ]; then echo second run fine; sleep infinity; else touch /s/ran; echo fatal: lost connection to queue; exit 1; fi']
      volumeMounts: [{name: s, mountPath: /s}]
  volumes: [{name: s, emptyDir: {}}]
YAML
kubectl -n monitoring-39 wait --for=jsonpath='{.status.containerStatuses[0].restartCount}'=1 pod/flaky --timeout=180s
kubectl -n monitoring-39 wait --for=condition=Ready pod/flaky --timeout=120s
