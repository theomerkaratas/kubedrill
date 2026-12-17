kubectl delete namespace k-reporting --ignore-not-found --timeout=120s
kubectl create namespace k-reporting
on "$CONTROLPLANE" 'rm -rf /course/k29 && mkdir -p /course/k29'
put /course/k29/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: reporter
spec:
  replicas: 1
  selector:
    matchLabels:
      app: reporter
  template:
    metadata:
      labels:
        app: reporter
    spec:
      containers:
        - name: nginx
          image: nginx:1.25-alpine
          ports:
            - containerPort: 80
EOF
put /course/k29/kustomization.yaml <<'EOF'
namespace: k-reporting
resources:
  - deployment.yaml
EOF
