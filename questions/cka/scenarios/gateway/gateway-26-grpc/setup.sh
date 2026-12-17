source /questions/_shared/learn.sh
fresh_ns gw26
fresh_dir /course/gw26
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
