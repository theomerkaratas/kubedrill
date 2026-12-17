source /questions/_shared/learn.sh
fresh_ns gw19
fresh_dir /course/gw19
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
