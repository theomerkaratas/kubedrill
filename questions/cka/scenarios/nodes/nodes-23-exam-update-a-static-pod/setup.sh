source /questions/_shared/exam.sh
fresh_dir /course/nodes-23
node_sh <<'KUBEDRILL_SETUP'
cat > /etc/kubernetes/manifests/nx-banner.yaml <<'EOF'
apiVersion: v1
kind: Pod
metadata:
  name: nx-banner
  namespace: default
spec:
  containers:
    - name: web
      image: nginx:1.27-alpine
EOF
for i in $(seq 30); do kubectl get pod nx-banner-cka-control-plane >/dev/null 2>&1 && break; sleep 3; done
KUBEDRILL_SETUP
