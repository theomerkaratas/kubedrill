source /questions/_shared/exam.sh
fresh_ns gateway-56
gateway_crds
kubectl delete gatewayclasses.gateway.networking.k8s.io gateway-56-gc --ignore-not-found
