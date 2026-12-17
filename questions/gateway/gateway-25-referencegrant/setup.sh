source /questions/_shared/learn.sh
fresh_ns gw25
fresh_dir /course/gw25
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
