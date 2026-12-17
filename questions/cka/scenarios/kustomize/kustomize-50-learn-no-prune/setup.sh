source /questions/_shared/learn.sh
fresh_ns k50
fresh_dir /course/k50
put /course/k50/menu.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: menu
data:
  text: home
EOF
put /course/k50/banner.yaml <<'EOF'
apiVersion: v1
kind: ConfigMap
metadata:
  name: christmas-banner
data:
  text: ho ho ho
EOF
put /course/k50/kustomization.yaml <<'EOF'
namespace: k50
resources:
  - menu.yaml
  - banner.yaml
EOF
kubectl apply -k /course/k50
