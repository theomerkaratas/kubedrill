source /questions/_shared/exam.sh
fresh_ns npx-audit
fresh_dir /course/netpol-50
node_sh <<'KUBEDRILL_SETUP'
kubectl -n npx-audit run checkout --image=nginx:1.27-alpine -l tier=web,team=pay
p() { kubectl -n npx-audit apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: $1}
spec:
  podSelector: $2
  policyTypes: [$3]
EOF
}
p all-pods '{}' Ingress
p web-tier '{matchLabels: {tier: web}}' Ingress
p pay-egress '{matchLabels: {team: pay}}' Egress
p db-tier '{matchLabels: {tier: db}}' Ingress
p ops-only '{matchLabels: {team: ops}}' Egress
KUBEDRILL_SETUP
