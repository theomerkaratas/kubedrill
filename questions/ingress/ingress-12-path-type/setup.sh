source /questions/_shared/learn.sh
fresh_ns ig12
fresh_dir /course/ig12
kubectl -n ig12 apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata: {name: auth}
spec:
  rules:
    - http:
        paths:
          - path: /login
            pathType: Prefix
            backend: {service: {name: auth, port: {number: 80}}}
EOF
