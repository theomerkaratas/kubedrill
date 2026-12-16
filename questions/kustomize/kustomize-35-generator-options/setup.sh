kubectl delete namespace k-flags --ignore-not-found --timeout=120s
kubectl create namespace k-flags
on "$CONTROLPLANE" 'rm -rf /course/k35 && mkdir -p /course/k35'
put /course/k35/kustomization.yaml <<'EOF'
namespace: k-flags
EOF
