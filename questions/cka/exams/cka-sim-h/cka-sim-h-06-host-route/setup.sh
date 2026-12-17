source /questions/_shared/exam.sh
gateway_crds
fresh_ns h-edge
kubectl -n h-edge create service clusterip portal-svc --tcp=80:80
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: edge-gw, namespace: h-edge}
spec:
  gatewayClassName: lab
  listeners:
    - {name: http, port: 80, protocol: HTTP}
YAML
