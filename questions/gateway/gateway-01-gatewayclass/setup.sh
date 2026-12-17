source /questions/_shared/learn.sh
fresh_ns gw01
fresh_dir /course/gw01
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
