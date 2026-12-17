source /questions/_shared/exam.sh
fresh_ns hx-base
fresh_dir /course/security-28
node_sh <<'KUBEDRILL_SETUP'
kubectl label namespace hx-base pod-security.kubernetes.io/enforce=baseline
kubectl apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata: {name: agent, namespace: hx-base}
spec:
  selector:
    matchLabels: {app: agent}
  template:
    metadata:
      labels: {app: agent}
    spec:
      terminationGracePeriodSeconds: 0
      containers:
        - {name: web, image: "nginx:1.27-alpine"}
      hostNetwork: true
EOF
KUBEDRILL_SETUP
