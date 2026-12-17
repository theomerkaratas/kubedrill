source /questions/_shared/learn.sh
check "Routes from all Namespaces are allowed" is gw09 gateways.gateway.networking.k8s.io/shared '{.spec.listeners[0].allowedRoutes.namespaces.from}' 'All'
