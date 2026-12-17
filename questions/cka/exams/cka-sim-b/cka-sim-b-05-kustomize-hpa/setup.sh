source /questions/_shared/learn.sh
fresh_ns checkout-staging
fresh_ns checkout-prod
fresh_dir /course/sim-b/5
base=/course/sim-b/5/checkout
put $base/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - configmap.yaml
EOF
put $base/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: checkout
spec:
  selector:
    matchLabels: {app: checkout}
  template:
    metadata:
      labels: {app: checkout}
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
  name: legacy-autoscaler
data:
  provider: external
EOF
for env in staging prod; do
  put $base/$env/kustomization.yaml <<EOF
namespace: checkout-$env
resources:
  - ../base
EOF
  on "$CONTROLPLANE" "KUBECONFIG=/etc/kubernetes/admin.conf; export KUBECONFIG; kubectl kustomize $base/$env | kubectl apply -f -"
done
