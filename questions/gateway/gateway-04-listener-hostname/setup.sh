source /questions/_shared/learn.sh
fresh_ns gw04
fresh_dir /course/gw04
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
