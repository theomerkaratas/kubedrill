source /questions/_shared/learn.sh
fresh_ns k43
fresh_dir /course/k43
put /course/k43/deployment.yaml <<'EOF'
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
                name: settings
EOF
put /course/k43/configmap.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: settings
data:
  MODE: learning
EOF
put /course/k43/kustomization.yaml <<'EOF'
namespace: k43
resources: [deployment.yaml, configmap.yaml]
EOF
