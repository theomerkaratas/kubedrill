source /questions/_shared/learn.sh
fresh_ns gw08
fresh_dir /course/gw08
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
