source /questions/_shared/exam.sh
fresh_ns ckad-kustomize-overlay
fresh_dir /course/ckad/kustomize-overlay
put /course/ckad/kustomize-overlay/base/deployment.yaml <<'YAML'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: app
spec:
  replicas: 1
  selector:
    matchLabels:
      app: app
  template:
    metadata:
      labels:
        app: app
    spec:
      containers:
        - name: app
          image: nginx:1.27-alpine
YAML
put /course/ckad/kustomize-overlay/base/kustomization.yaml <<'YAML'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - deployment.yaml
YAML
