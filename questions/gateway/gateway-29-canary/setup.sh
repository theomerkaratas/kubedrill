source /questions/_shared/learn.sh
fresh_ns gw29
fresh_dir /course/gw29
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
