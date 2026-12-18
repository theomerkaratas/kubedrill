source /questions/_shared/constraint.sh
source /questions/_shared/netpol.sh
fresh_ns harder-02
pod harder-02 web "tier: web" 80
pod harder-02 api "tier: api" 8080
pod harder-02 db "tier: db" 5432
wait_pods harder-02
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: deny-all, namespace: harder-02}
spec:
  podSelector: {}
  policyTypes: [Ingress, Egress]
YAML
freeze h02 networkpolicy/deny-all harder-02 '{.metadata.uid} {.spec}'
