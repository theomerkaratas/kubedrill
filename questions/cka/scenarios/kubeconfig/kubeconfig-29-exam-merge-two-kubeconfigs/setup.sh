source /questions/_shared/exam.sh
fresh_dir /course/kubeconfig-29
node_sh <<'KUBEDRILL_SETUP'
cat > /course/kubeconfig-29/config <<'EOF'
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
cat > /course/kubeconfig-29/izmir <<'EOF'
apiVersion: v1
kind: Config
clusters:
  - name: izmir
    cluster: {server: "https://10.35.0.10:6443"}
users:
  - name: cem
    user: {token: lab-token-cem}
contexts:
  - name: edge
    context: {cluster: izmir, user: cem}
EOF
KUBEDRILL_SETUP
