source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np28
fresh_dir /course/np28
pod np28 client "app: client" 80
pod np28 stranger "app: stranger" 80
pod np28 db "app: db" 80
wait_pods np28
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: existing, namespace: np28}
spec:
  podSelector: {matchLabels: {app: db}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector: {matchLabels: {app: client}}
        - podSelector: {}
EOF
