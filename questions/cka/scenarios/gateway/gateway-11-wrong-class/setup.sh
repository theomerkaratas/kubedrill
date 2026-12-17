source /questions/_shared/learn.sh
fresh_ns gw11
fresh_dir /course/gw11
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata: {name: web, namespace: gw11}
spec:
  gatewayClassName: kubedril
  listeners:
    - {name: http, protocol: HTTP, port: 80}
EOF
