source /questions/_shared/exam.sh
fresh_ns npx-mail
fresh_dir /course/netpol-47
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: smtp-in, namespace: npx-mail}
spec:
  podSelector:
    matchLabels: {app: smtp}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector:
            matchLabels: {role: relais}
EOF
kubectl -n npx-mail run smtp --image=nginx:1.27-alpine -l app=smtp
kubectl -n npx-mail run relay --image=busybox:1.36 -l role=relay -- sleep 1d
KUBEDRILL_SETUP
