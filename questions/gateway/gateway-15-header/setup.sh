source /questions/_shared/learn.sh
fresh_ns gw15
fresh_dir /course/gw15
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
