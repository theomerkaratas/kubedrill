source /questions/_shared/learn.sh
fresh_ns k45
fresh_dir /course/k45
put /course/k45/deployment.yaml <<'EOF'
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
          env:
            - name: LANG
              value: en
EOF
put /course/k45/kustomization.yaml <<'EOF'
namespace: k45
resources: [deployment.yaml]
EOF
kubectl apply -k /course/k45
