source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np18
fresh_dir /course/np18
pod np18 web "app: web" 80
pod np18 worker "app: worker" 80
pod np18 stranger "app: stranger" 80
pod np18 api "app: api" 80
wait_pods np18
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: existing, namespace: np18}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector: {matchLabels: {app: web}}
EOF
