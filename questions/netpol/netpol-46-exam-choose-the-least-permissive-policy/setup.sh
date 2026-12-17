source /questions/_shared/exam.sh
fresh_ns npx-front
fresh_ns npx-back
fresh_dir /course/netpol-46
node_sh <<'KUBEDRILL_SETUP'
w() { printf 'apiVersion: networking.k8s.io/v1\nkind: NetworkPolicy\nmetadata:\n  name: %s\n  namespace: npx-back\nspec:\n  podSelector:\n    matchLabels: {app: backend}\n  policyTypes: [Ingress]\n  ingress:\n%b' "$1" "$2" > /course/netpol-46/$1.yaml; }
w policy-a '    - {}\n'
w policy-b '    - from:\n        - namespaceSelector: {}\n'
w policy-c '    - from:\n        - namespaceSelector:\n            matchLabels: {kubernetes.io/metadata.name: npx-front}\n          podSelector:\n            matchLabels: {app: frontend}\n      ports:\n        - {protocol: TCP, port: 80}\n'
w policy-d '    - from:\n        - namespaceSelector:\n            matchLabels: {kubernetes.io/metadata.name: npx-front}\n        - podSelector: {}\n'
kubectl -n npx-back apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: default-deny}
spec:
  podSelector: {}
  policyTypes: [Ingress]
EOF
KUBEDRILL_SETUP
