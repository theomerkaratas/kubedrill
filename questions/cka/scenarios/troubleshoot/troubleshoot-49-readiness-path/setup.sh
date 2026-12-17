source /questions/_shared/exam.sh
fresh_ns troubleshoot-49
kubectl apply -f - <<YAML
apiVersion: apps/v1
kind: Deployment
metadata: {name: docs, namespace: troubleshoot-49}
spec:
  selector: {matchLabels: {app: docs}}
  template:
    metadata: {labels: {app: docs}}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
          readinessProbe: {periodSeconds: 3, httpGet: {path: /healthzzz, port: 80}}
YAML
