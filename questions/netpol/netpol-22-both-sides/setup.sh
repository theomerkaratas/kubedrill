source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np22
fresh_dir /course/np22
pod np22 client "app: client" 80
pod np22 api "app: api" 8080
wait_pods np22
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: existing, namespace: np22}
spec:
  podSelector: {}
  policyTypes: [Ingress, Egress]
EOF
