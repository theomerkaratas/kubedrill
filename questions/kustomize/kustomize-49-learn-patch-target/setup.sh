source /questions/_shared/learn.sh
fresh_ns k49
fresh_dir /course/k49
put /course/k49/base/deployment.yaml <<'EOF'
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
put /course/k49/base/kustomization.yaml <<'EOF'
resources: [deployment.yaml]
EOF
put /course/k49/overlays/prod/kustomization.yaml <<'EOF'
namespace: k49
namePrefix: prod-
resources: [../../base]
patches:
  - path: patch.yaml
EOF
put /course/k49/overlays/prod/patch.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: prod-web
spec:
  replicas: 3
EOF
