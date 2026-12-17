source /questions/_shared/exam.sh
fresh_ns gateway-61
gateway_crds
kubectl apply -f - <<YAML
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: edge, namespace: gateway-61}
spec:
  gatewayClassName: lab
  listeners: [{name: http, protocol: HTTP, port: 80}]
YAML
