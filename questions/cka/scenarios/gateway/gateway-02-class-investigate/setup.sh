source /questions/_shared/learn.sh
fresh_ns gw02
fresh_dir /course/gw02
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
kubectl apply -f - <<EOF
apiVersion: gateway.networking.k8s.io/v1
kind: GatewayClass
metadata: {name: kubedrill}
spec: {controllerName: example.net/fast-lane}
EOF
