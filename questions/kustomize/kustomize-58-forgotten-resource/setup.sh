source /questions/_shared/learn.sh
fresh_ns kz58
fresh_dir /course/kz58
put /course/kz58/app/kustomization.yaml <<'YAML'
namespace: kz58
resources:
  - deployment.yaml
  - service.yaml
YAML
put /course/kz58/app/deployment.yaml <<'YAML'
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
put /course/kz58/app/service.yaml <<'YAML'
apiVersion: v1
kind: Service
metadata:
  name: web
spec:
  selector: {app: web}
  ports:
    - {name: http, port: 80}
YAML
put /course/kz58/app/quota.yaml <<'YAML'
apiVersion: v1
kind: ResourceQuota
metadata:
  name: team-quota
spec:
  hard:
    pods: "10"
YAML
