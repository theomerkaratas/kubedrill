source /questions/_shared/learn.sh
fresh_ns gw12
fresh_dir /course/gw12
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
