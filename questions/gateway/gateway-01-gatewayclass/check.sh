source /questions/_shared/learn.sh
check "GatewayClass kubedrill has the right controllerName" [ "$(kubectl get gatewayclass kubedrill -o jsonpath='{.spec.controllerName}')" = example.com/gateway-controller ]
