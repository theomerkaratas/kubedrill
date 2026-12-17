source /questions/_shared/learn.sh
check "Listener port is 9000" is drgay40 gateways.gateway.networking.k8s.io/admin '{.spec.listeners[0].port}' '9000'
