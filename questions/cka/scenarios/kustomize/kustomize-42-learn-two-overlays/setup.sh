source /questions/_shared/learn.sh
fresh_ns k42
fresh_dir /course/k42
put /course/k42/base/deployment.yaml <<'EOF'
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
put /course/k42/base/kustomization.yaml <<'EOF'
resources: [deployment.yaml]
EOF
