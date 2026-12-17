source /questions/_shared/learn.sh
fresh_ns gw28
fresh_dir /course/gw28
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: payments, namespace: gw28}
spec:
  hostnames: [payroll.example.com]
  rules: [{backendRefs: [{name: hr, port: 80}]}]
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: misc, namespace: gw28}
spec:
  hostnames: [pay.example.com]
  rules: [{backendRefs: [{name: checkout-v2, port: 80}]}]
EOF
