source /questions/_shared/exam.sh
fresh_ns troubleshoot-55
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: DaemonSet
metadata: {name: agent, namespace: troubleshoot-55}
spec:
  selector: {matchLabels: {app: agent}}
  template:
    metadata: {labels: {app: agent}}
    spec:
      terminationGracePeriodSeconds: 1
      nodeSelector: {hardware: gpu-v9}
      containers: [{name: c, image: "busybox:1.36", command: [sleep, infinity]}]
YAML
