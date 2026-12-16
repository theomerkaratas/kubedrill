source /questions/_shared/learn.sh
fresh_ns gw10
fresh_dir /course/gw10
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
