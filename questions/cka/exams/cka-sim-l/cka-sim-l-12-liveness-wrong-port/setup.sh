source /questions/_shared/exam.sh
fresh_ns l-notice
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata: {name: notice-web, namespace: l-notice}
spec:
  replicas: 1
  strategy: {type: Recreate}
  selector: {matchLabels: {app: notice-web}}
  template:
    metadata: {labels: {app: notice-web}}
    spec:
      terminationGracePeriodSeconds: 1
      containers:
        - name: web
          image: nginx:1.27-alpine
          livenessProbe:
            periodSeconds: 3
            failureThreshold: 2
            httpGet: {path: /, port: 8081}
          readinessProbe:
            periodSeconds: 3
            httpGet: {path: /, port: 8081}
---
apiVersion: v1
kind: Service
metadata: {name: notice-web, namespace: l-notice}
spec:
  type: NodePort
  selector: {app: notice-web}
  ports: [{port: 80, targetPort: 80, nodePort: 31862}]
YAML
