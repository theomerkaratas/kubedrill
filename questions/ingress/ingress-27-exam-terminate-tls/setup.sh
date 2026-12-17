source /questions/_shared/exam.sh
fresh_ns ix-bank
fresh_dir /course/ingress-27
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: portal, namespace: ix-bank}
spec:
  rules:
    - host: portal.example.com
      http:
        paths:
          - {path: /, pathType: Prefix, backend: {service: {name: portal, port: {number: 80}}}}
EOF
KUBEDRILL_SETUP
