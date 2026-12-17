source /questions/_shared/learn.sh
fresh_ns edge-proxy-staging
fresh_ns edge-proxy-prod
fresh_dir /course/sim-a/5
base=/course/sim-a/5/edge-proxy
put $base/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - configmap.yaml
EOF
put $base/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: edge-proxy
spec:
  selector:
    matchLabels: {app: edge-proxy}
  template:
    metadata:
      labels: {app: edge-proxy}
    spec:
      containers:
        - name: app
          image: nginx:1-alpine
          resources:
            requests: {cpu: 10m}
EOF
put $base/base/configmap.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: external-scaler-config
data:
  provider: external
EOF
for env in staging prod; do
  put $base/$env/kustomization.yaml <<EOF
namespace: edge-proxy-$env
resources:
  - ../base
EOF
  on "$CONTROLPLANE" "KUBECONFIG=/etc/kubernetes/admin.conf; export KUBECONFIG; kubectl kustomize $base/$env | kubectl apply -f -"
done
