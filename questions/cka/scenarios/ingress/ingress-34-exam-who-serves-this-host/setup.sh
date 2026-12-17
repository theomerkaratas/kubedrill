source /questions/_shared/exam.sh
fresh_ns ix-a
fresh_ns ix-b
fresh_dir /course/ingress-34
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: shop, namespace: ix-a}
spec:
  rules:
    - host: shop.example.com
      http:
        paths:
          - {path: /, pathType: Prefix, backend: {service: {name: payments, port: {number: 80}}}}
EOF
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: checkout, namespace: ix-b}
spec:
  rules:
    - host: pay.example.com
      http:
        paths:
          - {path: /, pathType: Prefix, backend: {service: {name: payments-v2, port: {number: 80}}}}
EOF
KUBEDRILL_SETUP
