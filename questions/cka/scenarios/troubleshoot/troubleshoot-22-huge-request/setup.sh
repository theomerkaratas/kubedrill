source /questions/_shared/learn.sh
fresh_ns ts22
fresh_dir /course/ts22
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: Deployment
metadata: {name: web, namespace: ts22}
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
          resources:
            requests: {cpu: "500"}
EOF
