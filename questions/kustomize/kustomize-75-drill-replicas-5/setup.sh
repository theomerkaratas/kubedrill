source /questions/_shared/learn.sh
fresh_ns drkue75
fresh_dir /course/drkue75
put /course/drkue75/app/kustomization.yaml <<'YAML'
namespace: drkue75
resources: [deployment.yaml]
YAML
put /course/drkue75/app/deployment.yaml <<'YAML'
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
