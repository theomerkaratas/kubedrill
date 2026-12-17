source /questions/_shared/learn.sh
gateway_crds
fresh_ns project-shop
fresh_dir /course/sim-a/13
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: shop-gateway, namespace: project-shop}
spec:
  gatewayClassName: lab
  listeners:
    - {name: http, port: 80, protocol: HTTP}
EOF
put /course/sim-a/13/ingress.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: shop
  namespace: project-shop
spec:
  rules:
    - host: shop.example.test
      http:
        paths:
          - path: /web
            pathType: Prefix
            backend:
              service: {name: web, port: {number: 80}}
          - path: /app
            pathType: Prefix
            backend:
              service: {name: app, port: {number: 80}}
EOF
