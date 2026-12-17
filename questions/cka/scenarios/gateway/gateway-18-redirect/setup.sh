source /questions/_shared/learn.sh
fresh_ns gw18
fresh_dir /course/gw18
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
