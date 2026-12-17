source /questions/_shared/learn.sh
fresh_ns gw16
fresh_dir /course/gw16
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
