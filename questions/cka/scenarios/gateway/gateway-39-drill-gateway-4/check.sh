source /questions/_shared/learn.sh
check "Listener port is 8888" is drgay39 gateways.gateway.networking.k8s.io/staging '{.spec.listeners[0].port}' '8888'
