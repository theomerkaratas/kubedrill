source /questions/_shared/exam.sh
eq "Listener name" gateway-57 gateways.gateway.networking.k8s.io/internal '{.spec.listeners[0].name}' web
eq "Port" gateway-57 gateways.gateway.networking.k8s.io/internal '{.spec.listeners[0].port}' 8080
