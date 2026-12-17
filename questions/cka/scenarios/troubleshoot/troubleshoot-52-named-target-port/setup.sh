source /questions/_shared/exam.sh
fresh_ns troubleshoot-52
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: cart, namespace: troubleshoot-52}
spec:
  selector: {matchLabels: {app: cart}}
  template:
    metadata: {labels: {app: cart}}
    spec:
      containers: [{name: web, image: "nginx:1.27-alpine", ports: [{name: http, containerPort: 80}]}]
---
apiVersion: v1
kind: Service
metadata: {name: cart, namespace: troubleshoot-52}
spec:
  selector: {app: cart}
  ports: [{port: 80, targetPort: htpt}]
YAML
