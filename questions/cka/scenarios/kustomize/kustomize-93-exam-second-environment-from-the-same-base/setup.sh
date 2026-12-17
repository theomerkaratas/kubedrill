source /questions/_shared/exam.sh
fresh_ns kx-dev
fresh_ns kx-qa
fresh_dir /course/kustomize-93
node_sh <<'KUBEDRILL_SETUP'
mk() { mkdir -p "$(dirname "$1")"; cat > "$1"; }
b=/course/kustomize-93/base
mk $b/kustomization.yaml <<EOF
resources:
  - deployment.yaml
  - service.yaml
EOF
mk $b/deployment.yaml <<EOF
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
EOF
mk $b/service.yaml <<EOF
apiVersion: v1
kind: Service
metadata:
  name: web
spec:
  selector: {app: web}
  ports:
    - port: 80
EOF
mk /course/kustomize-93/overlay/kustomization.yaml <<EOF
namespace: kx-dev
resources:
  - ../base
EOF
KUBEDRILL_SETUP
