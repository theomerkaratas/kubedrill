source /questions/_shared/netpol.sh
fresh_ns np-vault
fresh_ns np-ops env=ops
pod np-vault vault "app: vault" 80
pod np-vault local-auditor "role: auditor" 80
pod np-ops auditor "role: auditor" 80
pod np-ops intern "role: intern" 80
wait_pods np-vault np-ops
default_deny np-vault
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: vault-access
  namespace: np-vault
spec:
  podSelector:
    matchLabels:
      app: vault
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector:
            matchLabels:
              env: ops
        - podSelector:
            matchLabels:
              role: auditor
EOF
