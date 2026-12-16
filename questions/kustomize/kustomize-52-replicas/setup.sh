source /questions/_shared/learn.sh
fresh_ns kx52
fresh_dir /course/kx52
put /course/kx52/app/deployment.yaml <<'FILE'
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
        - {name: web, image: "nginx:1.27-alpine"}
FILE
put /course/kx52/app/kustomization.yaml <<'FILE'
resources:
  - deployment.yaml
FILE
