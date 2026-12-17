source /questions/_shared/learn.sh
fresh_ns kx54
fresh_dir /course/kx54
put /course/kx54/app/deployment.yaml <<'FILE'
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
put /course/kx54/app/kustomization.yaml <<'FILE'
resources:
  - deployment.yaml
FILE
