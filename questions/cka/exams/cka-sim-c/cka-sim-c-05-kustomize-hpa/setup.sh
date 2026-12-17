source /questions/_shared/learn.sh
fresh_ns catalog-staging
fresh_ns catalog-prod
fresh_dir /course/sim-c/5
base=/course/sim-c/5/catalog
put $base/base/kustomization.yaml <<'EOF'
resources:
  - deployment.yaml
  - configmap.yaml
EOF
put $base/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalog
spec:
  selector:
    matchLabels: {app: catalog}
  template:
    metadata:
      labels: {app: catalog}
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
  name: scaling-schedule
data:
  provider: external
EOF
for env in staging prod; do
  put $base/$env/kustomization.yaml <<EOF
namespace: catalog-$env
resources:
  - ../base
EOF
  on "$CONTROLPLANE" "KUBECONFIG=/etc/kubernetes/admin.conf; export KUBECONFIG; kubectl kustomize $base/$env | kubectl apply -f -"
done
