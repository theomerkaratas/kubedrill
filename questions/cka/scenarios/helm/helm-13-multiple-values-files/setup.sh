helm repo add podinfo https://stefanprodan.github.io/podinfo --force-update
helm repo update podinfo

kubectl delete namespace portal --ignore-not-found --timeout=120s
on "$CONTROLPLANE" 'rm -rf /course/13'
put /course/13/common.yaml <<'EOF'
replicaCount: 1
logLevel: info
ui:
  message: "Portal"
  color: "#333333"
EOF
put /course/13/eu.yaml <<'EOF'
replicaCount: 2
logLevel: debug
ui:
  message: "Portal EU"
EOF
