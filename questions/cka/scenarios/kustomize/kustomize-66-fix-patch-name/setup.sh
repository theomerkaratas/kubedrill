source /questions/_shared/learn.sh
fresh_ns kz66
fresh_dir /course/kz66
put /course/kz66/app/kustomization.yaml <<'YAML'
namespace: kz66
resources:
  - deployment.yaml
  - service.yaml
YAML
put /course/kz66/app/deployment.yaml <<'YAML'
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
          env:
            - {name: MODE, value: normal}
            - {name: DEBUG, value: "true"}
YAML
put /course/kz66/app/service.yaml <<'YAML'
apiVersion: v1
kind: Service
metadata:
  name: web
spec:
  selector: {app: web}
  ports:
    - {name: http, port: 80}
YAML
on "$CONTROLPLANE" 'printf "patches:\n  - path: scale.yaml\n" >> /course/kz66/app/kustomization.yaml'
put /course/kz66/app/scale.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-app
spec:
  replicas: 3
YAML
