source /questions/_shared/learn.sh
fresh_ns gw14
fresh_dir /course/gw14
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
