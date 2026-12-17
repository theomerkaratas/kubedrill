source /questions/_shared/learn.sh
source /questions/_shared/netpol.sh
fresh_ns np27
fresh_dir /course/np27
pod np27 client "app: client" 80
pod np27 stranger "app: stranger" 80
pod np27 api "app: api" 8080
wait_pods np27
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: existing, namespace: np27}
spec:
  podSelector: {matchLabels: {app: api}}
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector: {matchLabels: {app: client}}
      ports: [{protocol: TCP, port: 80}]
EOF
