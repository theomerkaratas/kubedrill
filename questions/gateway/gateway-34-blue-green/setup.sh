source /questions/_shared/learn.sh
fresh_ns gw34
fresh_dir /course/gw34
gateway_crds
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: app, namespace: gw34}
spec:
  parentRefs: [{name: web}]
  rules:
    - backendRefs:
        - {name: blue, port: 80, weight: 100}
        - {name: green, port: 80, weight: 0}
EOF
