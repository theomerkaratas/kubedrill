source /questions/_shared/learn.sh
check "Gateway web uses class kubedrill" is gw03 gateways.gateway.networking.k8s.io/web '{.spec.gatewayClassName}' kubedrill
check "Listener http is on port 80" is gw03 gateways.gateway.networking.k8s.io/web '{.spec.listeners[?(@.name=="http")].port}' 80
check "Its protocol is HTTP" is gw03 gateways.gateway.networking.k8s.io/web '{.spec.listeners[?(@.name=="http")].protocol}' HTTP
