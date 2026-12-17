source /questions/_shared/learn.sh
check "Listener port is 80" is drgay36 gateways.gateway.networking.k8s.io/public '{.spec.listeners[0].port}' '80'
