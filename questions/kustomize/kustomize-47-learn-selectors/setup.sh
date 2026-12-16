source /questions/_shared/learn.sh
fresh_ns k47
fresh_dir /course/k47
put /course/k47/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - name: web
          image: nginx:1.25-alpine
EOF
put /course/k47/kustomization.yaml <<'EOF'
namespace: k47
resources: [deployment.yaml]
EOF
kubectl apply -k /course/k47
