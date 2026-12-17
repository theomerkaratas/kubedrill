source /questions/_shared/exam.sh
fresh_ns l-collect
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: DaemonSet
metadata: {name: log-collector, namespace: l-collect}
spec:
  selector: {matchLabels: {app: log-collector}}
  template:
    metadata: {labels: {app: log-collector}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: collector
          image: busybox:1.36
          command: [sleep, infinity]
YAML
