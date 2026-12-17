source /questions/_shared/learn.sh
check "Protocol is TLS" is gw08 gateways.gateway.networking.k8s.io/db '{.spec.listeners[0].protocol}' 'TLS'
check "Mode is Passthrough" is gw08 gateways.gateway.networking.k8s.io/db '{.spec.listeners[0].tls.mode}' 'Passthrough'
check "Port is 8443" is gw08 gateways.gateway.networking.k8s.io/db '{.spec.listeners[0].port}' '8443'
