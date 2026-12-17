source /questions/_shared/learn.sh
fresh_ns drkue72
fresh_dir /course/drkue72
put /course/drkue72/app/kustomization.yaml <<'YAML'
namespace: drkue72
resources: [deployment.yaml]
YAML
put /course/drkue72/app/deployment.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  replicas: 1
  selector:
    matchLabels: {app: web}
  template:
    metadata:
      labels: {app: web}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
YAML
