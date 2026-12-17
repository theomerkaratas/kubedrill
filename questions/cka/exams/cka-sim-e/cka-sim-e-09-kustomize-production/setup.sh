source /questions/_shared/exam.sh
fresh_ns e-production
fresh_dir /course/sim-e/9
put /course/sim-e/9/base/kustomization.yaml <<'YAML'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - deployment.yaml
YAML
put /course/sim-e/9/base/deployment.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: landing
spec:
  replicas: 1
  selector:
    matchLabels: {app: landing}
  template:
    metadata:
      labels: {app: landing}
    spec:
      containers:
        - name: web
          image: nginx:1.27-alpine
YAML
