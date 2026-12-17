source /questions/_shared/exam.sh
gateway_crds
fresh_ns f-store
kubectl -n f-store create service clusterip store-v1 --tcp=80:80
kubectl -n f-store create service clusterip store-v2 --tcp=80:80
kubectl apply -f - <<'YAML'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: store-gateway, namespace: f-store}
spec:
  gatewayClassName: lab
  listeners:
    - {name: http, port: 80, protocol: HTTP}
YAML
