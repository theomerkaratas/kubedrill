source /questions/_shared/exam.sh
fresh_ns ckad-probe-fix
fresh_dir /course/ckad/probe-fix
kubectl apply -f - <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: portal
  namespace: ckad-probe-fix
spec:
  replicas: 2
  selector:
    matchLabels:
      app: portal
  template:
    metadata:
      labels:
        app: portal
    spec:
      containers:
        - name: portal
          image: nginx:1.27-alpine
          livenessProbe:
            httpGet:
              path: /healthz
              port: 80
            initialDelaySeconds: 1
            periodSeconds: 2
            failureThreshold: 1
          readinessProbe:
            httpGet:
              path: /
              port: 8080
            periodSeconds: 2
YAML
