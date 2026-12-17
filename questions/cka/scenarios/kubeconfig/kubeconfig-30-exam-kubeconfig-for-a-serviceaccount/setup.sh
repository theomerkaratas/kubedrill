source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig-30
node_sh <<'KUBEDRILL_SETUP'
cat > /course/kubeconfig-30/config <<'EOF'
apiVersion: v1
kind: Config
current-context: dev
clusters:
  - name: frankfurt
    cluster: {server: "https://10.20.0.10:6443"}
  - name: ankara
    cluster: {server: "https://10.30.0.10:6443"}
users:
  - name: ada
    user: {token: lab-token-ada}
  - name: bora
    user: {token: lab-token-bora}
contexts:
  - name: dev
    context: {cluster: frankfurt, user: ada, namespace: sandbox}
  - name: prod
    context: {cluster: ankara, user: bora}
  - name: stage
    context: {cluster: frankfurt, user: bora, namespace: staging}
EOF
printf lab-token-audit > /course/kubeconfig-30/token
KUBEDRILL_SETUP
