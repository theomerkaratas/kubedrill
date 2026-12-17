source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np29
fresh_dir /course/np29
fresh_ns np29-pay
pod np29 api "app: api" 80
pod np29-pay job "app: job" 80
wait_pods np29 np29-pay
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: existing, namespace: np29}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - namespaceSelector: {matchLabels: {team: payments}}
EOF
