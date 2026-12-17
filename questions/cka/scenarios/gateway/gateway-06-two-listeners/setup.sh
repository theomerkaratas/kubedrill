source /questions/_shared/learn.sh
fresh_ns gw06
fresh_dir /course/gw06
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
