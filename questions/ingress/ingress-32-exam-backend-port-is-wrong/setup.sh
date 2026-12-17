source /questions/_shared/exam.sh
fresh_ns ix-docs
fresh_dir /course/ingress-32
node_sh <<'KUBEDRILL_SETUP'
kubectl -n ix-docs create service clusterip docs --tcp=8088:80
kubectl apply -f - <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: docs, namespace: ix-docs}
spec:
  rules:
    - host: docs.example.com
      http:
        paths:
          - {path: /, pathType: Prefix, backend: {service: {name: docs, port: {number: 80}}}}
EOF
KUBEDRILL_SETUP
