source /questions/_shared/exam.sh
fresh_ns k-clock
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata: {name: clock-config, namespace: k-clock}
data: {interval: "five"}
---
apiVersion: v1
kind: Pod
metadata: {name: time-keeper, namespace: k-clock}
spec:
  terminationGracePeriodSeconds: 1
  containers:
    - name: clock
      image: busybox:1.36
      command: [sh, -c, 'set -e; while true; do date >> /data/time.log; sleep "$INTERVAL"; done']
      env:
        - name: INTERVAL
          valueFrom: {configMapKeyRef: {name: clock-config, key: interval}}
      volumeMounts: [{name: data, mountPath: /data}]
  volumes:
    - name: data
      emptyDir: {}
YAML
