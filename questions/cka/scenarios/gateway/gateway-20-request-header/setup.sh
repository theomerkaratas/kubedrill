source /questions/_shared/learn.sh
fresh_ns gw20
fresh_dir /course/gw20
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
