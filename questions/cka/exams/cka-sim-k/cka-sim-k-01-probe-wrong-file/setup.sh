source /questions/_shared/exam.sh
fresh_ns k-probe
fresh_dir /course/sim-k/1
put /course/sim-k/1/red-probe.yaml <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: red-probe
  namespace: k-probe
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: probe
      image: busybox:1.36
      command: ["/bin/sh", "-c"]
      args:
        - touch /tmp/healthy; sleep infinity
      livenessProbe:
        initialDelaySeconds: 2
        periodSeconds: 3
        failureThreshold: 1
        exec:
          command: ["cat", "/tmp/heathy"]
YAML
