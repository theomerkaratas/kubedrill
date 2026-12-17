source /questions/_shared/learn.sh
check "The Gateway uses class kubedrill" is gw11 gateways.gateway.networking.k8s.io/web '{.spec.gatewayClassName}' 'kubedrill'
