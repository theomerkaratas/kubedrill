source /questions/_shared/learn.sh
fresh_ns gw09
fresh_dir /course/gw09
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
