kubectl delete namespace k-travel --ignore-not-found --timeout=120s
kubectl create namespace k-travel
on "$CONTROLPLANE" 'rm -rf /course/k40 && mkdir -p /course/k40'
put /course/k40/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: travel
spec:
  replicas: 1
  selector:
    matchLabels:
      app: travel
  template:
    metadata:
      labels:
        app: travel
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k40/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: travel
spec:
  selector:
    app: travel
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k40/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
