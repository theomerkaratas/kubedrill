source /questions/_shared/exam.sh
fresh_ns gateway-62
gateway_crds
kubectl apply -f - <<YAML
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: public-gw, namespace: gateway-62}
spec:
  gatewayClassName: lab
  listeners: [{name: http, protocol: HTTP, port: 80}]
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata: {name: mail, namespace: gateway-62}
spec:
  parentRefs: [{name: pubilc-gw}]
  rules: [{backendRefs: [{name: mail, port: 80}]}]
YAML
