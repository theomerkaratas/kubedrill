source /questions/_shared/constraint.sh
fresh_ns search
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: indexer
  namespace: search
spec:
  replicas: 1
  selector:
    matchLabels: {app: indexer}
  template:
    metadata:
      labels: {app: indexer}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: main
          image: nginx:1.27-alpine
          livenessProbe:
            httpGet: {path: /, port: 8088}
            periodSeconds: 5
YAML
freeze t06 deploy/indexer search '{.metadata.uid} {.spec.replicas} {.spec.template.spec.containers[*].image}'
