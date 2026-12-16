source /questions/_shared/learn.sh
fresh_ns gw17
fresh_dir /course/gw17
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
