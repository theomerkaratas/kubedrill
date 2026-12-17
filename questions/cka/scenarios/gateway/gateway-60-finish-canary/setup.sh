source /questions/_shared/exam.sh
fresh_ns gateway-60
gateway_crds
kubectl apply -f - <<YAML
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: shop, namespace: gateway-60}
spec:
  parentRefs: [{name: edge}]
  rules:
    - backendRefs:
        - {name: shop-old, port: 80, weight: 90}
        - {name: shop-new, port: 80, weight: 10}
YAML
