source /questions/_shared/learn.sh
check "Listener port is 8000" is drgay38 gateways.gateway.networking.k8s.io/partner '{.spec.listeners[0].port}' '8000'
