kubectl delete namespace k-invoices --ignore-not-found --timeout=120s
kubectl create namespace k-invoices
on "$CONTROLPLANE" 'rm -rf /course/k28 && mkdir -p /course/k28'
kubectl -n default delete deployment,service invoice-api --ignore-not-found
put /course/k28/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: invoice-api
spec:
  replicas: 1
  selector:
    matchLabels:
      app: invoice-api
  template:
    metadata:
      labels:
        app: invoice-api
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k28/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: invoice-api
spec:
  selector:
    app: invoice-api
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k28/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - service.yaml
EOF
put /course/k28/overlays/prod/kustomization.yaml <<'EOF'
resources:
  - ../../base
EOF
kubectl apply -k /course/k28/overlays/prod
