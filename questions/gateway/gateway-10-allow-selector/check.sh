source /questions/_shared/learn.sh
check "from is Selector" is gw10 gateways.gateway.networking.k8s.io/partners '{.spec.listeners[0].allowedRoutes.namespaces.from}' 'Selector'
check "It selects gateway-access=granted" is gw10 gateways.gateway.networking.k8s.io/partners '{.spec.listeners[0].allowedRoutes.namespaces.selector.matchLabels.gateway-access}' 'granted'
