source /questions/_shared/learn.sh
fresh_ns gw23
fresh_dir /course/gw23
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: web, namespace: gw23}
spec:
  gatewayClassName: kubedrill
  listeners:
    - {name: public, protocol: HTTP, port: 80}
    - {name: internal, protocol: HTTP, port: 8080}
EOF
