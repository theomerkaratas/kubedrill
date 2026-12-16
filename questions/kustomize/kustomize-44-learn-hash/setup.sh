source /questions/_shared/learn.sh
fresh_ns k44
fresh_dir /course/k44
put /course/k44/deployment.yaml <<'EOF'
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
          envFrom:
            - configMapRef:
                name: theme
EOF
put /course/k44/kustomization.yaml <<'EOF'
namespace: k44
resources: [deployment.yaml]
configMapGenerator:
  - name: theme
    literals:
      - COLOR=blue
EOF
kubectl apply -k /course/k44
