source /questions/_shared/learn.sh
fresh_ns ts25
fresh_dir /course/ts25
kubectl -n ts25 create secret generic creds --from-literal=password=s3cret
kubectl apply -f - <<EOF
apiVersion: apps/v1
kind: Deployment
metadata: {name: web, namespace: ts25}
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
          env:
            - name: DB_PASSWORD
              valueFrom:
                secretKeyRef: {name: creds, key: passwd}
EOF
