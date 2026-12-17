source /questions/_shared/learn.sh
fresh_ns gw07
fresh_dir /course/gw07
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
