source /questions/_shared/constraint.sh
fresh_dir /course/hard/18
gateway_crds
fresh_ns hard-traffic
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: edge, namespace: hard-traffic}
spec:
  gatewayClassName: lab
  listeners:
    - {name: http, port: 80, protocol: HTTP}
YAML
