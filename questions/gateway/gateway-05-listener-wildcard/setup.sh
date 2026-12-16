source /questions/_shared/learn.sh
fresh_ns gw05
fresh_dir /course/gw05
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
