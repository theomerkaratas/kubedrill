source /questions/_shared/learn.sh
fresh_ns gw24
fresh_dir /course/gw24
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
