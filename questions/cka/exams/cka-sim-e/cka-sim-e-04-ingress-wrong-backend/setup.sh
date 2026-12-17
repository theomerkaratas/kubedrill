source /questions/_shared/exam.sh
fresh_ns e-docs
kubectl -n e-docs create deployment docs-web --image=nginx:1.27-alpine
kubectl -n e-docs expose deployment docs-web --port=8080 --target-port=80
kubectl apply -f - <<'YAML'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: docs, namespace: e-docs}
spec:
  rules:
    - host: docs.e.test
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service: {name: docs, port: {number: 80}}
YAML
