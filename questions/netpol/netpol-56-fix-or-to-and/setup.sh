source /questions/_shared/exam.sh
fresh_ns netpol-56
kubectl apply -f - <<YAML
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: billing, namespace: netpol-56}
spec:
  podSelector: {matchLabels: {app: billing}}
  ingress:
    - from:
        - namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: finance}}
        - podSelector: {matchLabels: {role: cashier}}
YAML
