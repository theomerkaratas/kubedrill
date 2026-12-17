source /questions/_shared/learn.sh
fresh_ns gw30
fresh_dir /course/gw30
gateway_crds
kubectl delete gatewayclass kubedrill --ignore-not-found
kubectl -n gw30 create ingress legacy --rule='docs.example.com/guides*=docs:3000'
