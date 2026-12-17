source /questions/_shared/learn.sh
fresh_ns gw21
fresh_dir /course/gw21
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
