source /questions/_shared/netpol.sh
fresh_ns np-orders
pod np-orders api "app: orders-api" 8080
pod np-orders web "app: orders-web" 80
pod np-orders debug "app: debug" 80
wait_pods np-orders
default_deny np-orders
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-web
  namespace: np-orders
spec:
  podSelector:
    matchLabels:
      app: order-api
  policyTypes: [Ingress]
  ingress:
    - from:
        - podSelector:
            matchLabels:
              app: orders-web
      ports:
        - protocol: TCP
          port: 80
EOF
