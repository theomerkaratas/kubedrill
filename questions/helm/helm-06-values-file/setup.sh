helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace shop --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/6'
put /course/6/values.yaml <<'EOF'
replicaCount: 2
logLevel: debug
ui:
  message: "Welcome to the storefront"
  color: "#2255aa"
EOF
