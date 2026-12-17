source /questions/_shared/exam.sh
fresh_ns ix-old
fresh_dir /course/ingress-33
node_sh <<'KUBEDRILL_SETUP'
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: legacy, namespace: ix-old}
spec:
  rules:
    - host: old.example.com
      http:
        paths:
          - {path: /app, pathType: Prefix, backend: {service: {name: legacy, port: {number: 80}}}}
EOF
KUBEDRILL_SETUP
