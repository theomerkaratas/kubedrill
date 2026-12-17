source /questions/_shared/exam.sh
fresh_ns e-events
kubectl apply -f - <<'YAML'
apiVersion: v1
kind: Service
metadata: {name: broker, namespace: e-events}
spec:
  clusterIP: None
  selector: {app: broker}
  ports: [{port: 80}]
---
apiVersion: apps/v1
kind: StatefulSet
metadata: {name: broker, namespace: e-events}
spec:
  serviceName: broker
  replicas: 3
  selector: {matchLabels: {app: broker}}
  template:
    metadata: {labels: {app: broker}}
    spec:
      terminationGracePeriodSeconds: 2
      containers:
        - name: broker
          image: nginx:1.27-alpine
          readinessProbe:
            httpGet: {path: /, port: 8088}
            periodSeconds: 3
YAML
