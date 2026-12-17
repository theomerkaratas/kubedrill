source /questions/_shared/exam.sh
fresh_ns netpol-59
kubectl -n netpol-59 run cache --image=nginx:1.27-alpine --labels=tier=cache
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: cache-guard, namespace: netpol-59}
spec:
  podSelector: {matchLabels: {tier: chache}}
  policyTypes: [Ingress]
YAML
