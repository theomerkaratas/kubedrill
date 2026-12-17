kubectl delete namespace k-inspect --ignore-not-found --timeout=120s
kubectl create namespace k-inspect
on "$CONTROLPLANE" 'rm -rf /course/k39 && mkdir -p /course/k39'
put /course/k39/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: inspect-web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: inspect-web
  template:
    metadata:
      labels:
        app: inspect-web
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k39/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: inspect-web
spec:
  selector:
    app: inspect-web
  ports:
    - port: 80
      targetPort: 80
EOF
put /course/k39/kustomization.yaml <<'EOF'
namespace: k-inspect
resources:
  - deployment.yaml
  - service.yaml
configMapGenerator:
  - name: inspect-config
    literals:
      - MODE=audit
EOF
kubectl apply -k /course/k39
kubectl -n k-inspect create configmap unrelated --from-literal=a=b
