source /questions/_shared/learn.sh
fresh_ns ts23
fresh_dir /course/ts23
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: Deployment
metadata: {name: web, namespace: ts23}
spec:
  replicas: 1
  selector:
    matchLabels: {app: web}
  template:
    metadata:
      labels: {app: web}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: web
          image: nginx:1.27-alpine
          readinessProbe:
            periodSeconds: 2
            httpGet: {path: /, port: 8081}
EOF
