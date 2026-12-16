source /questions/_shared/learn.sh
fresh_ns gw03
fresh_dir /course/gw03
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
