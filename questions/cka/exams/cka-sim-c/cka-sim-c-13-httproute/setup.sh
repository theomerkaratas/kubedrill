source /questions/_shared/learn.sh
gateway_crds
fresh_ns project-docs
fresh_dir /course/sim-c/13
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: docs-gateway, namespace: project-docs}
spec:
  gatewayClassName: lab
  listeners:
    - {name: http, port: 80, protocol: HTTP}
EOF
put /course/sim-c/13/ingress.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: docs
  namespace: project-docs
spec:
  rules:
    - host: docs.example.test
      http:
        paths:
          - path: /stable
            pathType: Prefix
            backend:
              service: {name: stable, port: {number: 80}}
          - path: /beta
            pathType: Prefix
            backend:
              service: {name: beta, port: {number: 80}}
EOF
