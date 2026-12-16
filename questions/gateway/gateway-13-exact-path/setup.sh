source /questions/_shared/learn.sh
fresh_ns gw13
fresh_dir /course/gw13
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
