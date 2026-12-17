source /questions/_shared/learn.sh
fresh_ns gw22
fresh_dir /course/gw22
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
