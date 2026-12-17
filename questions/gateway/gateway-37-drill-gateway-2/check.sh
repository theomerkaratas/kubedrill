source /questions/_shared/learn.sh
check "Listener port is 8080" is drgay37 gateways.gateway.networking.k8s.io/internal '{.spec.listeners[0].port}' '8080'
