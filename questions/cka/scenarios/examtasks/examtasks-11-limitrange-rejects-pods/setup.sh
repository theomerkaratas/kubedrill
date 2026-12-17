source /questions/_shared/constraint.sh
fresh_ns ml-batch
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: LimitRange
metadata:
  name: container-bounds
  namespace: ml-batch
spec:
  limits:
    - type: Container
      max: {memory: 192Mi}
YAML
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: trainer
  namespace: ml-batch
spec:
  replicas: 1
  selector:
    matchLabels: {app: trainer}
  template:
    metadata:
      labels: {app: trainer}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: busybox:1.36
          command: [sleep, 1d]
          resources:
            requests: {memory: 64Mi}
            limits: {memory: 512Mi}
YAML
freeze t11 limitrange/container-bounds ml-batch '{.metadata.uid} {.spec}'
