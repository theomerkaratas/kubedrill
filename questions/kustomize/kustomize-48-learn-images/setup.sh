source /questions/_shared/learn.sh
fresh_ns k48
fresh_dir /course/k48
put /course/k48/deployment.yaml <<'EOF'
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
put /course/k48/kustomization.yaml <<'EOF'
namespace: k48
resources: [deployment.yaml]
images:
  - name: web
    newTag: 1.27-alpine
EOF
kubectl apply -k /course/k48
