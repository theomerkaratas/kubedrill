source /questions/_shared/constraint.sh
fresh_dir /course/hard/22
fresh_ns hard-qos
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: pricing
  namespace: hard-qos
spec:
  replicas: 1
  selector:
    matchLabels: {app: pricing}
  template:
    metadata:
      labels: {app: pricing}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
          resources:
            requests: {cpu: 40m, memory: 48Mi}
            limits: {memory: 96Mi}
        - name: metrics
          image: busybox:1.36
          command: [sleep, 1d]
YAML
kubectl -n hard-qos rollout status deploy/pricing --timeout=180s
