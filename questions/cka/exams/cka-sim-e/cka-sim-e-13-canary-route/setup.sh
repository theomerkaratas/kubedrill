source /questions/_shared/exam.sh
gateway_crds
fresh_ns e-pay
kubectl -n e-pay create service clusterip pay-v1 --tcp=80:80
kubectl -n e-pay create service clusterip pay-v2 --tcp=80:80
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: pay-gw, namespace: e-pay}
spec:
  gatewayClassName: lab
  listeners:
    - {name: http, port: 80, protocol: HTTP}
YAML
