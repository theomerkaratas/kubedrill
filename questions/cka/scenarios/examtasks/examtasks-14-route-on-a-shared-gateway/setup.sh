source /questions/_shared/constraint.sh
gateway_crds
fresh_ns travel
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: public, namespace: travel}
spec:
  gatewayClassName: lab
  listeners:
    - {name: http, port: 80, protocol: HTTP}
YAML
freeze t14 gateway/public travel '{.metadata.uid} {.spec}'
